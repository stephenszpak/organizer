# syntax=docker/dockerfile:1

ARG ELIXIR_VERSION=1.16.2
ARG OTP_VERSION=26.2
ARG ALPINE_VERSION=3.19

FROM hexpm/elixir:${ELIXIR_VERSION}-erlang-${OTP_VERSION}-alpine-${ALPINE_VERSION} AS build
RUN apk add --no-cache build-base git npm
WORKDIR /app
ENV MIX_ENV=prod
COPY mix.exs .
COPY config config
RUN mix do local.hex --force, local.rebar --force, deps.get --only prod
COPY lib lib
COPY priv priv
RUN mix compile
RUN mix phx.digest
RUN mix release

FROM alpine:${ALPINE_VERSION}
RUN addgroup -S app && adduser -S app -G app
RUN apk add --no-cache openssl ncurses-libs
WORKDIR /app
ENV MIX_ENV=prod
COPY --from=build /app/_build/prod/rel/work_os .
USER app
ENV PHX_HOST=0.0.0.0 PORT=4000
EXPOSE 4000
CMD ["bin/work_os", "start"]

