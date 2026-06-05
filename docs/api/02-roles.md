# Roles e Permissoes

Base path: `/api/v1`

Roles agrupam permissoes. O frontend deve decidir visibilidade de menus, botoes e accoes usando `permissoes` retornadas na sessao actual.

## Estados de role

```text
activa | inactiva
```

## Roles iniciais recomendadas

```text
admin | secretaria | financeiro | professor | coordenador
```

Exemplos de decisoes no frontend:

| Role/permissao | Impacto na UI |
| --- | --- |
| `professor` | Nao cria curso, cadeira, turma, utilizador ou role. |
| `subjects.create` | Mostra botao de criar cadeira. |
| `classes.assign_subjects` | Mostra accao "Atribuir cadeiras" na lista de turmas. |
| `applications.approve` | Mostra botao aprovar candidatura. |
| `payments.create` | Permite regularizar dividas e cobrar taxas. |

## Listar roles

```http
GET /roles?search=&estado=&page=1&pageSize=20&sort=nome
```

Response `200`:

```json
{
  "data": [
    {
      "id": "2eb7d1fb-20b4-4f50-8e6f-68612debf9af",
      "codigo": "admin",
      "nome": "Administrador",
      "descricao": "Acesso total ao sistema.",
      "totalPermissoes": 32,
      "totalUtilizadores": 1,
      "estado": "activa"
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

## Obter role

```http
GET /roles/:id
```

Response `200`:

```json
{
  "data": {
    "id": "2eb7d1fb-20b4-4f50-8e6f-68612debf9af",
    "codigo": "admin",
    "nome": "Administrador",
    "descricao": "Acesso total ao sistema.",
    "estado": "activa",
    "permissoes": [
      {
        "id": "f095e621-16d3-41a4-8d29-ef872a9a0b9b",
        "codigo": "students.list",
        "nome": "Listar estudantes",
        "grupo": "Estudantes"
      }
    ]
  }
}
```

## Criar role

```http
POST /roles
```

Request:

```json
{
  "codigo": "coordenador",
  "nome": "Coordenador",
  "descricao": "Acesso operacional a turmas e cadeiras.",
  "permissionIds": [
    "f095e621-16d3-41a4-8d29-ef872a9a0b9b"
  ],
  "estado": "activa"
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `codigo` | Obrigatorio, max 60, unico, formato curto e estavel. |
| `nome` | Obrigatorio, max 120. |
| `descricao` | Opcional, max 255. |
| `permissionIds` | Opcional, array de UUIDs existentes. |
| `estado` | Opcional, `activa` ou `inactiva`. |

Response `201`:

```json
{
  "data": {
    "id": "c79a9734-41d6-4b70-b8ff-e7a8f2983780",
    "codigo": "coordenador",
    "nome": "Coordenador",
    "totalPermissoes": 1,
    "estado": "activa",
    "createdAt": "2026-05-31T13:00:00Z"
  }
}
```

## Actualizar role

```http
PATCH /roles/:id
```

Request:

```json
{
  "nome": "Coordenador Academico",
  "descricao": "Acesso operacional academico.",
  "estado": "activa"
}
```

Response `200`:

```json
{
  "data": {
    "id": "c79a9734-41d6-4b70-b8ff-e7a8f2983780",
    "codigo": "coordenador",
    "nome": "Coordenador Academico",
    "estado": "activa",
    "updatedAt": "2026-05-31T13:30:00Z"
  }
}
```

## Actualizar permissoes da role

```http
PUT /roles/:id/permissoes
```

Request:

```json
{
  "permissionIds": [
    "f095e621-16d3-41a4-8d29-ef872a9a0b9b",
    "bbccaf8c-bf4e-4d75-a827-7fd69f9ea35e"
  ]
}
```

Regra: `PUT` sincroniza a lista exacta de permissoes da role.

Response `200`:

```json
{
  "data": {
    "id": "2eb7d1fb-20b4-4f50-8e6f-68612debf9af",
    "codigo": "admin",
    "nome": "Administrador",
    "totalPermissoes": 2,
    "updatedAt": "2026-05-31T13:30:00Z"
  }
}
```

## Listar permissoes

```http
GET /permissoes?grupo=&search=
```

Response `200`:

```json
{
  "data": [
    {
      "id": "f095e621-16d3-41a4-8d29-ef872a9a0b9b",
      "codigo": "students.list",
      "nome": "Listar estudantes",
      "grupo": "Estudantes",
      "descricao": "Permite consultar estudantes."
    }
  ]
}
```

## Remover role

```http
DELETE /roles/:id
```

Response `204`: sem body.

Regra: role associada a utilizadores deve ser inactivada, nao removida.
