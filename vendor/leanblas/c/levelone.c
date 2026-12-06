/*
 * Derived from LeanBLAS, https://github.com/lecopivo/LeanBLAS.
 * Upstream commit: 926cd897a7d2f403d6a0e2c5600adcf573e22b42
 * Upstream path: c/levelone.c
 * Licensed under Apache-2.0; see ../LICENSE.
 * Modified for Project Koios: Retained only the first exported operation and its includes; other operations omitted. Not linked or executed by the formal package.
 */

#include <lean/lean.h>
#include <cblas.h>
#include <math.h>
#include "util.h"



/** ddot
 *
 * Computes the dot product of two vectors.
 *
 * @param N Number of elements in input vectors
 * @param X Pointer to first input vector
 * @param offX starting index of X
 * @param incX Increment for the elements of X
 * @param Y Pointer to second input vector
 * @param offY starting index of Y
 * @param incY Increment for the elements of Y
 *
 * @return Dot product of X and Y
 */
LEAN_EXPORT double leanblas_cblas_ddot(const size_t N,
                                 const b_lean_obj_arg X, const size_t offX, const size_t incX,
                                 const b_lean_obj_arg Y, const size_t offY, const size_t incY){
  return cblas_ddot((int)N, lean_float_array_cptr(X) + offX, (int)incX, lean_float_array_cptr(Y) + offY, (int)incY);
}
