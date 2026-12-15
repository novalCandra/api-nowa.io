FROM node:20

# Set working directory
WORKDIR /app

# Copy package files first (for caching)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy all files
COPY . .

# Generate Prisma client
RUN npx prisma generate

# Expose port
EXPOSE 2000

# Default command (can be overridden)
CMD ["npm", "run", "dev"]