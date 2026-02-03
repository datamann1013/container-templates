# .NET 8 Web API

ASP.NET Core Web API development environment with Entity Framework.

## What's Included

### SDK & Runtime
- .NET 8 SDK
- ASP.NET Core

### Global Tools
- dotnet-ef (Entity Framework CLI)
- dotnet-aspnet-codegenerator (scaffolding)

## VS Code Extensions

- C# + C# Dev Kit
- REST Client (for API testing)

## Ports

- **5000**: HTTP
- **5001**: HTTPS

## Usage

### New Web API Project

```bash
dotnet new webapi -n MyApi
cd MyApi
dotnet run
```

### With Entity Framework

```bash
# Add EF packages
dotnet add package Microsoft.EntityFrameworkCore
dotnet add package Microsoft.EntityFrameworkCore.SqlServer
dotnet add package Microsoft.EntityFrameworkCore.Design

# Create migration
dotnet ef migrations add InitialCreate

# Update database
dotnet ef database update
```

### Swagger

Swagger UI is available at: `http://localhost:5000/swagger`

## Multi-Container with SQL Server

```yaml
services:
  app:
    image: ghcr.io/datamann1013/devcontainer-csharp:net8-webapi
    volumes:
      - .:/workspace
    ports:
      - "5000:5000"
    depends_on:
      - db

  db:
    image: mcr.microsoft.com/mssql/server:2022-latest
    environment:
      ACCEPT_EULA: Y
      SA_PASSWORD: YourStrong!Passw0rd
    ports:
      - "1433:1433"
```
