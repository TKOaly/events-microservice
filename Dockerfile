# Pinned by digest: 26.15.1 fixes CVE-2026-143945 (JSON.parse memory corruption)
FROM node:26.15.1-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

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
