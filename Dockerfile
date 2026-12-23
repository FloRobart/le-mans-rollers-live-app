# Web version of Le Mans Rollers Live, served by nginx.
# The CI of FloRobart/github-ci builds this file as is: the Flutter build happens inside the first stage.

#=======#
# Build #
#=======#

FROM debian:13-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0 AS build

# Same version as environment.flutter in pubspec.yaml: "flutter pub get" refuses any other one,
# so a forgotten update stops the build instead of producing a different application.
# The archive and its checksum are listed in
# https://storage.googleapis.com/flutter_infra_release/releases/releases_linux.json (x86-64 only).
ARG FLUTTER_VERSION=3.47.9
ARG FLUTTER_ARCHIVE_SHA256=25ed8c3c29d51a7353f2a944310b478af8214920639524b19c50a19e6c044c5a

# git: the Flutter SDK reads its own version from its git history.
# unzip: the Flutter tool downloads the web engine as a zip archive.
RUN apt-get update \
    && apt-get install --yes --no-install-recommends ca-certificates curl git unzip xz-utils \
    && rm -rf /var/lib/apt/lists/*

# The official archive rather than a community image: none of them publishes every Flutter version,
# and the checksum guarantees the SDK is the one Google released.
# --no-same-owner: owned by another user, the SDK would be refused by git ("dubious ownership").
RUN curl --fail --silent --show-error --location --output /tmp/flutter.tar.xz \
        "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" \
    && echo "${FLUTTER_ARCHIVE_SHA256}  /tmp/flutter.tar.xz" | sha256sum --check --strict \
    && tar --extract --no-same-owner --file /tmp/flutter.tar.xz --directory /opt \
    && rm /tmp/flutter.tar.xz

ENV PATH="/opt/flutter/bin:${PATH}"

# Tells Flutter it runs on a build server. Otherwise it asks the cloud metadata address
# (169.254.169.254) whether it does, and waits forever on a network where nothing answers.
ENV BOT=true

# No outgoing call that is not needed to build the application
RUN flutter --disable-analytics

WORKDIR /application

# Dependencies first: this layer stays cached while only the code changes.
# --enforce-lockfile: the exact versions of pubspec.lock, as in the CI.
COPY pubspec.yaml pubspec.lock ./
RUN flutter pub get --enforce-lockfile

COPY . .

# --no-web-resources-cdn: the rendering engine (CanvasKit) is served by this image instead of
# www.gstatic.com, so the application does not depend on a third party to start.
# No --dart-define: the addresses of the APIs are given when the container starts (see nginx/).
RUN flutter build web --release --no-web-resources-cdn

#=======#
# Serve #
#=======#

FROM nginx:1.30.9-alpine@sha256:83cc137be6094da4a311e2882a048eb15d463ff06250f4c05dd611d27468bdce

# Given by the CI, for example "1.5.0" or "1.5.0-rc.2".
ARG APP_VERSION=dev
LABEL org.opencontainers.image.version="${APP_VERSION}"

# The site of the image is replaced by the template of nginx/templates/, written to
# /etc/nginx/conf.d/ at each start by the entrypoint of the image: the directory must be
# writable by the unprivileged user below.
RUN rm /etc/nginx/conf.d/default.conf \
    && chown 1800:1800 /etc/nginx/conf.d

COPY nginx/nginx.conf /etc/nginx/nginx.conf
COPY nginx/templates/ /etc/nginx/templates/

# Only these variables are replaced in the template: the "$" variables of nginx stay untouched
ENV NGINX_ENVSUBST_FILTER="^(APP_NAME|DATA_URL|AUTH_URL)$"

COPY --from=build /application/build/web /usr/share/nginx/html

# Compressed once here rather than on each request: nginx sends the .gz file next to the
# original (gzip_static). The engine and the application weigh several megabytes.
RUN find /usr/share/nginx/html -type f \
        \( -name '*.html' -o -name '*.js' -o -name '*.mjs' -o -name '*.wasm' -o -name '*.json' \
        -o -name '*.css' -o -name '*.svg' -o -name '*.otf' -o -name '*.ttf' \) \
        -exec gzip -9 -k {} +

# Fixed UID/GID, the same as the other images of Le Mans Rollers Live
USER 1800:1800
