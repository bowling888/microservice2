FROM rust:1.88-alpine AS builder
WORKDIR /app
RUN apk add --no-cache musl-dev
COPY Cargo.toml ./
COPY src ./src
RUN cargo build --release

FROM alpine:3.21
WORKDIR /app
COPY --from=builder /app/target/release/rust-config-service /app/rust-config-service
EXPOSE 8080
CMD ["/app/rust-config-service"]
