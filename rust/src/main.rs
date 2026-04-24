use actix_web::{get, App, HttpServer, Responder};
use serde::Serialize;

#[derive(Serialize)]
struct Config {
    database_url: String,
    redis_endpoint: String,
}

#[derive(Serialize)]
struct ResponseBody {
    service: String,
    status: String,
    config: Config,
}

#[get("/")]
async fn index() -> impl Responder {
    actix_web::web::Json(ResponseBody {
        service: "rust".to_string(),
        status: "ok".to_string(),
        config: Config {
            database_url: std::env::var("DATABASE_URI").unwrap_or_default(),
            redis_endpoint: std::env::var("REDIS_ENDPOINT").unwrap_or_default(),
        },
    })
}

#[actix_web::main]
async fn main() -> std::io::Result<()> {
    let port = std::env::var("PORT").unwrap_or_else(|_| "8080".to_string());
    HttpServer::new(|| App::new().service(index))
        .bind(format!("0.0.0.0:{port}"))?
        .run()
        .await
}
