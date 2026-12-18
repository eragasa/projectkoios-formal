/* Synthetic probe only: a fixed-layout Lean ByteArray call to LAPACKE_zheev. */
#include <complex.h>
#include <float.h>
#include <math.h>
#include <stdint.h>
#include <string.h>

#include <lapacke.h>
#include <lean/lean.h>

_Static_assert(sizeof(double) == 8 && DBL_MANT_DIG == 53 && DBL_MAX_EXP == 1024,
               "the probe requires binary64 double");
_Static_assert(sizeof(lapack_int) == 4, "the probe requires LP64 LAPACKE");

enum { N = 2, HEADER = 3, ENTRY = 16, SIZE = HEADER + N * N * ENTRY };

static double read_le(const uint8_t *bytes) {
    uint64_t word = 0;
    for (unsigned i = 0; i < 8; ++i) {
        word |= (uint64_t)bytes[i] << (8 * i);
    }
    double value;
    memcpy(&value, &word, sizeof value);
    return value;
}

static void write_le(uint8_t *bytes, double value) {
    uint64_t word;
    memcpy(&word, &value, sizeof word);
    for (unsigned i = 0; i < 8; ++i) {
        bytes[i] = (uint8_t)(word >> (8 * i));
    }
}

static lean_obj_res failure(const char *message) {
    return lean_io_result_mk_error(lean_mk_io_user_error(lean_mk_string(message)));
}

static lean_obj_res spectral_part(const lapack_complex_double q[N * N],
                                  const double eigenvalues[N], const uint8_t *header,
                                  bool negative) {
    lean_object *result = lean_alloc_sarray(1, SIZE, SIZE);
    uint8_t *out = lean_sarray_cptr(result);
    memcpy(out, header, HEADER);
    /* Reconstruct the upper triangle, then use its conjugate for the lower triangle. */
    for (unsigned i = 0; i < N; ++i) {
        for (unsigned j = i; j < N; ++j) {
            lapack_complex_double z = 0.0;
            for (unsigned k = 0; k < N; ++k) {
                const double weight = fmax(negative ? -eigenvalues[k] : eigenvalues[k], 0.0);
                z += (q[i * N + k] * weight) * conj(q[j * N + k]);
            }
            write_le(out + HEADER + (i * N + j) * ENTRY, creal(z));
            write_le(out + HEADER + (i * N + j) * ENTRY + 8, i == j ? 0.0 : cimag(z));
            if (i != j) {
                write_le(out + HEADER + (j * N + i) * ENTRY, creal(z));
                write_le(out + HEADER + (j * N + i) * ENTRY + 8, -cimag(z));
            }
        }
    }
    return result;
}

LEAN_EXPORT lean_obj_res koios_test_clip_2(b_lean_obj_arg input) {
    if (lean_sarray_size(input) != SIZE) {
        return failure("clipping probe: wrong packet size");
    }
    const uint8_t *original = lean_sarray_cptr(input);
    if (original[0] != 1 || original[1] != N || original[2] != N) {
        return failure("clipping probe: wrong layout tag or dimensions");
    }

    /* LAPACK can overwrite this workspace, never the borrowed input snapshot. */
    lapack_complex_double q[N * N];
    for (unsigned k = 0; k < N * N; ++k) {
        const uint8_t *entry = original + HEADER + k * ENTRY;
        const double re = read_le(entry);
        const double im = read_le(entry + 8);
        if (!isfinite(re) || !isfinite(im)) {
            return failure("clipping probe: nonfinite entry");
        }
        q[k] = lapack_make_complex_double(re, im);
    }
    if (cimag(q[0]) != 0.0 || cimag(q[3]) != 0.0 || q[1] != conj(q[2])) {
        return failure("clipping probe: input is not Hermitian");
    }
    double eigenvalues[N];
    if (LAPACKE_zheev(LAPACK_ROW_MAJOR, 'V', 'U', N, q, N, eigenvalues) != 0) {
        return failure("clipping probe: zheev failed");
    }

    if (!isfinite(eigenvalues[0]) || !isfinite(eigenvalues[1])) {
        return failure("clipping probe: nonfinite eigenvalue");
    }
    /* Return two fresh arrays from the same call. Only the positive part can be delivered. */
    lean_object *result = lean_alloc_ctor(0, 2, 0);
    lean_ctor_set(result, 0, spectral_part(q, eigenvalues, original, false));
    lean_ctor_set(result, 1, spectral_part(q, eigenvalues, original, true));
    return lean_io_result_mk_ok(result);
}
