from node:22-alpine

# Set the working directory
workdir /app

COPY package*.json ./

run npm ci

copy . .    

expose 3000

cmd ["npm", "start"]