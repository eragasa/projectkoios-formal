/*
 * Derived from LeanBLAS, https://github.com/lecopivo/LeanBLAS.
 * Upstream commit: 926cd897a7d2f403d6a0e2c5600adcf573e22b42
 * Upstream path: c/util.c
 * Licensed under Apache-2.0; see ../LICENSE.
 * Modified for Project Koios: Retained only helpers required by the selected operations/conversions. Replaced removed array-copy helpers with Lean 4.36 lean_sarray_ensure_exclusive; no compatibility facade added. Native ownership/layout refinement remains unproved.
 */

#include "util.h"
#include <cblas.h>
#include <lean/lean.h>

void ensure_exclusive_byte_array(lean_object **X) {
  *X = lean_sarray_ensure_exclusive(*X);
}

CBLAS_ORDER leanblas_cblas_order(const uint8_t order) {
  if (order == 0) {
    return CblasRowMajor;
  } else {
    return CblasColMajor;
  }
}

CBLAS_TRANSPOSE leanblas_cblas_transpose(const uint8_t trans) {
  switch (trans) {
  case 0:
    return CblasNoTrans;
  case 1:
    return CblasTrans;
  case 2:
    return CblasConjTrans;
  default:
    return CblasNoTrans;
  }
}

LEAN_EXPORT lean_obj_res leanblas_float_array_to_byte_array(lean_obj_arg a) {
  lean_obj_res r;
  if (lean_is_exclusive(a))
    r = a;
  else
    r = lean_sarray_ensure_exclusive(a);
  lean_sarray_object *o = lean_to_sarray(r);
  o->m_size *= 8;
  o->m_capacity *= 8;
  lean_set_st_header((lean_object *)o, LeanScalarArray, 1);
  return r;
}

LEAN_EXPORT lean_obj_res leanblas_byte_array_to_float_array(lean_obj_arg a) {
  lean_obj_res r;
  if (lean_is_exclusive(a))
    r = a;
  else
    r = lean_sarray_ensure_exclusive(a);
  lean_sarray_object *o = lean_to_sarray(r);
  o->m_size /= 8;
  o->m_capacity /= 8;
  lean_set_st_header((lean_object *)o, LeanScalarArray, 8);
  return r;
}
