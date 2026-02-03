# Java 21 Maven

OpenJDK 21 with Maven build tool.

## What's Included

- OpenJDK 21 (LTS)
- Maven (latest from Debian repos)

## VS Code Extensions

- Java Language Support
- Java Debugger
- Java Test Runner
- Maven for Java

## Usage

### Create New Project

```bash
mvn archetype:generate \
  -DgroupId=com.example \
  -DartifactId=my-app \
  -DarchetypeArtifactId=maven-archetype-quickstart \
  -DinteractiveMode=false

cd my-app
```

### Build and Run

```bash
mvn clean package
java -jar target/my-app-1.0-SNAPSHOT.jar
```

### Common Commands

```bash
mvn compile          # Compile
mvn test            # Run tests
mvn package         # Create JAR
mvn clean           # Clean build
mvn dependency:tree # Show dependencies
```

## Project Structure

```
my-app/
├── src/
│   ├── main/
│   │   └── java/
│   └── test/
│       └── java/
├── target/
└── pom.xml
```
