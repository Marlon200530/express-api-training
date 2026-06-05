# Periodos Lectivos

Base path: `/api/v1`

Periodo lectivo delimita quando uma oferta de cadeira decorre dentro de um ano lectivo.

## Estados

```text
planeado | aberto | encerrado | cancelado
```

## Listar anos lectivos

```http
GET /anos-lectivos?estado=&page=1&pageSize=20
```

Response `200`:

```json
{
  "data": [
    {
      "id": "0cd0ec2d-6dd8-445f-8c8c-1a803e077b76",
      "ano": 2026,
      "dataInicio": "2026-01-20",
      "dataFim": "2026-12-10",
      "estado": "activo",
      "periodos": 3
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

## Ano lectivo actual

```http
GET /anos-lectivos/actual
```

Response `200`:

```json
{
  "data": {
    "id": "0cd0ec2d-6dd8-445f-8c8c-1a803e077b76",
    "ano": 2026,
    "dataInicio": "2026-01-20",
    "dataFim": "2026-12-10",
    "estado": "activo"
  }
}
```

## Listar periodos lectivos

```http
GET /periodos-lectivos?anoLectivoId=&estado=&page=1&pageSize=20
```

Response `200`:

```json
{
  "data": [
    {
      "id": "978a1015-5916-40dd-afc6-a8a50986f9c2",
      "anoLectivo": {
        "id": "0cd0ec2d-6dd8-445f-8c8c-1a803e077b76",
        "ano": 2026
      },
      "nome": "1o Trimestre",
      "dataInicio": "2026-01-20",
      "dataFim": "2026-04-20",
      "estado": "aberto"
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

## Criar periodo lectivo

```http
POST /periodos-lectivos
```

Request:

```json
{
  "anoLectivoId": "0cd0ec2d-6dd8-445f-8c8c-1a803e077b76",
  "nome": "1o Trimestre",
  "dataInicio": "2026-01-20",
  "dataFim": "2026-04-20",
  "estado": "planeado"
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `anoLectivoId` | Obrigatorio, ano lectivo existente. |
| `nome` | Obrigatorio, max 120, unico dentro do ano lectivo. |
| `dataInicio` | Obrigatorio, data dentro do ano lectivo. |
| `dataFim` | Obrigatorio, posterior ou igual a `dataInicio`, dentro do ano lectivo. |
| `estado` | Opcional, default `planeado`. |

Regra: periodos do mesmo ano lectivo nao devem sobrepor datas.

Response `201`:

```json
{
  "data": {
    "id": "978a1015-5916-40dd-afc6-a8a50986f9c2",
    "anoLectivoId": "0cd0ec2d-6dd8-445f-8c8c-1a803e077b76",
    "nome": "1o Trimestre",
    "dataInicio": "2026-01-20",
    "dataFim": "2026-04-20",
    "estado": "planeado",
    "createdAt": "2026-05-31T13:00:00Z"
  }
}
```

## Actualizar periodo lectivo

```http
PATCH /periodos-lectivos/:id
```

Request:

```json
{
  "nome": "1o Trimestre",
  "dataInicio": "2026-01-20",
  "dataFim": "2026-04-20",
  "estado": "aberto"
}
```

Response `200`:

```json
{
  "data": {
    "id": "978a1015-5916-40dd-afc6-a8a50986f9c2",
    "nome": "1o Trimestre",
    "dataInicio": "2026-01-20",
    "dataFim": "2026-04-20",
    "estado": "aberto",
    "updatedAt": "2026-05-31T13:30:00Z"
  }
}
```

## Remover periodo lectivo

```http
DELETE /periodos-lectivos/:id
```

Response `204`: sem body.

Regra: periodo com cadeiras atribuidas, pautas, notas ou pagamentos deve ser encerrado/cancelado, nao removido fisicamente.
