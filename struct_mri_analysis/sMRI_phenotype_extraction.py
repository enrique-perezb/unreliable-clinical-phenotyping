from pathlib import Path
import os
import re
import sys
import csv
import pandas as pd
from typing import Tuple, List


if __name__ == "__main__":
    participants_csv = 'abide2_participants.csv' # Change to appropriate file
    participants_ids = set()
    with open(participants_csv, newline='', encoding='utf-8-sig') as f:
        r = csv.DictReader(f)
        for row in r:
            s = str(row.get('ID', '')).strip()
            if s:
                participants_ids.add(s)

    for i, subject_id in enumerate(participants_ids):
        if Path(
            f"../ABIDE_{i}.sh"
        ).exists():
            os.remove(
                Path(
                    f"../ABIDE_{i}.sh"
                )
            )
        with open(
            Path(
                "../ABIDE_I"
            )
            / f"ABIDE_{i}.sh",
            "a",
        ) as f:
            f.write("module load python3\n")
            f.write("module load freesurfer/7.3.2\n")
            f.write("module load ants/2.3.5\n")
            f.write("\n")
            f.write("source $FREESURFER_HOME/SetUpFreeSurfer.sh\n")
            f.write(
                "export MYTMP=../$SLURM_JOB_ID   # or /lscratch/$SLURM_JOBID\n"
            )
            f.write('mkdir -p "$MYTMP"\n')
            f.write("\n")
            f.write("export TMPDIR=$MYTMP\n")
            f.write("export FREESURFER_TMPDIR=$MYTMP\n")
            f.write("export FASTSURFER_TMPDIR=$MYTMP\n")
            f.write("\n")
            f.write(
                "export SUBJECTS_DIR=../ABIDE_I_fastsurfer\n"
            )
            f.write("mkdir -p $TMPDIR\n")
            f.write("chmod 777 $TMPDIR\n")
            f.write("\n")
            f.write('mkdir -p "${MYTMP}/fs_bin"\n')
            f.write("cat > \"${MYTMP}/fs_bin/fs_time\" << 'EOF'\n")
            f.write("#!/bin/bash\n")
            f.write("# Simple fs_time replacement - just runs the command\n")
            f.write('exec "$@"\n')
            f.write("EOF\n")
            f.write('chmod +x "${MYTMP}/fs_bin/fs_time"\n')
            f.write("\n")
            f.write("cd $SUBJECTS_DIR\n")
            f.write(
                'SINGULARITYENV_PATH="${MYTMP}/fs_bin:${FREESURFER_HOME}/bin:\$PATH" singularity run --nv '
                "  -B ../:/data:ro "
                '  -B "${MYTMP}:/work" '
                '  -B "${MYTMP}:../tmp" '
                '  -B "${FREESURFER_HOME}:/opt/freesurfer_host" '
                '  -B "${MYTMP}/fs_bin:/usr/local/bin" '
                '  -B "${SUBJECTS_DIR}:${SUBJECTS_DIR}" '
                "  ../software/fastsurfer-gpu.sif "
                f"  --t1 /data/ABIDE_I_BIDS/sub-{subject_id}/anat/sub-{subject_id}_T1w.nii.gz "
                f"  --sid sub-{subject_id} "
                '  --sd  "${SUBJECTS_DIR}" '
                "  --threads 8 "
                "  --fs_license ../license.txt\n"
            )
            f.write("\n")
            f.write("module load freesurfer/8.0.0\n")
            f.write("source $FREESURFER_HOME/SetUpFreeSurfer.sh\n")
            f.write(
                f"mris_anatomical_stats -l $SUBJECTS_DIR/sub-{subject_id}/label/lh.cortex.label -b sub-{subject_id} lh"
                f"mris_ca_label -l $SUBJECTS_DIR/sub-{subject_id}/label/lh.cortex.label  lh "
            )
            f.write("\n")
