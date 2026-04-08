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

# [START cloudrun_helloworld_shell_server]
while true
do
  # Listen on port $PORT (default 8080) and respond with "Hello World"
  printf "HTTP/1.1 200 OK\n\nHello World\n" | nc -l -p "${PORT:-8080}"
done
# [END cloudrun_helloworld_shell_server]
