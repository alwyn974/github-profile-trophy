# Use an official Deno image
FROM denoland/deno:latest

# Set the working directory
WORKDIR /app

# Cache dependencies
COPY deps.ts .
COPY deno.json .
RUN deno cache main.ts --lock-write

# Copy the rest of the application code
COPY . .

# Expose the port the app runs on
EXPOSE 8080

# Define the command to run the app
CMD ["deno", "task", "start"]
