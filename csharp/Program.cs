var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/", () => Results.Json(new
{
    service = "csharp",
    status = "ok",
    config = new
    {
        database_url = Environment.GetEnvironmentVariable("DATABASE_URI") ?? "",
        redis_endpoint = Environment.GetEnvironmentVariable("REDIS_ENDPOINT") ?? ""
    }
}));

app.Run("http://0.0.0.0:8080");
