FROM node:20-alpine AS base

FROM base AS deps
RUN apk add --no-cache libc6-compat
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm ci

FROM base AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
# 确保构建时 blog.json 存在（即使为空也不影响构建）
RUN if [ ! -f blog.json ]; then echo '{}' > blog.json; fi
ENV NEXT_TELEMETRY_DISABLED 1
RUN npm run build

FROM base AS runner
WORKDIR /app
ENV NODE_ENV production
ENV NEXT_TELEMETRY_DISABLED 1
COPY --from=builder /app/public ./public
COPY --from=builder /app/.next/standalone ./
COPY --from=builder /app/.next/static ./.next/static
# 将完整的 blog.json 复制到 /app/data/ 目录
# 首次创建 named volume 时，Docker 会把镜像内的文件复制到 volume 中
RUN mkdir -p /app/data
COPY --from=builder /app/blog.json /app/data/blog.json
EXPOSE 3000
ENV PORT 3000
ENV HOSTNAME "0.0.0.0"
CMD ["node", "server.js"]