FROM lukemathwalker/cargo-chef:latest-rust-alpine AS chef
WORKDIR /src
RUN cargo install --locked trunk


FROM chef AS planner
COPY badux .
# Create dependencies
RUN cargo chef prepare --recipe-path /src/recipe.json


FROM chef AS builder
COPY --from=planner /src/recipe.json /src/recipe.json
# Build dependencies
RUN cargo chef cook --release --recipe-path /src/recipe.json
# Build application
COPY badux .
RUN rustup target add wasm32-unknown-unknown
RUN trunk build --release


FROM httpd:alpine
COPY --from=builder /src/dist /usr/local/apache2/htdocs/
