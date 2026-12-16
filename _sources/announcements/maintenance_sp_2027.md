# SuperPOD Maintenance, January 4 through January 16

The SuperPOD will be taken offline in early January to perform extensive updates. This is planned to begin on January 4 and conclude by 5PM January 16.
 
The updates are necessary to maintain Nvidia support, improve security, and provide researchers with access to the most recent versions of Cuda.

## What is changing

- The operating system will be upgraded from DGX OS 6 to DGX OS 7. This will change the base operating system from Ubuntu 22.04 to Ubuntu 24.04.
- Cuda and related GPU drivers will be updated to support Cuda 13.x toolkits.
- Driver and firmware updates for critical components like network adapters and switches.
- Slurm will be updated to a more recent version.

[More details about software and module changes](#software-and-module-changes)

## Impacts

These updates are significant and may impact existing workflows. If your research depends on specific software packages or specific versions currently installed on the system, please let us know so we can include appropriate testing and prioritize reinstalling software packages.

- The system will not be available while the updates are ongoing. 
- We expect most Python, Conda, and similar environments will continue to work.
- Software that depends on specific compilers, operating system versions, etc. may behave differently, stop working entirely, or need to be reinstalled.

## Before the update

In order to facilitate the update and minimize downtime, we will be removing at least one node from the SuperPOD. This node will be used to test the updates and prepare procedures for updating the remaining nodes.

We are actively working with a Nvidia support team to make this update go as efficiently as possible.

### Software and module changes

The following software changes are planned. The actual versions installed may differ slightly depending on the current release availability and compatibilities.
 
| If you load this today | Use this instead | What else you may need to do |
| --- | --- | --- |
| `conda` | `miniforge` (`conda` stays as a shortcut that loads it) | Nothing for most users |
| `miniforge/24.11.2-1`, `miniforge/26.3.2-3` | `miniforge/26.9.4-1` or newer | Switch the version in your job scripts. Your own environments stay where they are. |
| `gcc/13.2.0` | `gcc/13.5.0` | Nothing, in most cases |
| `cuda/12.8.0` | `cuda/12.8.1` | Nothing, in most cases |
| `cuda/12.4.1` | `cuda/12.8.1` | Nothing, in most cases. In some cases, you may need to recompile or make a new environment |
| `cuda/11.8.0`, `cudnn/8.7.0.84-11.8`, `gcc/11.2.0` | `cuda/12.8.1`, `cudnn/9`, `gcc/13` | Rebuild or update your code  |
| `cudnn/9.x.x` (several versions) | `cudnn/9` (one current version) | Nothing |
| `nccl/2.16` to `2.22` | `nccl` (one current version) | Nothing for most users |
| `hpc-x/2.14` | `hpc-x` (from the NVIDIA HPC SDK) | Rebuild MPI codes |
| `amber/22` | amber/26 | Re-run a short test. We will attempt to retain Amber 22, but it may behave differently. |
| `gromacs/2023.1`, `namd/3.0.2`, `lammps/20220623.3` | Current releases of each (see "Newer versions and what is not included" below for LAMMPS) | Re-run a short test. Tell us if you need an exact old version to reproduce published results. LAMMPS no longer includes the ML-IAP package for now. |
| `openmpi/4.1.x` | `openmpi/5` | Rebuild MPI codes |
| `nvhpc/25.7` | Current `nvhpc` | Rebuild if you compile with it |
| `intel/oneapi/2023.2` | Latest oneAPI (`icx`, `ifx`, MKL, TBB) | The classic `icc` compiler is discontinued; use `icx` |
| `python/3.11.7` | `python/3.12` | You can use conda, uv, or other environment tools to get your prefered Python version |
| `git`, `git-lfs` | The system versions (no module needed) | Remove the `module load` line (newer versions may be installed as modules in the future) |
| `cmake`, `ninja`, `ffmpeg`, `julia`, `ollama`, `spack`, `deepmd-kit` | Current versions, same names | Nothing |

:::{note} Exact versions and names of packages may be different due to compatibility or availability of newer versions.
:::
 
#### New: optional CUDA 13 stack
 
If you need the newest CUDA, load `cuda13-stack` \[MODULE NAME TO BE CONFIRMED\]. It adds CUDA 13 , cuDNN, NCCL, an OpenMPI built for CUDA 13, and CUDA 13 builds of some software packages.
 
- Do not load the CUDA 13 stack and the CUDA 12 modules in the same job; the stack is meant to replace them.
- Python users who install PyTorch or similar with conda, pip or uv get their CUDA libraries from the packages, so the module matters only for code you compile yourself.
- The A100 GPUs are the supported target. Check your framework's CUDA 13 support before switching.
- Tell us what breaks.
 
#### Newer versions and what is not included
 
Where possible, we are attempting to retain the current versions and install a newer version, so you can try it without changing your existing jobs. For example,
 
- `lammps/20260704` (previous: `lammps/20250722.4`)
- `hdf5/2.2` (previous: `hdf5/1.14.6`). HDF5 2.x changes the API, so rebuild and test your code before moving to it.
- `cmake/4.4.4` (previous: 3.31 series)
- `python/3.13` and `python/3.14` (previous: `python/3.12`)
 
LAMMPS will likely be built without the ML-IAP package for now. That package provides Python-coupled machine-learning potentials, for example MACE or Allegro models. The ML-SNAP and ML-PACE potentials are included. If you need ML-IAP, tell us.

Rebuilding the applications with different versions of compilers and dependencies may result in behavior changes.
 
## What to do after the update
 
1. Try your normal workflow and tell us what breaks.
2. Recompile anything you built against old modules, for example code compiled with `cuda/11.8.0`, `hpc-x/2.14` or `openmpi/4.1`. Old build paths and library versions will not carry over.
3. Your own conda, venv and uv environments should keep working. If a package reports a missing or incompatible library, recreate the environment with the new `miniforge`.
4. Modules are shown in layers: load a compiler first (`module load gcc/13.5.0`), then CUDA (for example `cuda/12.8.1`), then an MPI (`openmpi/5`). Software built with those only appears in `module avail` once all three are loaded. If you cannot see a module, find the loads it needs with `module spider <name>`, and update the `module load` lines in your job scripts.
5. If you need an older version past its retirement date, contact us and tell us why.

## Questions or Concerns

Please [contact us.](about:contact) if you have any questions or concerns about the scheduled maintenance.
