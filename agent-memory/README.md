# Agent Memory

## Honcho

### PgVector

```sh
pgvector/pgvector:pg15
POSTGRES_DB=postgres
POSTGRES_USER=postgres
POSTGRES_PASSWORD=postgres
POSTGRES_HOST_AUTH_METHOD=trust
PGDATA=/var/lib/postgresql/data/pgdata

volumes:
- ./database/init.sql:/docker-entrypoint-initdb.d/init.sql
- pgdata:/var/lib/postgresql/data
```

### (Optional) Redis 

```sh
redis:8.2
```


