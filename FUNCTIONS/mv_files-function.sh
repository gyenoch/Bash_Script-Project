#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-20
# Time Created: 18:56:38

function mv_files() {
    mv *$1 $2
}

function log() {
    echo "files was moved successfully" >> mv_function.log
}

mv_files exe exe_files
log

mv_files txt txt_files
log

mv_files pdf pdf_files
log

mv_files mp3 mp3_files
log

echo "All files were moved successfully"