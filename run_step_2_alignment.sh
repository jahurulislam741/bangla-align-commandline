
#[This script creates a temporary dictionary and an OOV file (when found); be sure to inspect and manually correct these two files before moving to the next step.]

#!/bin/bash
set -e

# revised dictionary generation
python bangla_aligner/B_create_temp_dict_bangla_ortho_new.py

# validation
mfa validate temp_folder_mfa_input/ temp_dict_bangla_ortho_new.dict bangla_aligner/bangla.zip 

# alignment
mfa align temp_folder_mfa_input/ temp_dict_bangla_ortho_new.dict bangla_aligner/bangla.zip temp_output_tgs -t temp

# postprocessing
python bangla_aligner/C_post_processing.py
