# Candidaturas

Base path: `/api/v1`

Modulo responsavel pela inscricao publica, analise administrativa, aprovacao/rejeicao e conversao de candidato em estudante.

## Estados

```text
pendente | aprovada | rejeitada
```

Regras:

- Uma candidatura nasce como `pendente`.
- Uma candidatura `aprovada` nao pode ser rejeitada.
- Uma candidatura `rejeitada` nao pode ser aprovada sem reversao administrativa futura.
- Aprovacao nao recebe observacao.
- Rejeicao exige motivo.

## Objeto Candidatura

```json
{
  "id": "0bb63f4f-2ccb-4496-a859-483afed27532",
  "numeroPedido": "CAND-2026-0001",
  "estado": "pendente",
  "curso": {
    "id": "524c399e-f269-4810-b51b-6615b57138e6",
    "nome": "Teologia Basica"
  },
  "regime": {
    "id": "2707c90e-4374-4d36-b63d-62a37717dd9b",
    "nome": "Pos-Laboral"
  },
  "dadosPessoais": {
    "nomeCompleto": "Celeste Macamo",
    "dataNascimento": "1998-08-12",
    "sexo": "feminino",
    "estadoCivil": "solteiro",
    "nomeConjuge": null,
    "nacionalidade": "Mocambicana",
    "tipoDocumento": "BI",
    "numeroDocumento": "110100000000A"
  },
  "contactos": {
    "telefonePrincipal": "840000010",
    "telefoneAlternativo": "850000010",
    "email": "celeste@example.com",
    "morada": "Maputo"
  },
  "igreja": {
    "igrejaOrigem": "Igreja Assembleia de Deus",
    "pastorResponsavel": "Pr. Mateus Cossa",
    "telefonePastor": "820000010"
  },
  "formacao": {
    "nivelAcademico": "12a classe",
    "profissao": "Assistente administrativa",
    "experienciaMinisterial": "Departamento de jovens",
    "comoSoube": "Igreja local"
  },
  "estudanteId": null,
  "motivoRejeicao": null,
  "submetidaAt": "2026-05-31T10:00:00Z",
  "aprovadaAt": null,
  "rejeitadaAt": null
}
```

## Criar candidatura

```http
POST /candidaturas
```

Publico: sim.

Operacao atomica: sim, se tambem receber documentos no mesmo fluxo futuro.

### Validacao

| Campo | Regra |
| --- | --- |
| `cursoId` | Obrigatorio, UUID de curso activo. |
| `regimeId` | Obrigatorio, UUID de regime activo. |
| `nomeCompleto` | Obrigatorio, texto ate 180 caracteres. |
| `dataNascimento` | Opcional, data anterior ao dia actual. |
| `sexo` | Obrigatorio: `masculino`, `feminino`, `outro` ou `nao_informado`. |
| `estadoCivil` | Obrigatorio: `solteiro`, `casado`, `divorciado`, `viuvo` ou `nao_informado`. |
| `telefonePrincipal` | Obrigatorio, texto ate 30 caracteres. |
| `email` | Opcional, email valido. |
| Demais campos textuais | Opcionais, respeitando os tamanhos maximos definidos para a API. |

### Request

```json
{
  "cursoId": "524c399e-f269-4810-b51b-6615b57138e6",
  "regimeId": "2707c90e-4374-4d36-b63d-62a37717dd9b",
  "nomeCompleto": "Celeste Macamo",
  "dataNascimento": "1998-08-12",
  "sexo": "feminino",
  "estadoCivil": "solteiro",
  "nomeConjuge": null,
  "nacionalidade": "Mocambicana",
  "tipoDocumento": "BI",
  "numeroDocumento": "110100000000A",
  "telefonePrincipal": "840000010",
  "telefoneAlternativo": "850000010",
  "email": "celeste@example.com",
  "morada": "Maputo",
  "igrejaOrigem": "Igreja Assembleia de Deus",
  "pastorResponsavel": "Pr. Mateus Cossa",
  "telefonePastor": "820000010",
  "nivelAcademico": "12a classe",
  "profissao": "Assistente administrativa",
  "experienciaMinisterial": "Departamento de jovens",
  "comoSoube": "Igreja local"
}
```

### Response `201`

```json
{
  "data": {
    "id": "0bb63f4f-2ccb-4496-a859-483afed27532",
    "numeroPedido": "CAND-2026-0001",
    "estado": "pendente",
    "nomeCompleto": "Celeste Macamo",
    "curso": {
      "id": "524c399e-f269-4810-b51b-6615b57138e6",
      "nome": "Teologia Basica"
    },
    "regime": {
      "id": "2707c90e-4374-4d36-b63d-62a37717dd9b",
      "nome": "Pos-Laboral"
    },
    "submetidaAt": "2026-05-31T10:00:00Z"
  }
}
```

### Erros

`422 validation_error` quando faltarem dados obrigatorios.

`409 candidatura_duplicada` quando existir candidatura pendente/aprovada com mesmo documento ou telefone principal.

```json
{
  "error": {
    "code": "candidatura_duplicada",
    "message": "Ja existe uma candidatura activa com estes dados."
  }
}
```

## Enviar documento

```http
POST /candidaturas/:id/documentos
Content-Type: multipart/form-data
```

Publico: sim enquanto a candidatura estiver `pendente`.

### Validacao

| Campo | Regra |
| --- | --- |
| `tipo` | Obrigatorio, texto ate 80 caracteres. |
| `ficheiro` | Obrigatorio, ficheiro `pdf`, `jpg`, `jpeg` ou `png`, maximo 10 MB. |

### Request form-data

```text
tipo=documento_identificacao
ficheiro=@bi-celeste.pdf
```

### Response `201`

```json
{
  "data": {
    "id": "e6c80a41-81cb-4f49-9392-e33f3d755f66",
    "candidaturaId": "0bb63f4f-2ccb-4496-a859-483afed27532",
    "tipo": "documento_identificacao",
    "nome": "BI",
    "ficheiro": "bi-celeste.pdf",
    "mimeType": "application/pdf",
    "tamanho": 245120,
    "estado": "recebido",
    "createdAt": "2026-05-31T10:02:00Z"
  }
}
```

## Listar candidaturas

```http
GET /candidaturas?search=&estado=&cursoId=&regimeId=&page=1&pageSize=20&sort=submetidaAt&direction=desc
```

Autenticacao: obrigatoria.

Permissao necessaria: `applications.view`.

### Query params

| Param | Tipo | Obrigatorio | Regra |
|---|---|---|---|
| `search` | string | nao | procura por numero, nome, telefone, email |
| `estado` | string | nao | `pendente`, `aprovada`, `rejeitada` |
| `cursoId` | uuid | nao | curso existente |
| `regimeId` | uuid | nao | regime existente |
| `page` | int | nao | default `1` |
| `pageSize` | int | nao | default `20`, max `100` |

### Response `200`

```json
{
  "data": [
    {
      "id": "0bb63f4f-2ccb-4496-a859-483afed27532",
      "numeroPedido": "CAND-2026-0001",
      "nomeCompleto": "Celeste Macamo",
      "telefonePrincipal": "840000010",
      "email": "celeste@example.com",
      "curso": "Teologia Basica",
      "regime": "Pos-Laboral",
      "estado": "pendente",
      "submetidaAt": "2026-05-31T10:00:00Z"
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

## Obter candidatura

```http
GET /candidaturas/:id
```

Autenticacao: obrigatoria.

Permissao necessaria: `applications.view`.

### Response `200`

```json
{
  "data": {
    "id": "0bb63f4f-2ccb-4496-a859-483afed27532",
    "numeroPedido": "CAND-2026-0001",
    "estado": "pendente",
    "curso": {
      "id": "524c399e-f269-4810-b51b-6615b57138e6",
      "nome": "Teologia Basica"
    },
    "regime": {
      "id": "2707c90e-4374-4d36-b63d-62a37717dd9b",
      "nome": "Pos-Laboral"
    },
    "dadosPessoais": {
      "nomeCompleto": "Celeste Macamo",
      "dataNascimento": "1998-08-12",
      "sexo": "feminino",
      "estadoCivil": "solteiro",
      "nomeConjuge": null,
      "nacionalidade": "Mocambicana",
      "tipoDocumento": "BI",
      "numeroDocumento": "110100000000A"
    },
    "contactos": {
      "telefonePrincipal": "840000010",
      "telefoneAlternativo": "850000010",
      "email": "celeste@example.com",
      "morada": "Maputo"
    },
    "igreja": {
      "igrejaOrigem": "Igreja Assembleia de Deus",
      "pastorResponsavel": "Pr. Mateus Cossa",
      "telefonePastor": "820000010"
    },
    "formacao": {
      "nivelAcademico": "12a classe",
      "profissao": "Assistente administrativa",
      "experienciaMinisterial": "Departamento de jovens",
      "comoSoube": "Igreja local"
    },
    "documentos": [
      {
        "id": "e6c80a41-81cb-4f49-9392-e33f3d755f66",
        "tipo": "documento_identificacao",
        "nome": "BI",
        "ficheiro": "bi-celeste.pdf",
        "estado": "recebido",
        "downloadUrl": "/api/v1/candidaturas/0bb63f4f-2ccb-4496-a859-483afed27532/documentos/e6c80a41-81cb-4f49-9392-e33f3d755f66/download"
      }
    ],
    "estudanteId": null,
    "motivoRejeicao": null,
    "submetidaAt": "2026-05-31T10:00:00Z",
    "aprovadaAt": null,
    "rejeitadaAt": null
  }
}
```

## Baixar documento

```http
GET /candidaturas/:id/documentos/:documentoId/download
```

Autenticacao: obrigatoria.

Permissao necessaria: `applications.view`.

Response `200`: stream binario com `Content-Disposition: attachment`.

## Aprovar candidatura

```http
POST /candidaturas/:id/aprovar
```

Autenticacao: obrigatoria.

Permissao necessaria: `applications.manage`.

Request: sem body.

Operacao atomica: obrigatoria.

### Fluxo atomico

1. Garantir que a candidatura ainda esta disponivel para decisao.
2. Validar estado `pendente`.
3. Buscar ano lectivo actual aberto.
4. Inferir turma por `cursoId + regimeId + anoLectivoActual + ano=1`.
5. Validar vaga na turma.
6. Criar estudante em `pre_matricula`.
7. Actualizar `candidaturas.estudante_id`, `aprovada_por`, `aprovada_at`, `estado`.
8. Criar matricula `primeira_matricula` em `pendente_pagamento`.
9. Criar obrigacao financeira `taxa_inscricao`.
10. Registar a decisao administrativa da candidatura.

### Response `200`

```json
{
  "data": {
    "candidatura": {
      "id": "0bb63f4f-2ccb-4496-a859-483afed27532",
      "estado": "aprovada",
      "estudanteId": "4ef63c88-c3d7-42f3-9f0d-69319a46593b",
      "aprovadaPor": "6f843a0e-90b9-4568-9af8-b703f7dbb1f5",
      "aprovadaAt": "2026-05-31T11:00:00Z"
    },
    "estudante": {
      "id": "4ef63c88-c3d7-42f3-9f0d-69319a46593b",
      "codigo": "EBA-2026-001",
      "nomeCompleto": "Celeste Macamo",
      "estado": "pre_matricula",
      "turma": {
        "id": "2ab0c048-9c38-4481-b24c-6278742a940b",
        "nome": "1o Ano - Pos-Laboral",
        "ano": 1,
        "anoLectivo": 2026
      }
    },
    "pagamentoInicial": {
      "preset": "student-registration",
      "itens": [
        {
          "obrigacaoFinanceiraId": "d6bfbf09-6420-4be3-9c81-678190d35790",
          "codigo": "taxa_inscricao",
          "descricao": "Taxa de inscricao",
          "valor": 600
        }
      ]
    },
    "proximoPasso": {
      "tipo": "pagamento_inicial",
      "url": "/financas/pagamentos?estudanteId=4ef63c88-c3d7-42f3-9f0d-69319a46593b&origem=candidatura"
    }
  }
}
```

### Erros

`409 candidatura_ja_decidida`

```json
{
  "error": {
    "code": "candidatura_ja_decidida",
    "message": "Esta candidatura ja foi decidida."
  }
}
```

`422 ano_lectivo_indisponivel`

```json
{
  "error": {
    "code": "ano_lectivo_indisponivel",
    "message": "Nao existe ano lectivo aberto para aprovar candidaturas."
  }
}
```

`422 turma_indisponivel`

```json
{
  "error": {
    "code": "turma_indisponivel",
    "message": "Nao existe turma activa com vaga para o curso, regime e ano lectivo da candidatura."
  }
}
```

## Rejeitar candidatura

```http
POST /candidaturas/:id/rejeitar
```

Autenticacao: obrigatoria.

Permissao necessaria: `applications.manage`.

Operacao atomica: sim.

### Validacao

| Campo | Regra |
| --- | --- |
| `motivoRejeicao` | Obrigatorio, texto entre 5 e 1000 caracteres. |

### Request

```json
{
  "motivoRejeicao": "Documentos insuficientes para validacao."
}
```

### Response `200`

```json
{
  "data": {
    "id": "0bb63f4f-2ccb-4496-a859-483afed27532",
    "estado": "rejeitada",
    "motivoRejeicao": "Documentos insuficientes para validacao.",
    "rejeitadaPor": "6f843a0e-90b9-4568-9af8-b703f7dbb1f5",
    "rejeitadaAt": "2026-05-31T11:20:00Z"
  }
}
```

### Efeitos

- Actualiza estado para `rejeitada`.
- Grava `motivo_rejeicao`.
- Grava `rejeitada_por` e `rejeitada_at`.
- Regista a decisao administrativa da candidatura.
