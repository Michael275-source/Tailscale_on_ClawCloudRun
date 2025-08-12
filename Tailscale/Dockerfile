# Stage 1: Build your application
# This line tells Docker what base ingredients to use. 'golang:1.16.2-alpine3.13' is a pre-built image with the Go programming language and tools.
FROM golang:1.16.2-alpine3.13 AS builder

# This line sets the working directory inside the container to '/app'. It's like saying "do all the following steps in this folder."
WORKDIR /app

# This line copies all the files from your computer's project folder into the '/app' folder inside the container.
COPY . .

# This line is the command to build your application. 'go build -o my-app .' is a Go command that compiles your code and names the final executable 'my-app'.
# IMPORTANT: You will need to change this line if your application is not written in Go.
# For example, for a Node.js app, it might be 'RUN npm install' and for a Python app, it might be 'pip install -r requirements.txt'.
RUN go build -o my-app .

# --- The first part of the recipe is done. Now for the second part. ---

# Stage 2: Create the final image with Tailscale
# We start with a very small and lightweight base image called 'alpine:latest'. This keeps the final container small.
FROM alpine:latest

# These lines update the software inside the container and install a necessary certificate. You don't need to worry about what they do, just know they are needed for Tailscale to work.
RUN apk update && apk add ca-certificates && rm -rf /var/cache/apk/*

# This line copies your finished application ('my-app') from the first stage ('builder') into this new, smaller container.
COPY --from=builder /app/my-app /app/my-app

# These lines copy the Tailscale software from an official Tailscale container image into our new container.
COPY --from=docker.io/tailscale/tailscale:stable /usr/local/bin/tailscaled /usr/local/bin/tailscaled
COPY --from=docker.io/tailscale/tailscale:stable /usr/local/bin/tailscale /usr/local/bin/tailscale

# We're going to use a special script to start everything. These lines copy that script into the container and make it executable (runnable).
COPY start.sh /start.sh
RUN chmod +x /start.sh

# This is the final and most important instruction. It tells the container that when it starts, it should run the 'start.sh' script.
CMD ["/start.sh"]