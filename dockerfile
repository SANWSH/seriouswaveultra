# Use a specific, stable version of Node.js
FROM node:20-slim

# Create and set the working directory inside the container
WORKDIR /app

# Copy package*.json files from your host to the container's WORKDIR
# This enables Docker to cache the npm install step efficiently
COPY package*.json ./

# Install dependencies (will run only if package*.json changes)
RUN npm install

# Copy the rest of your application code from your host to the container
COPY . .

# Define the command to run your application
CMD ["npm", "start"]