ARG BASE_IMAGE=imd0odo/rust-chef-trunk:tagname

# ── planner ───────────────────────────────────────────────────────────────────
FROM ${BASE_IMAGE} AS planner
COPY badux .
RUN cargo chef prepare --recipe-path recipe.json


# ── builder ───────────────────────────────────────────────────────────────────
FROM ${BASE_IMAGE} AS builder
COPY --from=planner /src/recipe.json recipe.json
# Cook deps for the WASM target — without --target wasm32-unknown-unknown trunk
# would recompile all dependencies from scratch regardless of cargo-chef.
RUN --mount=type=cache,target=/sccache \
    cargo chef cook --release --target wasm32-unknown-unknown --recipe-path recipe.json
COPY badux .
RUN --mount=type=cache,target=/sccache \
    trunk build --release


# ── runtime ───────────────────────────────────────────────────────────────────
FROM httpd:2.4-alpine
COPY --from=builder /src/dist /usr/local/apache2/htdocs/
COPY .htaccess /usr/local/apache2/htdocs/
COPY ./httpd.conf /usr/local/apache2/conf/httpd.conf
