# Auth

Base path: `/api/v1`

Autenticacao por sessao usando cookie `HttpOnly`, CSRF activo quando aplicavel e respostas JSON.

## Cookies e CSRF

Frontend deve obter CSRF antes do login quando a arquitectura usar proteccao CSRF para SPA:

```http
GET /csrf-cookie
```

Headers recomendados para chamadas autenticadas:

```http
Accept: application/json
X-Requested-With: XMLHttpRequest
```

O backend deve devolver `401` para sessao ausente/expirada e `403` para sessao valida sem permissao.

## Criar sessao

```http
POST /sessoes
```

Request:

```json
{
  "email": "admin@eba.ac.mz",
  "password": "senha-segura",
  "remember": true
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `email` | Obrigatorio, email valido. |
| `password` | Obrigatorio, string. |
| `remember` | Opcional, boolean. |

Fluxo:

1. Validar credenciais.
2. Verificar se o utilizador esta `activo`.
3. Regenerar a sessao.
4. Carregar roles e permissoes efectivas.
5. Retornar utilizador autenticado.

Response `200`:

```json
{
  "data": {
    "user": {
      "id": "6f843a0e-90b9-4568-9af8-b703f7dbb1f5",
      "nome": "Administrador EBA",
      "email": "admin@eba.ac.mz",
      "telefone": "840000000",
      "estado": "activo",
      "roles": [
        {
          "id": "2eb7d1fb-20b4-4f50-8e6f-68612debf9af",
          "codigo": "admin",
          "nome": "Administrador"
        }
      ],
      "permissoes": [
        "dashboard.admin.view",
        "students.list",
        "classes.assign_subjects"
      ]
    }
  }
}
```

Response `422`:

```json
{
  "error": {
    "code": "invalid_credentials",
    "message": "Email ou password invalidos."
  }
}
```

Response `403`:

```json
{
  "error": {
    "code": "user_inactive",
    "message": "Este utilizador esta inactivo."
  }
}
```

## Sessao actual

```http
GET /sessoes/actual
```

Response `200`:

```json
{
  "data": {
    "user": {
      "id": "6f843a0e-90b9-4568-9af8-b703f7dbb1f5",
      "nome": "Administrador EBA",
      "email": "admin@eba.ac.mz",
      "telefone": "840000000",
      "estado": "activo",
      "roles": [
        {
          "id": "2eb7d1fb-20b4-4f50-8e6f-68612debf9af",
          "codigo": "admin",
          "nome": "Administrador"
        }
      ],
      "permissoes": [
        "dashboard.admin.view",
        "students.list"
      ]
    }
  }
}
```

Response `401`:

```json
{
  "error": {
    "code": "unauthenticated",
    "message": "Sessao expirada ou inexistente."
  }
}
```

## Terminar sessao

```http
DELETE /sessoes/actual
```

Fluxo:

1. Fazer logout do guard actual.
2. Invalidar sessao.
3. Regenerar token CSRF.

Response `204`: sem body.

## Perfil actual

```http
GET /perfil
```

Response `200`:

```json
{
  "data": {
    "id": "6f843a0e-90b9-4568-9af8-b703f7dbb1f5",
    "nome": "Administrador EBA",
    "email": "admin@eba.ac.mz",
    "telefone": "840000000",
    "rolePrincipal": "admin",
    "permissoes": [
      "dashboard.admin.view",
      "students.list"
    ]
  }
}
```

## Actualizar perfil

```http
PATCH /perfil
```

Request:

```json
{
  "nome": "Administrador EBA",
  "telefone": "840000000",
  "passwordActual": "senha-antiga",
  "novaPassword": "nova-senha",
  "novaPasswordConfirmation": "nova-senha"
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `nome` | Opcional, max 160. |
| `telefone` | Opcional, max 30. |
| `passwordActual` | Obrigatorio quando `novaPassword` for enviada. |
| `novaPassword` | Opcional, minimo 8, confirmada. |

Response `200`:

```json
{
  "data": {
    "id": "6f843a0e-90b9-4568-9af8-b703f7dbb1f5",
    "nome": "Administrador EBA",
    "email": "admin@eba.ac.mz",
    "telefone": "840000000",
    "updatedAt": "2026-05-31T13:00:00Z"
  }
}
```
