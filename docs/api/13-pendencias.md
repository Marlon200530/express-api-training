# Pendencias

Base path: `/api/v1`

Pendencias sao uma visao consolidada de problemas financeiros, documentais ou academicos. No MVP, elas devem ser derivadas das fontes reais, nao mantidas manualmente em uma tabela principal.

## Tipos

```text
financeira | documental | academica
```

## Estados

```text
aberta | resolvida
```

`resolvida` deve ser calculado quando a origem deixa de estar pendente. Exemplo: uma propina deixa de aparecer quando a obrigacao financeira fica `paga`.

## Formato da pendencia

```json
{
  "id": "financeira:obrigacao:c935dcca-814d-4c37-843b-4ff07f31c381",
  "tipo": "financeira",
  "origem": "obrigacao_financeira",
  "origemId": "c935dcca-814d-4c37-843b-4ff07f31c381",
  "estudante": {
    "id": "7f46663f-1994-48db-8c2d-f06a5b177b20",
    "codigo": "EBA-2025-018",
    "nomeCompleto": "Celeste Macamo"
  },
  "descricao": "Propina de Novembro",
  "valor": 750,
  "estado": "aberta",
  "createdAt": "2026-05-31T11:00:00Z"
}
```

## Listar pendencias

```http
GET /pendencias?tipo=&estado=aberta&search=&page=1&pageSize=20
```

Response `200`:

```json
{
  "data": [
    {
      "id": "financeira:obrigacao:c935dcca-814d-4c37-843b-4ff07f31c381",
      "tipo": "financeira",
      "origem": "obrigacao_financeira",
      "origemId": "c935dcca-814d-4c37-843b-4ff07f31c381",
      "estudante": {
        "id": "7f46663f-1994-48db-8c2d-f06a5b177b20",
        "codigo": "EBA-2025-018",
        "nomeCompleto": "Celeste Macamo"
      },
      "descricao": "Taxa de matricula pendente",
      "valor": 600,
      "estado": "aberta",
      "createdAt": "2026-05-31T11:00:00Z"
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

## Pendencias de um estudante

```http
GET /estudantes/:id/pendencias?estado=aberta
```

Response `200`:

```json
{
  "data": [
    {
      "id": "financeira:obrigacao:b7516dbe-0336-45fc-b56a-e84e0109f814",
      "tipo": "financeira",
      "origem": "obrigacao_financeira",
      "origemId": "b7516dbe-0336-45fc-b56a-e84e0109f814",
      "descricao": "Propina de Novembro",
      "valor": 750,
      "estado": "aberta"
    }
  ]
}
```

## Pagamento inicial pendente

```http
GET /pendencias/pagamento-inicial?search=&page=1&pageSize=20
```

Uso: listar estudantes vindos de candidatura aprovada que ainda nao pagaram `taxa_inscricao`.

Response `200`:

```json
{
  "data": [
    {
      "estudanteId": "4ef63c88-c3d7-42f3-9f0d-69319a46593b",
      "codigo": "EBA-2026-001",
      "nomeCompleto": "Celeste Macamo",
      "curso": "Teologia Basica",
      "regime": "Pos-Laboral",
      "obrigacaoId": "b7516dbe-0336-45fc-b56a-e84e0109f814",
      "descricao": "Taxa de inscricao",
      "valorPendente": 1500,
      "estado": "pendente"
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

## Matriculas bloqueadas

```http
GET /pendencias/matriculas-bloqueadas?anoLectivoId=&search=&page=1&pageSize=20
```

Regra: estudante com divida financeira ou situacao academica reprovada nao pode renovar matricula.

Response `200`:

```json
{
  "data": [
    {
      "estudanteId": "7f46663f-1994-48db-8c2d-f06a5b177b20",
      "codigo": "EBA-2025-018",
      "nomeCompleto": "Celeste Macamo",
      "curso": "Teologia Basica",
      "turmaActual": "1o Ano - Pos-Laboral",
      "bloqueios": [
        {
          "tipo": "financeira",
          "descricao": "Propinas pendentes",
          "valor": 1500
        }
      ],
      "podeRenovar": false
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

## Propinas pendentes

```http
GET /pendencias/propinas?anoLectivoId=&mes=&search=&page=1&pageSize=20
```

Response `200`:

```json
{
  "data": [
    {
      "obrigacaoId": "b7516dbe-0336-45fc-b56a-e84e0109f814",
      "estudanteId": "9e069ebf-ff0f-4b6f-af93-8de8b7274540",
      "codigo": "EBA-2025-021",
      "nomeCompleto": "Mateus Cossa",
      "descricao": "Propina de Novembro",
      "valorOriginal": 750,
      "valorPago": 0,
      "valorPendente": 750,
      "vencimento": "2026-11-10",
      "estado": "vencida"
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

## Regularizar pendencia

Pendencias derivadas nao sao actualizadas directamente. A UI deve abrir a pagina de pagamentos com os itens financeiros correspondentes.

Exemplo:

```http
GET /estudantes/:id/obrigacoes-financeiras?estado=pendente
POST /pagamentos
```
