#!/bin/bash
# Copyright 2023 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#    https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Confirm setup: Check NVIDIA driver and CUDA version
echo "-----"
echo "Checking NVIDIA environment..."
nvidia-smi
retVal=$?
if [ $retVal -ne 0 ]; then
    echo "‼️ Error: nvidia-smi not available: exit code $retVal"
    exit $retVal
fi

echo "----"
echo "CUDA Version check:"
nvcc --version
retVal=$?
if [ $retVal -ne 0 ]; then
    echo "‼️ nvcc not available: exit code $retVal"
    exit $retVal
fi

INPUT_FILE=$1
OUTPUT_FILE=$2

# All remaining arguments are passed to ffmpeg
shift 2
FFMPEG_ARGS=("$@")

# Build paths based on mounted contains
INPUT_PATH=/inputs/$INPUT_FILE
OUTPUT_PATH=/outputs/$OUTPUT_FILE

# Define local processing directory
WORK_DIR="/tmp/transcode"
LOCAL_INPUT="${WORK_DIR}/${INPUT_FILE}"
LOCAL_OUTPUT="${WORK_DIR}/${OUTPUT_FILE}"

# Copy mounted file into local temp for processing
cp "$INPUT_PATH" "$LOCAL_INPUT"

echo "==============================================="
echo "Starting transcode job"
echo "Source: ${INPUT_PATH}"
echo "Target: ${OUTPUT_PATH}"
echo "==============================================="

# Execute ffmpeg with hardware acceleration
ffmpeg -y -c:v h264_cuvid -i "${LOCAL_INPUT}" "${FFMPEG_ARGS[@]}" -preset p7 "${LOCAL_OUTPUT}" 2>&1 | tee /tmp/ffmpeg.log
FFMPEG_EXIT_CODE=${PIPESTATUS[0]}

if [ "$FFMPEG_EXIT_CODE" -ne 0 ]; then
    echo "ERROR: FFmpeg transcoding failed with exit code ${FFMPEG_EXIT_CODE}"
    rm -f "${LOCAL_INPUT}"
    exit "$FFMPEG_EXIT_CODE"
fi

# Copy the output file to mounted path
echo "Step 5: Copying output file to GCS mounted path..."
cp "$LOCAL_OUTPUT" "$OUTPUT_PATH"

echo "Transcode job completed successfully!"
exit 0
