# .NET 8 Barebones

Minimal .NET 8 SDK development environment.

## What's Included

- .NET 8 SDK
- C# compiler
- NuGet package manager

## VS Code Extensions

- C# (ms-dotnettools.csharp)
- C# Dev Kit (ms-dotnettools.csdevkit)
- .NET Runtime (ms-dotnettools.vscode-dotnet-runtime)

## Usage

### New Console App

```bash
dotnet new console -n MyApp
cd MyApp
dotnet run
```

### New Class Library

```bash
dotnet new classlib -n MyLibrary
```

### Install Global Tools

```bash
dotnet tool install -g dotnet-ef
dotnet tool install -g dotnet-format
```

## Customization

Add NuGet packages:

```bash
dotnet add package Newtonsoft.Json
```
