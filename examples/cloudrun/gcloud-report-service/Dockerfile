# Copyright 2020 Google LLC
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

# --- Build stage ---
FROM golang:1.20-buster as builder
WORKDIR /app
COPY go.mod ./
RUN go mod download
COPY invoke.go ./
RUN go build -mod=readonly -v -o server

# --- Runtime stage ---
# Use the official Cloud SDK image as the base
FROM gcr.io/google.com/cloudsdktool/cloud-sdk:slim
WORKDIR /app
COPY --from=builder /app/server /app/server
COPY script.sh /app/
RUN chmod +x /app/script.sh

# Run the web service on container startup.
CMD ["/app/server"]
