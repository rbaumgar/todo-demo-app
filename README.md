# TODO Application with Quarkus


Branches:

* `master` - use H2 (in memory), no native support
* `postgresql` - use posgresql, support native mode 

## Compilation

```bash
mvn package
java -jar target/todo-backend-1.0-SNAPSHOT-runner.jar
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
docker run --ulimit memlock=-1:-1 -it --rm=true --memory-swappiness=0 \
    --name postgres-quarkus-rest-http-crud \
    -e POSTGRES_USER=restcrud \
    -e POSTGRES_PASSWORD=restcrud \
    -e POSTGRES_DB=rest-crud \
    -p 5432:5432 postgres:10.5
```

## Other links

- http://localhost:8080/q/graphql-ui: GraphQL UI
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

