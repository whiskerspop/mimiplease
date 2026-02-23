FROM node:18-slim

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install

# Copy everything else
COPY . .

# Build the React frontend
RUN npm run build

# Expose the port (Railway will override this with the PORT env var)
EXPOSE 3000

# Start the server using the ESM loader for tsx
CMD ["node", "--loader", "tsx/esm", "server.ts"]
