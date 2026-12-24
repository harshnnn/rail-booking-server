<div align="center">

# Rail Booking API

**Backend service for high-concurrency railway reservations, built with Java 21 and Spring Boot 4.2.1.**

![Java](https://img.shields.io/badge/Java-21-ED8B00?style=flat-square&logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-4.2.1-6DB33F?style=flat-square&logo=springboot&logoColor=white)
![Maven](https://img.shields.io/badge/Maven-Build-C71A36?style=flat-square&logo=apachemaven&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Primary_DB-4169E1?style=flat-square&logo=postgresql&logoColor=white)
![Redis](https://img.shields.io/badge/Redis-Coordination-DC382D?style=flat-square&logo=redis&logoColor=white)
![Flyway](https://img.shields.io/badge/Flyway-Migrations-CC0200?style=flat-square&logo=flyway&logoColor=white)
![Packaging](https://img.shields.io/badge/Packaging-JAR-334155?style=flat-square)
![Config](https://img.shields.io/badge/Config-YAML-CB171E?style=flat-square&logo=yaml&logoColor=white)

<p>
  <a href="#overview">Overview</a> &nbsp;·&nbsp;
  <a href="#architecture">Architecture</a> &nbsp;·&nbsp;
  <a href="#tech-stack">Tech Stack</a> &nbsp;·&nbsp;
  <a href="#project-structure">Project Structure</a> &nbsp;·&nbsp;
  <a href="#getting-started">Getting Started</a> &nbsp;·&nbsp;
  <a href="#configuration">Configuration</a> &nbsp;·&nbsp;
  <a href="#roadmap">Roadmap</a>
</p>

</div>

---

## Overview

**Rail Booking API** (`com.rail:booking`) is a backend-only REST service packaged as an executable JAR with embedded Apache Tomcat. It is designed around a modular monolith architecture focused on predictable persistence, versioned schema migrations, and concurrency-safe reservation workflows rather than basic CRUD endpoints.

**Core design principles:**
- **Database-first integrity** — Flyway owns schema evolution; Hibernate validates against the live PostgreSQL schema.
- **Fast edge coordination** — Redis handles thread-safe caching, pipelining, and temporary reservation holds ahead of database writes.
- **Environment-driven config** — YAML configuration backed by environment variables so the same JAR artifact runs cleanly across local and cloud environments.
- **Secure by default** — Spring Security guards request access via a customizable filter chain.

---

## Architecture

```mermaid
flowchart LR
    Client(["API Client"]) --> Security["Spring Security<br/>Auth & Filter Chain"]
    Security --> Web["Spring Web (MVC)<br/>REST Controllers"]
    Web --> Service["Domain Services<br/>Modular Monolith"]
    Service --> JPA["Spring Data JPA<br/>Hibernate ORM"]
    Service --> Redis["Spring Data Redis<br/>Holds & Caching"]
    JPA --> PG[("PostgreSQL<br/>Source of Truth")]
    Flyway["Flyway Migration<br/>Versioned SQL"] -.->|migrates| PG
```

---

## Tech Stack

### Project Metadata

| Property | Value |
| :--- | :--- |
| **Build Tool** | Apache Maven |
| **Language** | Java 21 |
| **Framework** | Spring Boot `4.2.1` |
| **Group ID** | `com.rail` |
| **Artifact ID** | `booking` |
| **Base Package** | `com.rail.booking` |
| **Packaging** | Executable `JAR` (Embedded Tomcat) |
| **Configuration** | `YAML` (`application.yaml`) |

### Core Dependencies

| Dependency | Category | Role |
| :--- | :--- | :--- |
| **Spring Web** | Web | RESTful APIs built on Spring MVC with embedded Apache Tomcat |
| **Spring Data JPA** | SQL | Relational persistence via Jakarta Persistence (JPA) and Hibernate |
| **Spring Security** | Security | Authentication and role-based access control filter chain |
| **Spring Data Redis (Access+Driver)** | NoSQL | Thread-safe Redis client supporting pipelining, codecs, Sentinel, and Cluster |
| **PostgreSQL Driver** | SQL | JDBC/R2DBC connectivity to PostgreSQL |
| **Flyway Migration** | SQL | Version-controlled, repeatable database schema migrations |

---

## Project Structure

Recommended modular-monolith layout under the backend module root:

```text
booking/
├── .mvn/                         # Maven wrapper metadata
├── mvnw / mvnw.cmd               # Cross-platform Maven wrapper scripts
├── pom.xml                       # Dependencies & build plugins
└── src/
    ├── main/
    │   ├── java/com/rail/booking/
    │   │   ├── BookingApplication.java
    │   │   ├── auth/             # Authentication & security configuration
    │   │   ├── catalog/          # Stations, trains, routes, schedules
    │   │   ├── inventory/        # Berth/segment availability & Redis holds
    │   │   ├── booking/          # Reservation lifecycle & idempotency
    │   │   └── shared/           # Exception handling, clock, Redis/DB primitives
    │   └── resources/
    │       ├── application.yaml  # Base environment-driven configuration
    │       └── db/migration/     # Flyway SQL scripts (V1__*.sql, V2__*.sql, ...)
    └── test/
        └── java/com/rail/booking/
            └── BookingApplicationTests.java
```

---

## Getting Started

### Prerequisites

- **Java 21** (JDK)
- **PostgreSQL** instance (local or containerized)
- **Redis** instance (local or containerized)
- Maven Wrapper is bundled (`mvnw` / `mvnw.cmd`), so a global Maven install is optional

### 1. Clone the repository

```bash
git clone [https://github.com/harshnnn/rail-booking.git](https://github.com/harshnnn/rail-booking.git)
cd rail-booking
```

### 2. Configure environment variables

Export the datasource and Redis connection details matching your local instances (defaults shown below):

<details>
<summary><b>macOS / Linux (Bash / Zsh)</b></summary>

```bash
export DB_URL=jdbc:postgresql://localhost:5432/rail_booking
export DB_USERNAME=postgres
export DB_PASSWORD=postgres
export REDIS_HOST=localhost
export REDIS_PORT=6379
```

</details>

<details>
<summary><b>Windows (PowerShell)</b></summary>

```powershell
$env:DB_URL="jdbc:postgresql://localhost:5432/rail_booking"
$env:DB_USERNAME="postgres"
$env:DB_PASSWORD="postgres"
$env:REDIS_HOST="localhost"
$env:REDIS_PORT="6379"
```

</details>

### 3. Run in development mode

```bash
# macOS / Linux
./mvnw spring-boot:run

# Windows (PowerShell)
.\mvnw.cmd spring-boot:run
```

### 4. Build & run as a standalone JAR

```bash
# Build executable JAR
./mvnw clean package -DskipTests

# Run packaged artifact
java -Duser.timezone=UTC -jar target/booking-0.0.1-SNAPSHOT.jar
```

> [!TIP]
> Passing `-Duser.timezone=UTC` is especially helpful on Windows machines in regions like India where older JVM timezone IDs (`Asia/Calcutta`) can be rejected by recent PostgreSQL images during connection startup.

---

## Configuration

Minimal `src/main/resources/application.yaml` starter aligned with this stack:

```yaml
spring:
  application:
    name: booking
  datasource:
    url: ${DB_URL:jdbc:postgresql://localhost:5432/rail_booking}
    username: ${DB_USERNAME:postgres}
    password: ${DB_PASSWORD:postgres}
  jpa:
    open-in-view: false
    hibernate:
      ddl-auto: validate
    properties:
      hibernate:
        jdbc:
          time_zone: UTC
  flyway:
    enabled: true
    locations: classpath:db/migration
  data:
    redis:
      host: ${REDIS_HOST:localhost}
      port: ${REDIS_PORT:6379}
      timeout: 2s

server:
  port: ${SERVER_PORT:8080}
```

> [!NOTE]
> With Spring Boot 4 modular auto-configuration, verify `flyway-database-postgresql` is present alongside the Flyway starter in `pom.xml` so PostgreSQL migrations run automatically at startup.

---

## Testing & Verification

```bash
# Run unit / context tests (macOS / Linux)
./mvnw test

# Run unit / context tests (Windows PowerShell)
.\mvnw.cmd test "-DargLine=-Duser.timezone=UTC"
```

---

## Roadmap

| Stage | Milestone | Status |
| :--- | :--- | :--- |
| **Phase 0** | Spring Boot `4.2.1` scaffold (`com.rail:booking`), Maven, Java 21, YAML, core dependencies | Ready |
| **Phase 1** | Flyway baseline schema, Redis atomic segment holds, idempotent booking API, concurrency tests | Planned |
| **Phase 2** | Station/train search, live berth availability overlay, authentication & RBAC rules | Planned |
| **Phase 3** | Cancellations, waitlist/RAC queue promotion, outbox publisher hardening | Planned |
| **Phase 4** | CI pipeline, containerization (`Dockerfile`), metrics & load-test benchmarks | Planned |

---
## API

1.  /trains
        -request (fromstation, tostation, traveldate, quota, class)
        -response (list of train, per train (name, number, timings(per timing(arrival time, departure time))))
2.  /trains/trainno/seats
        -request (train no, date, class)
        -response (train no, date, per class seats)
3.  /AddPassenger
        -request (list of passenger, boarding station, train name, train no, from station, to station, class, quota, travel date, distance, payment method)
        -response (fare cost, list of passenger, boarding station, train name, train no, from station, to station, class, quota, travel date, distance, payment method, availibility(RAC, Waiting, Available Queue))
4.  /
---
<div align="center">

Maintained by **Harsh Ranjan Pathak** ([@harshnnn](https://github.com/harshnnn)) · [Repository](https://github.com/harshnnn/rail-booking)

</div>

