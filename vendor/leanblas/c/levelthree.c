/*
 * Derived from LeanBLAS, https://github.com/lecopivo/LeanBLAS.
 * Upstream commit: 926cd897a7d2f403d6a0e2c5600adcf573e22b42
 * Upstream path: c/levelthree.c
 * Licensed under Apache-2.0; see ../LICENSE.
 * Modified for Project Koios: Retained only the first exported operation and its includes; other operations omitted. Not linked or executed by the formal package.
 */

#include "util.h"
#include <cblas.h>
#include <lean/lean.h>

/** dgemm
 *
 * Computes a matrix-matrix product using general matrices.
 *
 * @param order Row or column major
 * @param transA No transpose, transpose, or conjugate transpose for A
 * @param transB No transpose, transpose, or conjugate transpose for B
 * @param M Number of rows in matrices A and C
 * @param N Number of columns in matrices B and C
 * @param K Number of columns in matrix A; number of rows in matrix B
 * @param alpha Scalar multiplier
 * @param A Pointer to matrix A
 * @param offA starting index of A
 * @param lda Leading dimension of A
 * @param B Pointer to matrix B
 * @param offB starting index of B
 * @param ldb Leading dimension of B
 * @param beta Scalar multiplier
 * @param C Pointer to matrix C
 * @param offC starting index of C
 * @param ldc Leading dimension of C
 *
 * @return C with the matrix-matrix product added to it
 */
LEAN_EXPORT lean_obj_res leanblas_cblas_dgemm(
    const uint8_t order, const uint8_t transA, const uint8_t transB,
    const size_t M, const size_t N, const size_t K, const double alpha,
    const b_lean_obj_arg A, const size_t offA, const size_t lda,
    const b_lean_obj_arg B, const size_t offB, const size_t ldb,
    const double beta, lean_obj_arg C, const size_t offC, const size_t ldc) {
  ensure_exclusive_byte_array(&C);

  cblas_dgemm(leanblas_cblas_order(order), leanblas_cblas_transpose(transA),
              leanblas_cblas_transpose(transB), (int)M, (int)N, (int)K, alpha,
              lean_float_array_cptr(A) + offA, (int)lda,
              lean_float_array_cptr(B) + offB, (int)ldb, beta,
              lean_float_array_cptr(C) + offC, (int)ldc);

  return C;
}
