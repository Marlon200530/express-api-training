# Matriculas

Base path: `/api/v1`

Modulo responsavel por renovacao de estudantes antigos e consulta do historico de matriculas.

Importante: esta tela nao e dedicada a estudantes novos. Estudante novo entra pelo fluxo de candidatura aprovada e pagamento inicial.

## Estados

```text
pendente_pagamento | activa | bloqueada | cancelada
```

## Regras do modulo

- Renovacao e apenas para estudante antigo.
- Estudante novo nao usa esta tela.
- Estudante com divida nao pode renovar.
- Estudante reprovado nao pode renovar.
- Frontend nao envia `turmaId`.
- Backend infere a proxima turma por `curso + regime + anoLectivo + proximoAno`.
- Renovacao cria obrigacao financeira `taxa_matricula`.
- Matricula fica `pendente_pagamento` ate o pagamento da taxa.

## Listar candidatos a renovacao

```http
GET /matriculas/renovacoes?anoLectivoId=&search=&cursoId=&estado=&page=1&pageSize=20
```

Autenticacao: obrigatoria.

Permissao necessaria: `enrollments.create`.

### Query params

| Param | Tipo | Obrigatorio | Regra |
|---|---|---|---|
| `anoLectivoId` | uuid | sim | ano lectivo alvo |
| `search` | string | nao | nome, codigo, contacto, turma anterior |
| `cursoId` | uuid | nao | curso existente |
| `estado` | string | nao | `apto`, `com_pendencia`, `renovado` |
| `page` | int | nao | default `1` |
| `pageSize` | int | nao | default `20`, max `100` |

### Como calcular a lista

O backend deve buscar estudantes com matricula anterior no ano lectivo anterior ao alvo.

Para cada estudante:

1. Verificar ultima matricula activa.
2. Verificar resultado academico do ano anterior.
3. Verificar se existem obrigacoes financeiras pendentes/vencidas.
4. Calcular `proximoAno`.
5. Verificar se ja existe matricula para o ano lectivo alvo.

### Response `200`

```json
{
  "data": [
    {
      "estudanteId": "7f46663f-1994-48db-8c2d-f06a5b177b20",
      "codigo": "EBA-2025-018",
      "nomeCompleto": "Celeste Macamo",
      "contacto": "849001122",
      "curso": {
        "id": "524c399e-f269-4810-b51b-6615b57138e6",
        "nome": "Teologia Basica"
      },
      "turmaAnterior": {
        "id": "9b960966-8b15-4300-b6cc-67296c40124a",
        "nome": "1o Ano - Pos-Laboral",
        "ano": 1,
        "anoLectivo": 2025
      },
      "proximoAno": 2,
      "regime": {
        "id": "2707c90e-4374-4d36-b63d-62a37717dd9b",
        "nome": "Pos-Laboral"
      },
      "academico": {
        "estado": "aprovado",
        "mediaFinal": 14.5
      },
      "financeiro": {
        "estado": "regular",
        "dividaTotal": 0,
        "itens": []
      },
      "estadoRenovacao": "apto"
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

### Exemplo com pendencia

```json
{
  "estudanteId": "9e069ebf-ff0f-4b6f-af93-8de8b7274540",
  "codigo": "EBA-2025-021",
  "nomeCompleto": "Mateus Cossa",
  "estadoRenovacao": "com_pendencia",
  "academico": {
    "estado": "aprovado"
  },
  "financeiro": {
    "estado": "em_divida",
    "dividaTotal": 1550,
    "itens": [
      {
        "obrigacaoFinanceiraId": "b7516dbe-0336-45fc-b56a-e84e0109f814",
        "tipo": "propina_cadeira",
        "descricao": "Propina de Novembro",
        "valorPendente": 750
      },
      {
        "obrigacaoFinanceiraId": "f3b34e4c-3a0d-4823-b1fc-8c44d0398a58",
        "tipo": "multa",
        "descricao": "Multa por atraso",
        "valorPendente": 50
      }
    ]
  }
}
```

## Renovar matricula

```http
POST /matriculas
```

Autenticacao: obrigatoria.

Permissao necessaria: `enrollments.create`.

Operacao atomica: obrigatoria.

### Validacao

| Campo | Regra |
| --- | --- |
| `estudanteId` | Obrigatorio, UUID de estudante existente. |
| `tipo` | Obrigatorio, deve ser `renovacao`. |
| `anoLectivoId` | Obrigatorio, UUID de ano lectivo existente. |

### Request

```json
{
  "estudanteId": "7f46663f-1994-48db-8c2d-f06a5b177b20",
  "tipo": "renovacao",
  "anoLectivoId": "0cd0ec2d-6dd8-445f-8c8c-1a803e077b76"
}
```

### Fluxo atomico

1. Garantir que o estudante ainda esta disponivel para renovacao.
2. Validar que estudante existe e nao esta suspenso/inactivo.
3. Validar que nao existe matricula no ano lectivo alvo.
4. Validar ausencia de obrigacoes financeiras pendentes/vencidas.
5. Validar aprovacao academica.
6. Identificar curso e regime da ultima matricula.
7. Calcular `proximoAno`.
8. Inferir turma alvo com vaga.
9. Criar matricula `renovacao` com estado `pendente_pagamento`.
10. Criar obrigacao financeira `taxa_matricula`.
11. Registar a criacao da matricula.
12. Retornar proximo passo para pagamentos.

### Response `201`

```json
{
  "data": {
    "matricula": {
      "id": "f05e6fc3-ef09-4cdb-84ba-0ee6a64b3863",
      "estudanteId": "7f46663f-1994-48db-8c2d-f06a5b177b20",
      "tipo": "renovacao",
      "estado": "pendente_pagamento",
      "anoLectivo": 2026,
      "turma": {
        "id": "a5efee08-7c0c-4426-b04d-d19ac761d92a",
        "nome": "2o Ano - Pos-Laboral",
        "ano": 2
      }
    },
    "obrigacoes": [
      {
        "id": "c935dcca-814d-4c37-843b-4ff07f31c381",
        "tipo": "taxa_matricula",
        "descricao": "Taxa de matricula 2026",
        "valorPendente": 600,
        "estado": "pendente"
      }
    ],
    "proximoPasso": {
      "tipo": "pagamento",
      "url": "/financas/pagamentos?estudanteId=7f46663f-1994-48db-8c2d-f06a5b177b20&origem=renovacao"
    }
  }
}
```

### Erros

`409 matricula_bloqueada`

```json
{
  "error": {
    "code": "matricula_bloqueada",
    "message": "O estudante possui pendencias que impedem a renovacao.",
    "details": {
      "pendencias": [
        {
          "tipo": "financeira",
          "descricao": "Propina de Novembro",
          "valor": 750,
          "obrigacaoFinanceiraId": "b7516dbe-0336-45fc-b56a-e84e0109f814"
        }
      ]
    }
  }
}
```

`409 matricula_ja_existente`

```json
{
  "error": {
    "code": "matricula_ja_existente",
    "message": "Este estudante ja possui matricula neste ano lectivo."
  }
}
```

`422 turma_indisponivel`

```json
{
  "error": {
    "code": "turma_indisponivel",
    "message": "Nao existe turma com vaga para o curso, regime e proximo ano do estudante."
  }
}
```

## Historico de matriculas do estudante

```http
GET /estudantes/:id/matriculas?page=1&pageSize=20
```

Autenticacao: obrigatoria.

Permissao necessaria: `students.list`.

### Response `200`

```json
{
  "data": [
    {
      "id": "f05e6fc3-ef09-4cdb-84ba-0ee6a64b3863",
      "tipo": "renovacao",
      "estado": "activa",
      "anoLectivo": 2026,
      "turma": {
        "id": "a5efee08-7c0c-4426-b04d-d19ac761d92a",
        "nome": "2o Ano - Pos-Laboral",
        "ano": 2
      },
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

## Cancelar matricula

```http
POST /matriculas/:id/cancelar
```

Autenticacao: obrigatoria.

Permissao necessaria: `enrollments.create`.

Operacao atomica: sim.

### Validacao

| Campo | Regra |
| --- | --- |
| `motivo` | Obrigatorio, texto entre 5 e 1000 caracteres. |

### Request

```json
{
  "motivo": "Pedido administrativo confirmado."
}
```

### Response `200`

```json
{
  "data": {
    "id": "f05e6fc3-ef09-4cdb-84ba-0ee6a64b3863",
    "estado": "cancelada",
    "canceladaAt": "2026-05-31T14:00:00Z"
  }
}
```

### Efeitos

- Cancela matricula.
- Cancela obrigacoes financeiras pendentes ligadas a matricula.
- Nao cancela pagamentos confirmados automaticamente.
- Regista a decisao administrativa de cancelamento.
