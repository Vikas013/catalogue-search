# Project Context
Spring Boot 3.4+ (Java 21, Maven) + Docker PostgreSQL 17 (`preflight-pg`, DB `catalog_db`, user `catalog_user`, pass `catalog_pass`, port `5432`) for a YouTube refactoring tutorial on `GET /api/products/search`.

# Hard Constraints
- Keep `GET /api/products/search` JSON response contract intact (`query`, `page`, `size`, `count`, `elapsedMs`, `items[]`).
- Do NOT mention, hint at, or pre-create `pg_trgm`, `tsvector`, GIN indexes, or `V2__*.sql` migrations unless explicitly instructed in the current phase.
- Target 5-file delta for the refactor stage: `ProductRepository.java`, `ProductSearchService.java`, `ProductSearchIntegrationTest.java`, `V2__*.sql`, and `postman/postman-run-report.json`.

# Verification Commands
- Start DB: `docker compose up -d`
- Check row count: `docker exec -i preflight-pg psql -U catalog_user -d catalog_db -c "SELECT count(*) FROM products;"`
- Run tests: `./mvnw test`
