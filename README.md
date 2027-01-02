# Performance Engineering Skills

Portable agent skills for CPU and CUDA performance engineering: profiling, bottleneck diagnosis,
portable SIMD, GEMM optimization, CUDA parallel patterns, memory locality, stream pipelines, and
kernel optimization. Each package contains a `SKILL.md` and can be installed independently in
compatible coding agents.

CPU and CUDA are shipped as separate install bundles within this repository. Install only the
bundle you need, or select individual skills.

Related repositories:

- [olibartfast/cpp-engineering-skills](https://github.com/olibartfast/cpp-engineering-skills)
  for C++ architecture, CMake, dependencies, testing, and hardening
- [olibartfast/ai-engineering-skills](https://github.com/olibartfast/ai-engineering-skills)
  for model porting and parity gates before performance tuning

## Install globally for Codex

Run this command from any directory to make every skill in this repository available
to Codex across your projects. You need Node.js and `npx`.

```bash
npx --yes skills@latest add olibartfast/performance-engineering-skills --global --agent codex --skill '*' --yes
```

Open Codex in another project and type `$` to find the installed skills.
To install just one skill, replace `'*'` with its name. Omit `--global` only if you
want to install into the current project.

## CPU Bundle

Install the complete CPU optimization bundle:

```bash
./scripts/install-cpu-optimization-skills.sh
```

Or install it directly with `npx`:

```bash
npx skills@latest add olibartfast/performance-engineering-skills \
  --skill diagnose-cpu-performance \
  --skill review-cpp-simd \
  --skill optimize-gemm-performance \
  --skill author-cpu-optimization-lab \
  --yes
```

The script installs non-interactively into the current project without hardcoding an agent.
Pass additional supported `skills add` options after the script name; for example:

```bash
./scripts/install-cpu-optimization-skills.sh --global
./scripts/install-cpu-optimization-skills.sh --global --agent codex
./scripts/install-cpu-optimization-skills.sh --agent '*'
```

### CPU Optimization Skills

| Skill | Purpose |
| --- | --- |
| [`diagnose-cpu-performance`](diagnose-cpu-performance/) | Classify CPU bottlenecks from source, benchmarks, compiler output, and hardware counters |
| [`review-cpp-simd`](review-cpp-simd/) | Review C++ kernels for auto-vectorization and portable SIMD readiness |
| [`optimize-gemm-performance`](optimize-gemm-performance/) | Implement and tune cache-aware, SIMD, packed GEMM kernels from a measured baseline |
| [`author-cpu-optimization-lab`](author-cpu-optimization-lab/) | Create deterministic, benchmark-driven C++17 optimization labs |

## CUDA Bundle

Install the complete CUDA parallel programming bundle:

```bash
./scripts/install-cuda-parallel-programming-skills.sh
```

Or install it directly with `npx`:

```bash
npx skills@latest add olibartfast/performance-engineering-skills \
  --skill select-cuda-parallel-patterns \
  --skill implement-cuda-data-primitives \
  --skill optimize-cuda-memory-locality \
  --skill coordinate-cuda-thread-groups \
  --skill pipeline-cuda-streams \
  --skill profile-optimize-cuda \
  --yes
```

Pass additional supported `skills add` options after the script name; for example:

```bash
./scripts/install-cuda-parallel-programming-skills.sh --global
./scripts/install-cuda-parallel-programming-skills.sh --global --agent codex
./scripts/install-cuda-parallel-programming-skills.sh --agent '*'
```

### CUDA Parallel Programming Skills

| Skill | Purpose |
| --- | --- |
| [`select-cuda-parallel-patterns`](select-cuda-parallel-patterns/) | Select and compose CUDA patterns for a GPU workload |
| [`implement-cuda-data-primitives`](implement-cuda-data-primitives/) | Implement reductions, scans, maps, gathers, scatters, and histograms |
| [`optimize-cuda-memory-locality`](optimize-cuda-memory-locality/) | Design tiled and stencil kernels around reuse and memory locality |
| [`coordinate-cuda-thread-groups`](coordinate-cuda-thread-groups/) | Use warp primitives and Cooperative Groups safely |
| [`pipeline-cuda-streams`](pipeline-cuda-streams/) | Overlap transfers and computation with asynchronous stream pipelines |
| [`profile-optimize-cuda`](profile-optimize-cuda/) | Diagnose CUDA bottlenecks with NVIDIA profiling tools |

## Install Individual Skills with `npx`

List every skill in this repository:

```bash
npx skills@latest add olibartfast/performance-engineering-skills --list
```

Install one skill for all supported agents:

```bash
npx skills@latest add olibartfast/performance-engineering-skills \
  --skill profile-optimize-cuda \
  --agent '*' \
  --yes
```

Install every skill in the repository:

```bash
npx skills@latest add olibartfast/performance-engineering-skills --all
```

Project installation is the default. Add `--global` to make the selected skills available across
all projects.

## Manual installation

If `npx` is unavailable, copy one complete skill directory into the skills directory recognized
by your agent:

```bash
cp -r diagnose-cpu-performance ~/.codex/skills/
cp -r select-cuda-parallel-patterns ~/.codex/skills/
```

Keep the complete package together, including `SKILL.md`, `agents/`, and any `references/`,
`scripts/`, or `assets/` directories.

## Sources

The CPU optimization collection is based on
[`olibartfast/cpu-optimizations-lab`](https://github.com/olibartfast/cpu-optimizations-lab),
including its branch-prediction benchmark, performance rules, lab-authoring conventions, and
static MCP learning assistant.

The GEMM optimization skill is based on
[LAFF-On Programming for High Performance](https://www.cs.utexas.edu/~flame/laff/pfhp/LAFF-On-PfHP.pdf)
by Robert van de Geijn, Margaret Myers, and Devangi Parikh. It adapts the FLAME/BLIS
(GotoBLAS) progression through loop ordering, micro-kernels, cache blocking, packing, and
multithreading into an implementation and review workflow rather than reproducing the book.

The CUDA collection is based on
[Parallel Programming Pattern Fundamentals in CUDA](https://olibartfast.ninja/blog/cuda-parallel-programming-patterns.html)
and reconciled with current NVIDIA CUDA, CCCL, and Nsight documentation.

Additional structural references:

- <https://github.com/nvidia/skills>
- <https://github.com/NVIDIA-AI-IOT/jetson-device-skills>
- <https://github.com/NVIDIA-AI-IOT/DeepStream_Coding_Agent>
