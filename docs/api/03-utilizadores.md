# Utilizadores

Base path: `/api/v1`

Utilizadores sao contas internas que acedem ao SIGA-EBA. Estudantes nao precisam ser utilizadores neste MVP, excepto se futuramente existir portal do estudante.

## Estados

```text
activo | inactivo | bloqueado
```

## Listar utilizadores

```http
GET /utilizadores?search=&role=&estado=&page=1&pageSize=20&sort=nome
```

Response `200`:

```json
{
  "data": [
    {
      "id": "f0d426e5-d23c-4770-85c3-4215f4e7034f",
      "nome": "Secretaria Academica",
      "email": "secretaria@eba.ac.mz",
      "telefone": "840000001",
      "estado": "activo",
      "roles": [
        {
          "id": "3b8df0f6-c035-4989-b255-2d1d43c16a6e",
          "codigo": "secretaria",
          "nome": "Secretaria"
        }
      ],
      "ultimoLoginAt": "2026-05-31T10:00:00Z",
      "createdAt": "2026-05-31T10:00:00Z"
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

## Criar utilizador

```http
POST /utilizadores
```

Request:

```json
{
  "nome": "Secretaria Academica",
  "email": "secretaria@eba.ac.mz",
  "telefone": "840000001",
  "password": "senha-temporaria",
  "passwordConfirmation": "senha-temporaria",
  "roleIds": [
    "3b8df0f6-c035-4989-b255-2d1d43c16a6e"
  ],
  "estado": "activo"
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `nome` | Obrigatorio, max 160. |
| `email` | Obrigatorio, email valido, unico em `users.email`. |
| `telefone` | Opcional, max 30. |
| `password` | Obrigatorio, minimo 8, confirmada. |
| `roleIds` | Obrigatorio, array, minimo 1, roles activas. |
| `estado` | Opcional, `activo`, `inactivo`, `bloqueado`. |

Response `201`:

```json
{
  "data": {
    "id": "f0d426e5-d23c-4770-85c3-4215f4e7034f",
    "nome": "Secretaria Academica",
    "email": "secretaria@eba.ac.mz",
    "telefone": "840000001",
    "estado": "activo",
    "roles": [
      {
        "id": "3b8df0f6-c035-4989-b255-2d1d43c16a6e",
        "codigo": "secretaria",
        "nome": "Secretaria"
      }
    ],
    "createdAt": "2026-05-31T13:00:00Z"
  }
}
```

## Obter utilizador

```http
GET /utilizadores/:id
```

Response `200`:

```json
{
  "data": {
    "id": "f0d426e5-d23c-4770-85c3-4215f4e7034f",
    "nome": "Secretaria Academica",
    "email": "secretaria@eba.ac.mz",
    "telefone": "840000001",
    "estado": "activo",
    "roles": [
      {
        "id": "3b8df0f6-c035-4989-b255-2d1d43c16a6e",
        "codigo": "secretaria",
        "nome": "Secretaria"
      }
    ],
    "permissoes": [
      "applications.list",
      "applications.view"
    ],
    "ultimoLoginAt": "2026-05-31T10:00:00Z",
    "createdAt": "2026-05-31T10:00:00Z",
    "updatedAt": "2026-05-31T10:00:00Z"
  }
}
```

## Actualizar utilizador

```http
PATCH /utilizadores/:id
```

Request:

```json
{
  "nome": "Secretaria Academica",
  "telefone": "840000002",
  "password": "nova-senha-temporaria",
  "passwordConfirmation": "nova-senha-temporaria",
  "estado": "activo"
}
```

Response `200`:

```json
{
  "data": {
    "id": "f0d426e5-d23c-4770-85c3-4215f4e7034f",
    "nome": "Secretaria Academica",
    "email": "secretaria@eba.ac.mz",
    "telefone": "840000002",
    "estado": "activo",
    "updatedAt": "2026-05-31T13:30:00Z"
  }
}
```

## Actualizar roles do utilizador

```http
PUT /utilizadores/:id/roles
```

Request:

```json
{
  "roleIds": [
    "3b8df0f6-c035-4989-b255-2d1d43c16a6e"
  ]
}
```

Regra: `PUT` sincroniza a lista exacta de roles do utilizador.

Response `200`:

```json
{
  "data": {
    "id": "f0d426e5-d23c-4770-85c3-4215f4e7034f",
    "roles": [
      {
        "id": "3b8df0f6-c035-4989-b255-2d1d43c16a6e",
        "codigo": "secretaria",
        "nome": "Secretaria"
      }
    ],
    "updatedAt": "2026-05-31T13:30:00Z"
  }
}
```

## Remover utilizador

```http
DELETE /utilizadores/:id
```

Response `204`: sem body.

Regras:

- Nao permitir remover o proprio utilizador autenticado.
- Se houver auditoria, analises de candidatura, aprovacoes, pagamentos ou outros movimentos, inactivar em vez de remover.

Response `409`:

```json
{
  "error": {
    "code": "utilizador_com_historico",
    "message": "Este utilizador possui movimentos no sistema. Inactive o utilizador em vez de remover."
  }
}
```
