# C# Service

- Runtime: .NET 8 ASP.NET Core
- Package manager: NuGet / dotnet CLI
- Dependencies file: `csharp-config-service.csproj`
- Source code: `Program.cs`

## Environment variables

- `DATABASE_URI`
- `REDIS_ENDPOINT`
- `PORT` (default `8080`)

## Run locally

```bash
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" dotnet run
```

## Automation

```bash
chmod +x script.bash
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" ./script.bash
```
