# Causal Tree Lab

Unified C++20 procedural tree-growth and CPU path-tracing codebase for fourteen species:

- Western Joshua tree
- Valley oak
- Sugar maple
- Weeping willow
- Coast redwood
- Ponderosa pine
- Blue spruce
- Italian cypress
- Silver birch
- American sycamore
- Eucalyptus
- Olive
- African baobab
- Dragon tree

The project includes the shared organism graph, species developmental modules, causal growth systems, procedural materials, BVH, atmospheric transport, CPU path tracer, CMake build, render scripts, smoke tests, and GitHub Actions build workflow.

## Restore the source tree

The complete source archive is committed as checksum-verified chunks under `bundle/` so it can be transferred reliably through the repository connector.

### Linux / macOS

```bash
chmod +x unpack.sh
./unpack.sh
```

### Windows PowerShell

```powershell
.\unpack.ps1
```

Both scripts reconstruct `causal-tree-lab-source.zip`, verify its SHA-256 digest, and expand the complete source tree into the branch root.

Expected archive SHA-256:

```text
a49fda402df6cacbfb829bbb502277ea94bd69ea99000c7ea17b812e1cfef5b3
```

## Build

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j
```

## Smoke test

```bash
./scripts/smoke_test.sh
```

## Render

```bash
./scripts/render_all.sh
./scripts/render_silhouettes.sh
```

The generated render directories are intentionally ignored by Git. This branch contains the complete source code, build configuration, documentation, validation scripts, and rendering automation.
