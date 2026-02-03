# Java 21 Spring Boot

Full Spring Boot development environment.

## What's Included

- OpenJDK 21 (LTS)
- Maven
- PostgreSQL client

## VS Code Extensions

- Java Language Support
- Java Debugger + Test Runner
- Maven for Java
- Spring Boot Tools
- Spring Initializr

## Ports

- **8080**: Spring Boot application

## Usage

### Create New Project

Use Spring Initializr (VS Code command palette):
1. `Ctrl+Shift+P` → "Spring Initializr: Create a Maven Project"
2. Select Spring Boot version, dependencies
3. Generate project

Or use start.spring.io:
```bash
curl https://start.spring.io/starter.tgz \
  -d type=maven-project \
  -d language=java \
  -d javaVersion=21 \
  -d dependencies=web,data-jpa,postgresql \
  -d name=myapp | tar -xzvf -
```

### Run Application

```bash
mvn spring-boot:run
```

Or with the Spring Boot Dashboard in VS Code.

### Common Dependencies

Add to `pom.xml`:

```xml
<dependencies>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-web</artifactId>
    </dependency>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-data-jpa</artifactId>
    </dependency>
    <dependency>
        <groupId>org.postgresql</groupId>
        <artifactId>postgresql</artifactId>
        <scope>runtime</scope>
    </dependency>
</dependencies>
```

## Database Configuration

In `application.properties`:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/mydb
spring.datasource.username=postgres
spring.datasource.password=postgres
spring.jpa.hibernate.ddl-auto=update
```
