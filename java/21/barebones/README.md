# Java 21 Barebones

Minimal OpenJDK 21 development environment.

## What's Included

- OpenJDK 21 (LTS)
- javac compiler
- JAVA_HOME configured

## VS Code Extensions

- Language Support for Java (Red Hat)
- Debugger for Java
- Test Runner for Java
- Project Manager for Java

## Usage

### Compile and Run

```bash
# Single file
javac MyApp.java
java MyApp

# With Java 11+ single-file execution
java MyApp.java
```

### Environment

```bash
echo $JAVA_HOME
# /usr/lib/jvm/java-21-openjdk-amd64
```

## Note

For real projects, use the Maven or Spring Boot variants which include build tools.
