# 🎬 Movie Library API (Backend)

A Spring Boot REST API powering a personal movie library. Users search titles via OMDb,
save them to a serverless PostgreSQL database, and the data persists across sessions.
Engineered to run on free-tier cloud infrastructure with zero monthly cost.

## 🚀 Live Links
- **Frontend:** https://movie-library-ten-beta.vercel.app/
- **API:** https://movie-library-backend-fz7m.onrender.com/movies/api/movies
- **Health:** https://movie-library-backend-fz7m.onrender.com/movies/actuator/health

## 🛠️ Tech Stack
Java 21 · Spring Boot 3.2 · Spring Data JPA · PostgreSQL (Neon) · Docker · Render

## ✨ Engineering Highlights
1. **Serverless Postgres on free tier** — migrated from MySQL to Neon; HikariCP
   keep-alive prevents cold-start connection drops.
2. **JVM tuned for 512 MB** — `-XX:MaxRAMPercentage=60` + Serial GC so Spring Boot
   boots inside Render's free container without OOM crashes.
3. **Multi-stage Docker build** — Maven build phase separated from a lightweight JRE
   runtime; version-agnostic `*.jar` copy so version bumps never break the image.
4. **OMDb integration with dedup** — `searchAndSaveFromOMDb` fetches full details by
   `imdbID` and checks `findByImdbID` before saving, so the same title never duplicates.
5. **Production health probes** — Actuator exposes Kubernetes-style `liveness` /
   `readiness` groups; UptimeRobot pings them every 5 min to keep the stack warm.
6. **Locked-down CORS** — only the live frontend origin is allowed, credentials enabled.

## 📦 API Endpoints  (base path: `/movies`)
| Method | Path | Description |
|--------|------|-------------|
| `GET`  | `/api/movies` | List all saved movies |
| `POST` | `/api/movies` | Add a movie |
| `PUT`  | `/api/movies/{id}` | Update a movie |
| `DELETE` | `/api/movies/{id}` | Remove a movie |
| `GET`  | `/api/movies/search?title=` | Fetch from OMDb & save |
| `GET`  | `/actuator/health` | Liveness / readiness |

## 🏗️ Local Setup
1. `git clone https://github.com/MziwamangwevuNtutu/Movie-Library-Backend && cd Movie-Library-Backend`
2. Set env vars (`DATASOURCE_URL`, `DATASOURCE_USERNAME`, `DATASOURCE_PASSWORD`,
   `FRONTEND_URL`, `OMDB_API_KEY`) via a `.env` file or PowerShell `$env:`.
3. `mvn spring-boot:run` → API at `http://localhost:8080/movies/api/movies`

## 📄 License
MIT
