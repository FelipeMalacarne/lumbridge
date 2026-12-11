FROM node:24-bookworm-slim

RUN npm install --global --prefix /opt/tsps-tools @yarnpkg/cli-dist@4.12.0 \
    && install -d -o node -g node /app
ENV PATH=/opt/tsps-tools/bin:$PATH
WORKDIR /app

COPY --chown=node:node package.json yarn.lock .yarnrc.yml ./
COPY --chown=node:node server/package.json server/yarn.lock server/.yarnrc.yml ./server/
COPY --chown=node:node client/package.json client/yarn.lock ./client/
USER node
RUN yarn install --immutable \
    && yarn --cwd server install --immutable \
    && yarn --cwd client install --immutable

COPY --chown=node:node . .
RUN yarn --cwd server build \
    && CI=false PUBLIC_URL=/ yarn --cwd client build

CMD ["yarn", "start:prod"]
