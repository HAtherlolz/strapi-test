FROM node:18-alpine

WORKDIR /app

RUN apk add --no-cache bash python3 make g++ libc6-compat

COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 1337

CMD ["npm", "run", "develop"]