# Use Node.js image as base
FROM node:18

# Set working directory inside container
WORKDIR /usr/src/app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# Copy all app files
COPY . .

# Tell Docker the port your app uses
EXPOSE 3000

# Command to start your app
CMD ["npm", "start"]
