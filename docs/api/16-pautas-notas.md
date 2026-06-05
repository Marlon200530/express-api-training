# Pautas e Notas

Base path: `/api/v1`

Pauta representa a folha de avaliacao de uma cadeira aberta para uma turma e periodo. Nota representa o resultado de um estudante dentro dessa pauta.

## Estados da pauta

```text
rascunho | submetida | aprovada | fechada
```

## Estados da nota

```text
pendente | lancada | anulada
```

## Sugestoes para barra de pesquisa

```http
GET /pautas/sugestoes?search=&periodoLectivoId=&turmaId=&limit=8
```

Uso: autocomplete da tela de pautas. A UI deve mostrar sugestoes quando o utilizador digita no campo, sem tabela auxiliar.

Response `200`:

```json
{
  "data": [
    {
      "ofertaId": "c6dfda90-0194-4a1a-a492-aa0db5794998",
      "pautaId": "86c3fcd7-9f8c-43d7-8e35-3329fdf718d0",
      "label": "Introducao a Teologia - 1o Ano Pos-Laboral",
      "cadeira": "Introducao a Teologia",
      "turma": {
        "id": "2ab0c048-9c38-4481-b24c-6278742a940b",
        "nome": "1o Ano - Pos-Laboral",
        "regime": "Pos-Laboral"
      },
      "periodo": {
        "id": "978a1015-5916-40dd-afc6-a8a50986f9c2",
        "nome": "1o Trimestre"
      },
      "estadoPauta": "rascunho"
    }
  ]
}
```

Regras por role:

- Professor ve apenas ofertas/pautas associadas a ele.
- Professor nao precisa filtrar por ano, regime ou estado na UI; esses campos devem ser removidos para essa role.
- Coordenador/admin podem pesquisar todas as pautas.

## Listar pautas

```http
GET /pautas?search=&turmaId=&periodoLectivoId=&estado=&professorId=&page=1&pageSize=20
```

Response `200`:

```json
{
  "data": [
    {
      "id": "86c3fcd7-9f8c-43d7-8e35-3329fdf718d0",
      "ofertaId": "c6dfda90-0194-4a1a-a492-aa0db5794998",
      "cadeira": "Introducao a Teologia",
      "turma": "1o Ano - Pos-Laboral",
      "regime": "Pos-Laboral",
      "periodo": "1o Trimestre",
      "totalEstudantes": 18,
      "notasLancadas": 12,
      "estado": "rascunho",
      "updatedAt": "2026-05-31T13:00:00Z"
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

## Criar ou abrir pauta para uma oferta

```http
POST /pautas
```

Request:

```json
{
  "ofertaId": "c6dfda90-0194-4a1a-a492-aa0db5794998"
}
```

Regras:

- Se ja existir pauta para a oferta, retornar a pauta existente com `200`.
- Se nao existir, criar pauta `rascunho` e gerar linhas de notas para estudantes inscritos na cadeira.
- Apenas ofertas activas podem gerar pauta.

Response `201`:

```json
{
  "data": {
    "id": "86c3fcd7-9f8c-43d7-8e35-3329fdf718d0",
    "ofertaId": "c6dfda90-0194-4a1a-a492-aa0db5794998",
    "estado": "rascunho",
    "totalEstudantes": 18
  }
}
```

## Obter pauta

```http
GET /pautas/:id
```

Response `200`:

```json
{
  "data": {
    "id": "86c3fcd7-9f8c-43d7-8e35-3329fdf718d0",
    "estado": "rascunho",
    "cadeira": {
      "id": "79de847c-1162-49d8-a650-a1f996f5cc35",
      "nome": "Introducao a Teologia"
    },
    "turma": {
      "id": "2ab0c048-9c38-4481-b24c-6278742a940b",
      "nome": "1o Ano - Pos-Laboral",
      "regime": "Pos-Laboral"
    },
    "periodo": {
      "id": "978a1015-5916-40dd-afc6-a8a50986f9c2",
      "nome": "1o Trimestre"
    },
    "notas": [
      {
        "id": "a7e730db-7706-4b6a-bbea-67b9454af57a",
        "estudante": {
          "id": "4ef63c88-c3d7-42f3-9f0d-69319a46593b",
          "codigo": "EBA-2026-001",
          "nomeCompleto": "Celeste Macamo"
        },
        "nota": 15,
        "resultado": "aprovado",
        "estado": "lancada"
      }
    ]
  }
}
```

## Lancar/actualizar nota

```http
PATCH /pautas/:pautaId/notas/:notaId
```

Request:

```json
{
  "nota": 15
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `nota` | Obrigatorio, numeric, minimo 0, maximo 20. |

Regra: so pautas em `rascunho` podem receber alteracao directa de notas.

Response `200`:

```json
{
  "data": {
    "id": "a7e730db-7706-4b6a-bbea-67b9454af57a",
    "nota": 15,
    "resultado": "aprovado",
    "estado": "lancada",
    "updatedAt": "2026-05-31T13:40:00Z"
  }
}
```

## Submeter pauta

```http
POST /pautas/:id/submeter
```

Request: sem body.

Regra: todas as notas obrigatorias devem estar lancadas antes da submissao.

Response `200`:

```json
{
  "data": {
    "id": "86c3fcd7-9f8c-43d7-8e35-3329fdf718d0",
    "estado": "submetida",
    "submetidaAt": "2026-05-31T14:00:00Z"
  }
}
```

## Aprovar pauta

```http
POST /pautas/:id/aprovar
```

Request: sem body.

Regra: apenas coordenador/admin. Ao aprovar, as notas passam a contar para progresso academico e renovacao.

Response `200`:

```json
{
  "data": {
    "id": "86c3fcd7-9f8c-43d7-8e35-3329fdf718d0",
    "estado": "aprovada",
    "aprovadaAt": "2026-05-31T14:10:00Z"
  }
}
```

## Notas de um estudante

```http
GET /estudantes/:id/notas?anoLectivoId=&periodoLectivoId=
```

Response `200`:

```json
{
  "data": [
    {
      "pautaId": "86c3fcd7-9f8c-43d7-8e35-3329fdf718d0",
      "cadeira": "Introducao a Teologia",
      "periodo": "1o Trimestre",
      "nota": 15,
      "resultado": "aprovado",
      "estado": "lancada"
    }
  ]
}
```
