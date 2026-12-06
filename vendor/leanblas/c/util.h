/*
 * Derived from LeanBLAS, https://github.com/lecopivo/LeanBLAS.
 * Upstream commit: 926cd897a7d2f403d6a0e2c5600adcf573e22b42
 * Upstream path: c/util.h
 * Licensed under Apache-2.0; see ../LICENSE.
 * Modified for Project Koios: Retained only includes and declarations required by the selected operations.
 */

#include <cblas.h>
#include <lean/lean.h>

void ensure_exclusive_byte_array(lean_object **X);
CBLAS_ORDER leanblas_cblas_order(const uint8_t order);
CBLAS_TRANSPOSE leanblas_cblas_transpose(const uint8_t trans);
