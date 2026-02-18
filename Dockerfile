# Build Phase

#specific version of Node to avoid bugs!
FROM node:16-alpine as builder 

WORKDIR '/app'
COPY package.json .
RUN npm install
COPY . .
RUN npm run builder

#Run Phase
FROM nginx 
COPY --from=builder /app/Build /usr/share/nginx/html
