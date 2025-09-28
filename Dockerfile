# Stage 1: Lambda ZIP-like (lightweight) 
# --------------------------------------
# Not a real Lambda runtime, just Node.js + your handler
# Useful for local logic testing, not for AWS deploy
FROM node:18-alpine AS lambda-light
WORKDIR /app
COPY lambda/package*.json ./ 
RUN npm install --production
COPY src/ ./src
COPY lambda/index.js .
CMD ["node", "index.js"]
EXPOSE 8080
# To run locally: docker run -p 8080:8080 <imageId>

# Stage 2: Express Container
# --------------------------------------
# Full container with HTTP server (runs anywhere)
FROM node:18-alpine AS container
WORKDIR /app
COPY container/package*.json ./
RUN npm install --production
COPY src/ ./src
COPY container/server.js .
CMD ["node", "server.js"]
EXPOSE 8080
# To run locally: docker run -p 8080:8080 <imageId>

# Stage 3: AWS Lambda Runtime (default)
# --------------------------------------
# This is the FINAL stage -> what you get if you just run `docker build`
FROM public.ecr.aws/lambda/nodejs:18 AS lambda-aws
WORKDIR /var/task
COPY src/ ./src
COPY lambda/index.js .
# Lambda expects CMD in the form: [ "fileName.exportedHandler" ]
CMD ["index.handler"]
EXPOSE 8080
# To run locally (emulates Lambda): docker run -p 9000:8080 <imageId>
# Then call: curl -XPOST "http://localhost:9000/2015-03-31/functions/function/invocations" -d '{}'