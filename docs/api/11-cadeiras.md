# Cadeiras

Base path: `/api/v1`

Cadeira e a disciplina curricular de um curso. Ela so fica disponivel para estudantes quando for atribuida a uma turma dentro de um periodo lectivo.

## Estados

```text
activo | inactivo
```

## Listar cadeiras

```http
GET /cadeiras?search=&cursoId=&anoCurricular=&estado=&page=1&pageSize=20&sort=nome
```

Response `200`:

```json
{
  "data": [
    {
      "id": "79de847c-1162-49d8-a650-a1f996f5cc35",
      "codigo": "CAD-TEO-101",
      "nome": "Introducao a Teologia",
      "curso": {
        "id": "524c399e-f269-4810-b51b-6615b57138e6",
        "codigo": "TEO-BAS",
        "nome": "Teologia Basica"
      },
      "anoCurricular": 1,
      "preco": 750,
      "totalOfertasActivas": 1,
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

## Criar cadeira

```http
POST /cadeiras
```

Request:

```json
{
  "cursoId": "524c399e-f269-4810-b51b-6615b57138e6",
  "codigo": "CAD-TEO-101",
  "nome": "Introducao a Teologia",
  "anoCurricular": 1,
  "preco": 750,
  "estado": "activo"
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `cursoId` | Obrigatorio, curso activo. |
| `codigo` | Obrigatorio, max 40, unico dentro do curso. |
| `nome` | Obrigatorio, max 160, unico dentro do curso e ano curricular. |
| `anoCurricular` | Obrigatorio, integer, entre 1 e `curso.duracaoAnos`. |
| `preco` | Obrigatorio, decimal, minimo 0. |
| `estado` | Opcional, `activo` ou `inactivo`. |

Response `201`:

```json
{
  "data": {
    "id": "79de847c-1162-49d8-a650-a1f996f5cc35",
    "codigo": "CAD-TEO-101",
    "nome": "Introducao a Teologia",
    "cursoId": "524c399e-f269-4810-b51b-6615b57138e6",
    "anoCurricular": 1,
    "preco": 750,
    "estado": "activo",
    "createdAt": "2026-05-31T13:00:00Z"
  }
}
```

## Obter cadeira

```http
GET /cadeiras/:id
```

Response `200`:

```json
{
  "data": {
    "id": "79de847c-1162-49d8-a650-a1f996f5cc35",
    "codigo": "CAD-TEO-101",
    "nome": "Introducao a Teologia",
    "curso": {
      "id": "524c399e-f269-4810-b51b-6615b57138e6",
      "nome": "Teologia Basica"
    },
    "anoCurricular": 1,
    "preco": 750,
    "estado": "activo",
    "resumo": {
      "ofertasActivas": 1,
      "ofertasHistoricas": 3,
      "estudantesInscritos": 18
    },
    "createdAt": "2026-05-31T13:00:00Z",
    "updatedAt": "2026-05-31T13:00:00Z"
  }
}
```

## Actualizar cadeira

```http
PATCH /cadeiras/:id
```

Request:

```json
{
  "nome": "Introducao a Teologia",
  "anoCurricular": 1,
  "preco": 750,
  "estado": "activo"
}
```

Regras:

- Alterar `preco` nao altera ofertas ja criadas; cada oferta usa `precoSnapshot`.
- Alterar `anoCurricular` so e permitido se a cadeira nao estiver atribuida a uma turma/periodo.

Response `200`:

```json
{
  "data": {
    "id": "79de847c-1162-49d8-a650-a1f996f5cc35",
    "nome": "Introducao a Teologia",
    "anoCurricular": 1,
    "preco": 750,
    "estado": "activo",
    "updatedAt": "2026-05-31T13:30:00Z"
  }
}
```

## Remover cadeira

```http
DELETE /cadeiras/:id
```

Response `204`: sem body.

Regra: cadeira ja atribuida a turma/periodo deve ser inactivada, nao removida fisicamente.

Response `409`:

```json
{
  "error": {
    "code": "cadeira_com_movimento",
    "message": "Esta cadeira possui ofertas, notas ou pagamentos. Inactive a cadeira em vez de remover."
  }
}
```

## Estudantes da cadeira aberta

```http
GET /cadeiras-abertas/:ofertaId/estudantes?page=1&pageSize=20
```

Response `200`:

```json
{
  "data": [
    {
      "id": "4ef63c88-c3d7-42f3-9f0d-69319a46593b",
      "codigo": "EBA-2026-001",
      "nomeCompleto": "Celeste Macamo",
      "turma": "1o Ano - Pos-Laboral",
      "estadoMatricula": "activa",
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
