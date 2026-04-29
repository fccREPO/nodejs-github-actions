# Use a slim Node.js image
FROM node:20-slim

# Set working directory
WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install --production

# Copy the rest of the application
COPY . .

# Expose the application port
EXPOSE 4545

# Start the application
CMD ["npm", "start"]
