# Lightweight Node.js base image (Alpine is small & secure)
FROM node:18-alpine

# Container ke andar working directory set karein
WORKDIR /app

# Sirf package.json copy karein (caching ke liye)
COPY package*.json ./

# Sirf production dependencies install karein
RUN npm install --only=production

# Baaki app code copy karein
COPY . .

# Security best practice: non-root user se app chalayein
USER node

# App port expose karein
EXPOSE 3000

# App start karein
CMD ["npm", "start"]