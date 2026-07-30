FROM node:20-alpine

# Install build dependencies for compiling native addons (better-sqlite3, argon2)
RUN apk add --no-cache python3 make g++ gcc libc-dev

RUN npm install -g pnpm

WORKDIR /app

COPY package.json pnpm-lock.yaml ./

# Allow build scripts for compiling native modules
RUN pnpm config set ignore-scripts false && pnpm config set only-built-dependencies "*"

RUN pnpm install

COPY . .

EXPOSE 2000

ENV PORT=2000
ENV HOST=0.0.0.0

CMD ["pnpm", "dev", "--host"]
