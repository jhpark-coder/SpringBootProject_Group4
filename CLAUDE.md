# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Nexus is a full-stack e-commerce and creator platform that integrates real-time chat, product management, subscriptions, and content editing. The project uses a multi-service architecture with Spring Boot, NestJS, and React.

## Key Technologies

- **Backend**: Spring Boot 3.5.3, Spring Data JPA, Spring Security, QueryDSL
- **Frontend**: React (Vite), TailwindCSS, Thymeleaf for SSR
- **Real-time**: NestJS with Socket.IO for chat/notifications
- **Database**: H2 (dev), MariaDB/MySQL (prod)
- **Deployment**: Docker, Docker Compose
- **Payment**: iamport (KG이니시스)

## Architecture

### Backend Services
- **Spring Boot** (`src/main/java/com/creatorworks/nexus/`): Main REST API and business logic
  - Domain packages: `member`, `order`, `product`, `chat`, `notification`, `auction`, `faq`, `keyword`
  - Security: OAuth2, JWT, Spring Security
  - Data access: JPA/Hibernate with QueryDSL

### Frontend Applications
- **Editor SPA** (`src/main/editor/`): Vite + React + TailwindCSS
- **Chat Manager** (`src/main/chatManager/`): React-based admin chat dashboard
- **SSR Templates** (`src/main/resources/templates/`): Thymeleaf server-side rendering

### Real-time Server
- **NestJS** (`notification-server/`): WebSocket server for real-time chat and notifications

## Common Development Commands

### Spring Boot Backend
```bash
# Run development server
./mvnw spring-boot:run

# Build project
./mvnw clean package

# Run tests
./mvnw test

# Run a specific test class
./mvnw test -Dtest=TestClassName

# Run a specific test method
./mvnw test -Dtest=TestClassName#methodName
```

### NestJS Notification Server
```bash
cd notification-server

# Install dependencies
npm install

# Run development server
npm run start:dev

# Build for production
npm run build

# Run tests
npm test

# Lint code
npm run lint
```

### React Applications (Editor/Chat Manager)
```bash
# For editor app
cd src/main/editor
# or for chat manager
cd src/main/chatManager

# Install dependencies
npm install

# Run development server
npm run dev

# Build for production
npm run build

# Run tests (if configured)
npm test
```

### Docker Operations
```bash
# Build and run all services
docker-compose up --build

# Development environment
docker-compose -f docker-compose.dev.yml up

# Stop all services
docker-compose down
```

## Database Management

The project uses H2 for development and MariaDB/MySQL for production. Database configuration is in `application.properties`.

- H2 Console (dev): http://localhost:8080/h2-console
  - JDBC URL: `jdbc:h2:tcp://localhost/~/test`
  - Username: `sa`
  - Password: (empty)

## Project Structure Patterns

### Domain-Driven Design
Each domain module follows a consistent structure:
```
domain/
├── controller/     # REST endpoints
├── service/        # Business logic
├── repository/     # Data access layer
├── entity/         # JPA entities
├── dto/           # Data transfer objects
└── exception/     # Domain-specific exceptions
```

### Security Configuration
- OAuth2 integration for social login (Google)
- JWT for API authentication
- Role-based access control (ROLE_USER, ROLE_ADMIN)
- CORS configuration for frontend integration

### Real-time Communication
- NestJS server handles WebSocket connections
- Socket.IO for bidirectional communication
- Event-based message handling
- Integration with Spring Boot API for data persistence

## Key Integration Points

1. **Frontend-Backend**: React apps communicate with Spring Boot via REST APIs
2. **Real-time Integration**: NestJS WebSocket server bridges frontend and backend for live features
3. **Authentication Flow**: Spring Security handles auth, passes tokens to frontend, validated in API calls
4. **File Uploads**: Configured for up to 500MB files, stored in `./uploads` directory

## Environment Configuration

- Development: Uses H2 database, hot-reload enabled
- Production: MariaDB/MySQL, Docker deployment
- Active profile set in `application.properties`: `spring.profiles.active`

## Testing Strategy

- Spring Boot: JUnit tests for services, repositories, and controllers
- NestJS: Jest for unit and e2e tests
- Frontend: Component testing with React Testing Library (if configured)

## Important Considerations

- Path matching uses Ant pattern matcher for SPA routing compatibility
- Redis caching enabled for performance
- iamport payment integration requires API keys (stored as environment variables in production)
- File upload directory must be created before running the application