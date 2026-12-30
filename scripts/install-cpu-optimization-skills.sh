#!/usr/bin/env bash
set -euo pipefail

exec npx skills@latest add olibartfast/performance-engineering-skills \
  --skill diagnose-cpu-performance \
  --skill review-cpp-simd \
  --skill optimize-gemm-performance \
  --skill author-cpu-optimization-lab \
  --yes \
  "$@"
