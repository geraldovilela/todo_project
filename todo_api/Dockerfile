# Backend Dockerfile
FROM elixir:1.15-alpine

# Install build dependencies
RUN apk add --no-cache \
  build-base \
  git \
  nodejs \
  npm \
  postgresql-client \
  inotify-tools

# Set working directory
WORKDIR /app

# Install Hex and Rebar
RUN mix local.hex --force && \
  mix local.rebar --force

# Copy mix files
COPY mix.exs mix.lock ./

# Install dependencies
RUN mix deps.get && \
  mix deps.compile

# Copy application code
COPY . .

# Get dependencies again and compile (in case mix.exs was updated)
RUN mix deps.get && \
  mix compile

# Expose port
EXPOSE 4000

# Start command will be provided by docker-compose
CMD ["mix", "phx.server"]
