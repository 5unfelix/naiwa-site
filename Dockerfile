FROM python:3.12-slim

# Node 运行时从 npmmirror 下载的官方 Linux x64 包复制进来，
# 避免构建机无法访问 Docker Hub / nodejs.org 时拉不到 node 镜像。
COPY node-linux.tar.gz /tmp/node-linux.tar.gz
RUN mkdir -p /opt/node \
    && tar -xzf /tmp/node-linux.tar.gz -C /opt/node --strip-components=1 \
    && ln -sf /opt/node/bin/node /usr/local/bin/node \
    && ln -sf /opt/node/bin/npm /usr/local/bin/npm \
    && rm -f /tmp/node-linux.tar.gz

WORKDIR /app
COPY . .

ENV NODE_ENV=production \
    PORT=3000

EXPOSE 3000

CMD ["node", "server.js"]
