/* Minimal stub header for extracting OpenBLAS generic reference kernels.
 *
 * This file provides the macros and types needed to compile OpenBLAS
 * kernel/generic source files standalone, without the full OpenBLAS build
 * system. It intentionally keeps the original loop bodies unchanged.
 */

#ifndef OPENBLAS_MINIMAL_H
#define OPENBLAS_MINIMAL_H

#include <stdint.h>

#define BLASLONG long
#define FLOAT    float
#define IFLOAT   float
#define ZERO     0.0f

/* Conversion macros from conversion_macros.h for non-BF16/non-HF16 builds. */
#define ALPHA      alpha
#define BETA       beta
#define TO_F32(x)  x
#define TO_OUTPUT(x) x

#endif /* OPENBLAS_MINIMAL_H */
