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

# [START cloudrun_helloworld_shell_dockerfile]
# Use the official lightweight Alpine image.
# https://hub.docker.com/_/alpine
FROM alpine:3

# Install netcat (nc).
RUN apk add --no-cache netcat-openbsd

# Copy local code to the container image.
COPY server.sh .

# Make the server script executable.
RUN chmod +x server.sh

# Run the web service on container startup.
CMD ["./server.sh"]
# [END cloudrun_helloworld_shell_dockerfile]
