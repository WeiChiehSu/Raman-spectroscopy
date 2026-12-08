# Raman-spectroscopy

This repository contains tutorial-based calculations of Raman spectra and optical properties using Quantum ESPRESSO.

## Contents

- Non-resonant and resonant Raman calculations
- Graphene and MoS₂ computational examples
- Polarization-dependent Raman spectra
- Dielectric response and optical properties
- Joint density of states (JDOS)
- MATLAB post-processing and visualization

The compressed file `QE-raman.tar` contains computational input and output files, scripts, and result figures.

This repository documents my practical learning experience in Raman spectroscopy and optical property calculations.

After installing quantum espresso, we need to install oneapi to auxiliary operating software.

# download oneapi

wget https://registrationcenter-download.intel.com/akdlm/irc_nas/18445/l_BaseKit_p_2022.1.1.119_offline.sh

wget https://registrationcenter-download.intel.com/akdlm/irc_nas/18438/l_HPCKit_p_2022.1.1.97_offline.sh

# compile oneapi

sh ./l_BaseKit_p_2022.1.1.119_offline.sh

sh ./l_HPCKit_p_2022.1.1.97_offline.sh

When we finish installing oneapi, we can start to install quantum espresso

# download quantum espresso 7.3.1

wget https://www.quantum-espresso.org/rdm-download/488/v7-3-1/c58c7d0b6d8913a0fccbbae906f6ab55/qe-7.3.1-ReleasePack.tar.gz

tar zxvf qe-7.3.1-ReleasePack.tar.gz

cd qe-7.3.1

source ~/intel/oneapi/setvars.sh

./configure

make all

make epw

When we finish installing quantum espresso, we need to install QERaman

# download QERaman

git clone https://github.com/nguyen-group/QERaman.git

source ~/intel/oneapi/setvars.sh

make pw pp ph

cd QERaman/src

make all

# Acknowledgements and References

This repository documents my personal learning and tutorial-based computational work.

The theoretical background and computational examples are based in part on the lecture materials of Prof. Riichiro Saito and Dr. Nguyen Tuan Hung from the Quantum ESPRESSO Course for Solid-State Physics.

Prof. Riichiro Saito has kindly granted permission to cite his lecture notes in my personal blog.

All interpretations and possible errors in this repository are my own responsibility. This repository has not been reviewed or endorsed by the original authors.

QERaman: https://github.com/nguyen-group/QERaman
