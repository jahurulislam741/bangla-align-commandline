
#[This script creates a temporary dictionary and an OOV file (when found); be sure to inspect and manually correct these two files before moving to the next step.]

#!/bin/bash
set -e

# STEP #1. 
python bangla_aligner/A_generate_temp_dict.py



