/*
 * Derived from SciLean, https://github.com/lecopivo/SciLean.
 * Upstream commit: 95f8119a2884e9c41f82136523bd5568ea7075c5
 * Upstream path: C/floatarray.c
 * Licensed under Apache-2.0; see ../LICENSE.
 * Modified for Project Koios: Replaced removed array-copy helpers with Lean 4.36 lean_sarray_ensure_exclusive; retained conversion symbols and byte/element rescaling. Not linked or executed by the formal package.
 */

#include <math.h>
#include <lean/lean.h>
#include "util.h"

LEAN_EXPORT lean_obj_res scilean_float_array_to_byte_array(lean_obj_arg a){
  lean_obj_res r;
  if (lean_is_exclusive(a)) r = a;
  else r = lean_sarray_ensure_exclusive(a);
  lean_sarray_object * o = lean_to_sarray(r);
  o->m_size *= 8;
  o->m_capacity *= 8;
  lean_set_st_header((lean_object*)o, LeanScalarArray, 1);
  return r;
}

LEAN_EXPORT lean_obj_res scilean_byte_array_to_float_array(lean_obj_arg a){
  lean_obj_res r;
  if (lean_is_exclusive(a)) r = a;
  else r = lean_sarray_ensure_exclusive(a);
  lean_sarray_object * o = lean_to_sarray(r);
  o->m_size /= 8;
  o->m_capacity /= 8;
  lean_set_st_header((lean_object*)o, LeanScalarArray, 8);
  return r;
}
