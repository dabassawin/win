# 📘 API Reference — Win Backend

## Base URL

```
http://localhost:3000/api
```

## Authentication

> 🚧 Authentication is not yet implemented. This section will be updated when JWT or session-based auth is added.

---

## Endpoints

### System

#### `GET /api/health`

Returns the current health status of the API.

**Response** `200 OK`

```json
{
  "status": "ok",
  "service": "win-backend",
  "timestamp": "2026-03-31T04:00:00Z"
}
```

---

## OpenAPI Specification

The full API specification is maintained in OpenAPI 3.0 format at:

```
shared/contracts/openapi.yaml
```

You can view it with tools like:
- [Swagger Editor](https://editor.swagger.io/) — paste the YAML content
- [Swagger UI](https://swagger.io/tools/swagger-ui/) — point at the spec file
- VS Code extension: **OpenAPI (Swagger) Editor**
