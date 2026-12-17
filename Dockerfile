# syntax=docker/dockerfile:1
# check=error=true

# Built and deployed by Kamal (config/deploy.yml). Ruby version must match .ruby-version.
ARG RUBY_VERSION=4.0.10
FROM docker.io/library/ruby:$RUBY_VERSION-slim AS base

WORKDIR /webapp

# Runtime packages:
# - libvips: Active Storage image variants
# - sqlite3, tar: dbconsole and the backup jobs
# - cron: the cron role runs scheduled jobs from config/schedule.rb
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y cron curl libjemalloc2 libvips sqlite3 tar && \
    ln -s /usr/lib/$(uname -m)-linux-gnu/libjemalloc.so.2 /usr/local/lib/libjemalloc.so && \
    rm -rf /var/lib/apt/lists /var/cache/apt/archives

ENV RAILS_ENV="production" \
    BUNDLE_DEPLOYMENT="1" \
    BUNDLE_PATH="/usr/local/bundle" \
    BUNDLE_WITHOUT="development:test" \
    LD_PRELOAD="/usr/local/lib/libjemalloc.so"

# Throw-away build stage to reduce size of final image
FROM base AS build

RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y build-essential git libyaml-dev pkg-config && \
    rm -rf /var/lib/apt/lists /var/cache/apt/archives

COPY Gemfile Gemfile.lock .ruby-version ./
RUN bundle install && \
    rm -rf ~/.bundle/ "${BUNDLE_PATH}"/ruby/*/cache "${BUNDLE_PATH}"/ruby/*/bundler/gems/*/.git && \
    bundle exec bootsnap precompile -j 1 --gemfile

COPY . .

RUN bundle exec bootsnap precompile -j 1 app/ lib/

# Precompile assets (including the Tailwind build) without the production master key
RUN SECRET_KEY_BASE_DUMMY=1 ./bin/rails assets:precompile

# Final stage for app image
FROM base

ARG GIT_COMMIT_HASH
ARG GIT_COMMIT_COUNT
ENV GIT_COMMIT_HASH=$GIT_COMMIT_HASH \
    GIT_COMMIT_COUNT=$GIT_COMMIT_COUNT

COPY --from=build "${BUNDLE_PATH}" "${BUNDLE_PATH}"
COPY --from=build /webapp /webapp

RUN chmod +x /webapp/entrypoint.sh /webapp/cron-executor.sh && \
    ln -s /webapp/entrypoint.sh /usr/bin/entrypoint.sh

EXPOSE 3000
ENTRYPOINT ["entrypoint.sh"]
