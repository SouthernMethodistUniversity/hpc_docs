whatis("Q-Chem")
family("qchem")

local err_message="To use this module you must be approved by the Chemistry Department\n" ..
                  "Please contact help@smu.edu with HPC in the subject initiate a request to use Q-Chem\n"

local valid_groups = userInGroups("hpc-qchem", "hpc-oit")

if (not valid_groups) then
  LmodBreak(err_message)
end

local scratch = os.getenv("SCRATCH")
setenv("QCSCRATCH", scratch)

source_sh('bash', '/hpc/m3/apps/q-chem/7.0.1/shared_memory/qcenv.sh')

help([[Name: Q-Chem
Version: 7.0.1
Website: https://www.q-chem.com/
License Owners: Chemistry (Devin Matthews & Peng Tao)

Q-Chem is an ab initio quantum chemistry software package for fast and accurate simulations of molecular systems, including electronic and molecular structure, reactivities, properties, and spectra.
]])