# TODO Application with Quarkus


Updated version of https://github.com/quarkusio/todo-demo-app

## Compilation

```bash
mvn package
java -jar target/quarkus-app/quarkus-run.jar
```

Then, open: http://localhost:8080/

## Development mode

```bash
mvn compile quarkus:dev
```

Then, open: http://localhost:8080/

## Postgres - Run database

Run:

```bash
mkdir -p /tmp/quarkus-scott-pg-run
podman run -it --rm \
    --name postgres-quarkus-rest-http-crud \
    -e POSTGRES_USER=restcrud \
    -e POSTGRES_PASSWORD=restcrud \
    -e POSTGRES_DB=rest-crud \
    -v /tmp/quarkus-scott-pg-run:/var/run/postgresql:Z \
    -p 5432:5432 postgres:17
```

## Other links

- http://localhost:8080/q/health: Health Check
- http://localhost:8080/q/health-ui: Health UI
- http://localhost:8080/q/health/group: Health Group Check
- http://localhost:8080/q/health/group/*: Health Group Check
- http://localhost:8080/q/health/live: Health Liveness Check
- http://localhost:8080/q/health/ready: Health Readiness Check
- http://localhost:8080/q/health/started: Health Started Check
- http://localhost:8080/q/health/well: Health Wellness Check
- http://localhost:8080/q/metrics: Metrics
- http://localhost:8080/q/openapi: Open API Schema document
- http://localhost:8080/q/swagger-ui: Open API UI

- http://localhost:8080/q/graphql-ui: GraphQL UI: {query:allTodos { id title completed order url }}
curl -X POST http://localhost:8080/graphql \
  -H 'Content-Type: application/json' \
  --data '{"query":"{ allTodos { id title completed order url } }"}'

{ "data": { "allTodos": [
      { "id": 1, "title": "Introduction to Quarkus", "completed": true,  "order": 0, "url": null },
      { "id": 2, "title": "Hibernate with Panache",  "completed": false, "order": 1, "url": null },
      { "id": 3, "title": "Visit Quarkus web site",  "completed": false, "order": 2, "url": "https://quarkus.io" },
      { "id": 4, "title": "Star Quarkus project",    "completed": false, "order": 3, "url": "https://github.com/quarkusio/quarkus/" }
    ] } }