# Use Node.js base image
FROM node:18

# Set working directory
WORKDIR /app

# Copy backend code
COPY backend/ ./backend/
COPY frontend/dist ./frontend/dist/

# Install backend dependencies
WORKDIR /app/backend
RUN npm install

# Expose port and run the app
EXPOSE 3000
CMD ["node", "server.js"]
