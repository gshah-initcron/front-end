FROM node:16-alpine

WORKDIR /app

# Copy package.json and yarn.lock
COPY package*.json yarn.lock ./

# Install dependencies
RUN yarn install --frozen-lockfile

# Copy the rest of the application code
COPY . .

# Expose the port the app runs on
EXPOSE 8079

# Define the health check
HEALTHCHECK CMD curl --fail http://localhost:8079/metrics || exit 1

# Start the application
CMD [ "node", "server.js" ]