# Cadeiras do Estudante

Base path: `/api/v1`

Este modulo controla as cadeiras efectivamente atribuidas/inscritas a um estudante. Nao substitui a oferta de cadeira por turma e periodo; depende dela.

## Estados

```text
inscrita | concluida | removida | cancelada
```

## Listar cadeiras do estudante

```http
GET /estudantes/:id/cadeiras?anoLectivoId=&periodoLectivoId=&estado=
```

Response `200`:

```json
{
  "data": [
    {
      "id": "24ec63e2-c4f0-47f0-b4b3-686230523bd3",
      "ofertaId": "c6dfda90-0194-4a1a-a492-aa0db5794998",
      "cadeira": {
        "id": "79de847c-1162-49d8-a650-a1f996f5cc35",
        "codigo": "CAD-TEO-101",
        "nome": "Introducao a Teologia"
      },
      "turma": {
        "id": "2ab0c048-9c38-4481-b24c-6278742a940b",
        "nome": "1o Ano - Pos-Laboral"
      },
      "periodo": {
        "id": "978a1015-5916-40dd-afc6-a8a50986f9c2",
        "nome": "1o Trimestre"
      },
      "preco": 750,
      "obrigacaoFinanceiraId": "a79ba81f-d5c4-4eec-9526-9a6e95af2332",
      "estadoPagamento": "pendente",
      "estado": "inscrita",
      "createdAt": "2026-05-31T13:00:00Z"
    }
  ]
}
```

## Atribuir cadeiras ao estudante

```http
POST /estudantes/:id/cadeiras
```

Request:

```json
{
  "ofertaIds": [
    "c6dfda90-0194-4a1a-a492-aa0db5794998"
  ]
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `ofertaIds` | Obrigatorio, array, minimo 1. |
| `ofertaIds.*` | UUID de oferta de cadeira activa. |

Regras:

- O estudante deve ter matricula activa na turma da oferta.
- A oferta deve estar activa.
- Nao duplicar cadeira ja inscrita no mesmo periodo.
- Criar obrigacao financeira `propina_cadeira` quando a cadeira tiver preco maior que zero.

Response `201`:

```json
{
  "data": [
    {
      "id": "24ec63e2-c4f0-47f0-b4b3-686230523bd3",
      "estudanteId": "4ef63c88-c3d7-42f3-9f0d-69319a46593b",
      "ofertaId": "c6dfda90-0194-4a1a-a492-aa0db5794998",
      "estado": "inscrita",
      "obrigacaoFinanceira": {
        "id": "a79ba81f-d5c4-4eec-9526-9a6e95af2332",
        "tipo": "propina_cadeira",
        "valorPendente": 750,
        "estado": "pendente"
      }
    }
  ]
}
```

## Remover cadeira atribuida ao estudante

```http
DELETE /estudantes/:id/cadeiras/:studentSubjectId
```

Request opcional:

```json
{
  "motivo": "Inscricao feita por engano."
}
```

Fluxo:

1. Validar que a inscricao pertence ao estudante.
2. Validar que nao existe nota lancada.
3. Validar que nao existe pagamento confirmado ligado a obrigacao da cadeira.
4. Marcar inscricao como `removida`.
5. Cancelar obrigacao financeira pendente ligada a cadeira.
6. Registar o motivo da remocao.

Response `204`: sem body.

Erros:

```json
{
  "error": {
    "code": "cadeira_com_nota",
    "message": "Esta cadeira ja possui nota lancada e nao pode ser removida do estudante."
  }
}
```

```json
{
  "error": {
    "code": "cadeira_com_pagamento",
    "message": "Esta cadeira possui pagamento confirmado. Regularize financeiramente antes de remover."
  }
}
```
