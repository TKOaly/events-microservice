FROM node:26-alpine

# Node 26 images no longer ship yarn or corepack
RUN npm install -g yarn@1.22.19

WORKDIR /app
COPY yarn.lock ./
COPY package.json ./
COPY tsconfig.json ./
COPY src ./src
COPY knexfile.ts ./
COPY migrations ./migrations

RUN yarn

RUN yarn build

EXPOSE 3001

CMD ["yarn", "start"]
