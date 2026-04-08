#!/bin/sh

# Copyright 2021 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# [START cloudrun_jobs_shell_script]
echo "Starting job execution..."

# Check for index and count environment variables (for parallel execution)
if [ -n "$CLOUD_RUN_TASK_INDEX" ]; then
  echo "Executing task $CLOUD_RUN_TASK_INDEX of $CLOUD_RUN_TASK_COUNT"
fi

# Simulate workload
echo "Job running..."
sleep 2

echo "Job completed successfully."
exit 0
# [END cloudrun_jobs_shell_script]
