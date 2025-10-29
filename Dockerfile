# syntax=docker/dockerfile:1.4
FROM directus/directus:11.12.0
USER root
RUN corepack enable \
&& corepack prepare pnpm@latest-10 --activate \
&& chown node:node /directus
EXPOSE 8055
USER node
CMD : \
&& node /directus/cli.js bootstrap \
&& node /directus/cli.js start;
