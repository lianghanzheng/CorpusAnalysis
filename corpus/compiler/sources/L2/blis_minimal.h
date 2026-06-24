/* Minimal stub header for extracting BLIS reference kernels.
 *
 * This file provides the types and macros needed to compile simplified
 * BLIS ref_kernels source files standalone, without the full BLIS build
 * system. It intentionally preserves the original loop structures.
 */

#ifndef BLIS_MINIMAL_H
#define BLIS_MINIMAL_H

#include <stdint.h>

typedef long        dim_t;
typedef long        inc_t;
typedef enum { BLIS_NO_CONJUGATE = 0, BLIS_CONJUGATE = 1 } conj_t;
typedef enum { BLIS_FLOAT = 0 } num_t;
typedef struct cntx_s { int dummy; } cntx_t;
typedef struct auxinfo_s { int dummy; } auxinfo_t;

#endif /* BLIS_MINIMAL_H */
