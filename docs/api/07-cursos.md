# Cursos

Base path: `/api/v1`

Curso define a estrutura curricular base usada por candidaturas, estudantes, turmas e cadeiras.

## Estados

```text
activo | inactivo
```

## Listar cursos

```http
GET /cursos?search=&estado=&page=1&pageSize=20&sort=nome
```

Response `200`:

```json
{
  "data": [
    {
      "id": "524c399e-f269-4810-b51b-6615b57138e6",
      "codigo": "TEO-BAS",
      "nome": "Teologia Basica",
      "duracaoAnos": 4,
      "totalCadeiras": 24,
      "totalTurmasActivas": 3,
      "estado": "activo"
    }
  ],
  "meta": {
    "page": 1,
    "pageSize": 20,
    "total": 1,
    "totalPages": 1
  }
}
```

## Criar curso

```http
POST /cursos
```

Request:

```json
{
  "codigo": "TEO-BAS",
  "nome": "Teologia Basica",
  "duracaoAnos": 4,
  "estado": "activo"
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `codigo` | Obrigatorio, max 30, unico, uppercase recomendado. |
| `nome` | Obrigatorio, max 160, unico. |
| `duracaoAnos` | Obrigatorio, integer, minimo 1, maximo 10. |
| `estado` | Opcional, `activo` ou `inactivo`. Default `activo`. |

Response `201`:

```json
{
  "data": {
    "id": "524c399e-f269-4810-b51b-6615b57138e6",
    "codigo": "TEO-BAS",
    "nome": "Teologia Basica",
    "duracaoAnos": 4,
    "estado": "activo",
    "createdAt": "2026-05-31T13:00:00Z"
  }
}
```

## Obter curso

```http
GET /cursos/:id
```

Response `200`:

```json
{
  "data": {
    "id": "524c399e-f269-4810-b51b-6615b57138e6",
    "codigo": "TEO-BAS",
    "nome": "Teologia Basica",
    "duracaoAnos": 4,
    "estado": "activo",
    "resumo": {
      "totalCadeiras": 24,
      "totalTurmas": 5,
      "totalEstudantesActivos": 84
    },
    "createdAt": "2026-05-31T13:00:00Z",
    "updatedAt": "2026-05-31T13:00:00Z"
  }
}
```

## Actualizar curso

```http
PATCH /cursos/:id
```

Request:

```json
{
  "nome": "Teologia Basica",
  "duracaoAnos": 4,
  "estado": "activo"
}
```

Regra: reduzir `duracaoAnos` so e permitido se nao existirem cadeiras ou turmas acima do novo limite.

Response `200`:

```json
{
  "data": {
    "id": "524c399e-f269-4810-b51b-6615b57138e6",
    "codigo": "TEO-BAS",
    "nome": "Teologia Basica",
    "duracaoAnos": 4,
    "estado": "activo",
    "updatedAt": "2026-05-31T13:30:00Z"
  }
}
```

## Remover curso

```http
DELETE /cursos/:id
```

Response `204`: sem body.

Regra: curso com turmas, cadeiras, candidaturas ou estudantes associados deve ser inactivado, nao removido fisicamente.

Response `409`:

```json
{
  "error": {
    "code": "curso_com_movimento",
    "message": "Este curso possui dados associados. Inactive o curso em vez de remover."
  }
}
```
