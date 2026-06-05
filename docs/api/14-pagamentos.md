# Pagamentos

Base path: `/api/v1`

Modulo responsavel por consulta de obrigacoes financeiras, registo de pagamento, recibo e anulacao.

## Estados

### Obrigacao financeira

```text
pendente | parcial | paga | vencida | cancelada
```

### Pagamento

```text
confirmado | anulado
```

## Tipos de obrigacao

```text
taxa_inscricao | taxa_matricula | cartao_estudante | propina_cadeira | multa | documento | outro
```

## Obrigacoes financeiras do estudante

```http
GET /estudantes/:id/obrigacoes-financeiras?estado=pendente&origem=
```

Autenticacao: obrigatoria.

Permissao necessaria: `finance.payments.view`.

### Query params

| Param | Tipo | Obrigatorio | Regra |
|---|---|---|---|
| `estado` | string | nao | `pendente`, `parcial`, `vencida`, `paga` |
| `origem` | string | nao | `candidatura`, `renovacao`, `divida` |

### Response `200`

```json
{
  "data": [
    {
      "id": "c935dcca-814d-4c37-843b-4ff07f31c381",
      "tipo": "taxa_matricula",
      "descricao": "Taxa de matricula 2026",
      "valorOriginal": 600,
      "valorPago": 0,
      "valorPendente": 600,
      "estado": "pendente",
      "vencimento": "2026-02-10",
      "matriculaId": "f05e6fc3-ef09-4cdb-84ba-0ee6a64b3863"
    }
  ]
}
```

## Registar pagamento

```http
POST /pagamentos
```

Autenticacao: obrigatoria.

Permissao necessaria: `finance.payments.view`.

Operacao atomica: obrigatoria.

### Validacao

| Campo | Regra |
| --- | --- |
| `estudanteId` | Obrigatorio, UUID de estudante existente. |
| `metodo` | Obrigatorio: `numerario`, `pos`, `mpesa`, `emola`, `transferencia`, `deposito` ou `outro`. |
| `dataPagamento` | Obrigatorio, data valida. |
| `itens` | Obrigatorio, array com pelo menos 1 item. |
| `itens[].obrigacaoFinanceiraId` | Obrigatorio, UUID de obrigacao financeira existente. |
| `itens[].valorPago` | Obrigatorio, numero maior que zero. |

### Request

```json
{
  "estudanteId": "7f46663f-1994-48db-8c2d-f06a5b177b20",
  "metodo": "numerario",
  "dataPagamento": "2026-05-31",
  "itens": [
    {
      "obrigacaoFinanceiraId": "c935dcca-814d-4c37-843b-4ff07f31c381",
      "valorPago": 600
    }
  ]
}
```

### Fluxo atomico

1. Garantir que as obrigacoes seleccionadas ainda estao disponiveis para pagamento.
2. Validar que todas pertencem ao estudante.
3. Validar que nenhuma esta paga/cancelada.
4. Validar que `valorPago <= valorPendente`.
5. Criar pagamento confirmado.
6. Associar os itens pagos ao pagamento.
7. Actualizar valores pagos e estados das obrigacoes.
8. Aplicar efeitos automaticos.
9. Gerar numero de recibo.
10. Registar a operacao financeira.

### Efeitos automaticos

| Obrigacao paga | Efeito |
|---|---|
| `taxa_inscricao` | activa primeira matricula e pode activar estudante |
| `taxa_matricula` | activa matricula de renovacao |
| `propina_cadeira` | regulariza estudante_cadeira se aplicavel |
| `multa` | remove pendencia financeira relacionada |

### Response `201`

```json
{
  "data": {
    "id": "d68bd17d-0364-4ae8-b4e6-f8fe7bba98a6",
    "numeroRecibo": "REC-2026-0001",
    "estudanteId": "7f46663f-1994-48db-8c2d-f06a5b177b20",
    "valorTotal": 600,
    "metodo": "numerario",
    "estado": "confirmado",
    "pagoAt": "2026-05-31T12:30:00Z",
    "efeitos": {
      "obrigacoesPagas": [
        "c935dcca-814d-4c37-843b-4ff07f31c381"
      ],
      "matriculaActivadaId": "f05e6fc3-ef09-4cdb-84ba-0ee6a64b3863"
    }
  }
}
```

### Erros

`409 obrigacao_invalida`

```json
{
  "error": {
    "code": "obrigacao_invalida",
    "message": "Uma ou mais obrigacoes nao podem ser pagas."
  }
}
```

`422 valor_excede_pendente`

```json
{
  "error": {
    "code": "valor_excede_pendente",
    "message": "O valor pago excede o valor pendente da obrigacao."
  }
}
```

## Listar pagamentos

```http
GET /pagamentos?search=&estudanteId=&estado=&dataInicio=&dataFim=&page=1&pageSize=20
```

Autenticacao: obrigatoria.

Permissao necessaria: `finance.payments.view`.

### Query params

| Param | Tipo | Obrigatorio | Regra |
|---|---|---|---|
| `search` | string | nao | recibo, estudante, codigo |
| `estudanteId` | uuid | nao | estudante existente |
| `estado` | string | nao | `confirmado`, `anulado` |
| `dataInicio` | date | nao | inicio do intervalo |
| `dataFim` | date | nao | fim do intervalo |
| `page` | int | nao | default `1` |
| `pageSize` | int | nao | max `100` |

### Response `200`

```json
{
  "data": [
    {
      "id": "d68bd17d-0364-4ae8-b4e6-f8fe7bba98a6",
      "numeroRecibo": "REC-2026-0001",
      "estudante": {
        "id": "7f46663f-1994-48db-8c2d-f06a5b177b20",
        "codigo": "EBA-2025-018",
        "nomeCompleto": "Celeste Macamo"
      },
      "valorTotal": 600,
      "metodo": "numerario",
      "estado": "confirmado",
      "pagoAt": "2026-05-31T12:30:00Z"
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

## Obter pagamento

```http
GET /pagamentos/:id
```

Autenticacao: obrigatoria.

Permissao necessaria: `finance.payments.view`.

### Response `200`

```json
{
  "data": {
    "id": "d68bd17d-0364-4ae8-b4e6-f8fe7bba98a6",
    "numeroRecibo": "REC-2026-0001",
    "estudante": {
      "id": "7f46663f-1994-48db-8c2d-f06a5b177b20",
      "codigo": "EBA-2025-018",
      "nomeCompleto": "Celeste Macamo"
    },
    "valorTotal": 600,
    "metodo": "numerario",
    "estado": "confirmado",
    "itens": [
      {
        "obrigacaoFinanceiraId": "c935dcca-814d-4c37-843b-4ff07f31c381",
        "tipo": "taxa_matricula",
        "descricao": "Taxa de matricula 2026",
        "valorPago": 600
      }
    ],
    "pagoAt": "2026-05-31T12:30:00Z"
  }
}
```

## Baixar recibo

```http
GET /pagamentos/:id/recibo
```

Autenticacao: obrigatoria.

Permissao necessaria: `finance.payments.view`.

Response `200`: PDF.

Headers:

```http
Content-Type: application/pdf
Content-Disposition: attachment; filename="REC-2026-0001.pdf"
```

## Anular pagamento

```http
POST /pagamentos/:id/anular
```

Autenticacao: obrigatoria.

Permissao necessaria: `finance.payments.view`.

Operacao atomica: obrigatoria.

### Validacao

| Campo | Regra |
| --- | --- |
| `motivo` | Obrigatorio, texto entre 5 e 1000 caracteres. |

### Request

```json
{
  "motivo": "Lancamento duplicado."
}
```

### Fluxo atomico

1. Validar estado `confirmado`.
2. Marcar pagamento como `anulado`.
3. Reabrir obrigacoes financeiras afectadas.
4. Reverter efeitos automaticos quando seguro.
5. Registar a anulacao financeira.

### Response `200`

```json
{
  "data": {
    "id": "d68bd17d-0364-4ae8-b4e6-f8fe7bba98a6",
    "estado": "anulado",
    "anuladoAt": "2026-05-31T13:00:00Z"
  }
}
```

### Erros

`409 pagamento_ja_anulado`

```json
{
  "error": {
    "code": "pagamento_ja_anulado",
    "message": "Este pagamento ja foi anulado."
  }
}
```

`409 reversao_bloqueada`

```json
{
  "error": {
    "code": "reversao_bloqueada",
    "message": "O pagamento nao pode ser anulado porque existem movimentos posteriores dependentes."
  }
}
```
