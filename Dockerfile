FROM node:22-slim

WORKDIR /app

# yarn 1.x ships with the official node image, so no mise/corepack download is needed
COPY package.json yarn.lock ./
RUN yarn install --frozen-lockfile --non-interactive && yarn cache clean

COPY . .
RUN yarn build

ENV NODE_ENV=production
EXPOSE 5001

CMD ["node", "dist/main"]
