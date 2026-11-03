# Flutter web build served by unprivileged nginx.
# The build stage carries the whole Flutter SDK (several GB); the runtime
# stage is only nginx plus the compiled build/web folder.

# ---- build ------------------------------------------------------------------
# Pin FLUTTER_IMAGE to an exact SDK tag (for example ghcr.io/cirruslabs/flutter:3.38.0)
# when you need byte-for-byte reproducible builds.
ARG FLUTTER_IMAGE=ghcr.io/cirruslabs/flutter:stable
FROM ${FLUTTER_IMAGE} AS build
WORKDIR /app

# Dependency manifests first so `pub get` is cached until they change.
COPY pubspec.yaml pubspec.lock ./
RUN flutter pub get --enforce-lockfile

COPY . .
RUN flutter build web --release

# ---- runtime: unprivileged nginx listens on 8080 ----------------------------
FROM nginxinc/nginx-unprivileged:1.29-alpine AS runtime
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build/web /usr/share/nginx/html
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://127.0.0.1:8080/health || exit 1
CMD ["nginx", "-g", "daemon off;"]
