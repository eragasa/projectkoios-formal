/*
 * Derived from LeanBLAS, https://github.com/lecopivo/LeanBLAS.
 * Upstream commit: 926cd897a7d2f403d6a0e2c5600adcf573e22b42
 * Upstream path: c/leveltwo.c
 * Licensed under Apache-2.0; see ../LICENSE.
 * Modified for Project Koios: Retained only the first exported operation and its includes; other operations omitted. Not linked or executed by the formal package.
 */

#include "util.h"
#include <cblas.h>
#include <lean/lean.h>

/** dgemv
 *
 * Computes a matrix-vector product using a general matrix.

  * @param order Row or column major
  * @param transA No transpose, transpose, or conjugate transpose
  * @param M Number of rows in matrix
  * @param N Number of columns in matrix
  * @param alpha Scalar multiplier
  * @param A Pointer to input matrix
  * @param offA starting index of A
  * @param lda Leading dimension of A
  * @param X Pointer to input vector
  * @param offX starting index of X
  * @param incX Increment for the elements of X
  * @param beta Scalar multiplier
  * @param Y Pointer to output vector
  * @param offY starting index of Y
  * @param incY Increment for the elements of Y
  *
  * @return Y with the matrix-vector product added to it
  */
LEAN_EXPORT lean_obj_res leanblas_cblas_dgemv(
    const uint8_t order, const uint8_t transA, const size_t M, const size_t N,
    const double alpha, const b_lean_obj_arg A, const size_t offA,
    const size_t lda, const b_lean_obj_arg X, const size_t offX,
    const size_t incX, const double beta, lean_obj_arg Y, const size_t offY,
    const size_t incY) {
  ensure_exclusive_byte_array(&Y);

  cblas_dgemv(leanblas_cblas_order(order), leanblas_cblas_transpose(transA),
              (int)M, (int)N, alpha, lean_float_array_cptr(A) + offA, (int)lda,
              lean_float_array_cptr(X) + offX, (int)incX, beta,
              lean_float_array_cptr(Y) + offY, (int)incY);

  return Y;
}
