# Alpine version of node
FROM node:18-alpine

# Create app directory
WORKDIR /usr/src/app

# Install app dependencies
# Copying package.json first allows Docker to cache this layer
COPY package*.json ./

RUN npm install

# Bundle app source
COPY . .

# Expose the application port (usually 8080 for this project)
EXPOSE 8081

# Start the application
CMD [ "node", "server.js" ]
