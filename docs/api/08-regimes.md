# Regimes

Base path: `/api/v1`

Regime representa a modalidade/turno de frequencia. Ele e usado em candidaturas, estudantes, turmas e na inferencia automatica da turma ao aprovar uma candidatura.

## Estados

```text
activo | inactivo
```

## Listar regimes

```http
GET /regimes?search=&estado=activo&page=1&pageSize=20
```

Response `200`:

```json
{
  "data": [
    {
      "id": "2707c90e-4374-4d36-b63d-62a37717dd9b",
      "nome": "Pos-Laboral",
      "descricao": "Aulas no periodo pos-laboral.",
      "totalTurmasActivas": 2,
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

## Criar regime

```http
POST /regimes
```

Request:

```json
{
  "nome": "Pos-Laboral",
  "descricao": "Aulas no periodo pos-laboral.",
  "estado": "activo"
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `nome` | Obrigatorio, max 100, unico. |
| `descricao` | Opcional, max 255. |
| `estado` | Opcional, `activo` ou `inactivo`. |

Response `201`:

```json
{
  "data": {
    "id": "2707c90e-4374-4d36-b63d-62a37717dd9b",
    "nome": "Pos-Laboral",
    "descricao": "Aulas no periodo pos-laboral.",
    "estado": "activo",
    "createdAt": "2026-05-31T13:00:00Z"
  }
}
```

## Actualizar regime

```http
PATCH /regimes/:id
```

Request:

```json
{
  "nome": "Pos-Laboral",
  "descricao": "Aulas no periodo pos-laboral.",
  "estado": "activo"
}
```

Response `200`:

```json
{
  "data": {
    "id": "2707c90e-4374-4d36-b63d-62a37717dd9b",
    "nome": "Pos-Laboral",
    "descricao": "Aulas no periodo pos-laboral.",
    "estado": "activo",
    "updatedAt": "2026-05-31T13:30:00Z"
  }
}
```

## Remover regime

```http
DELETE /regimes/:id
```

Response `204`: sem body.

Regra: se existir candidatura, estudante ou turma com este regime, devolver `409` e orientar inactivacao.
