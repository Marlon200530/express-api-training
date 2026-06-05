# Estudantes

Base path: `/api/v1`

Este modulo representa estudantes ja existentes no sistema. Estudantes novos entram pelo fluxo de candidaturas aprovadas; a tela de matriculas serve para renovacao de estudantes antigos.

## Estados

```text
pre_matricula | activo | inactivo | suspenso
```

## Formato resumido do estudante

```json
{
  "id": "4ef63c88-c3d7-42f3-9f0d-69319a46593b",
  "codigo": "EBA-2026-001",
  "nomeCompleto": "Celeste Macamo",
  "telefonePrincipal": "840000010",
  "email": "celeste@example.com",
  "curso": {
    "id": "524c399e-f269-4810-b51b-6615b57138e6",
    "nome": "Teologia Basica"
  },
  "regime": {
    "id": "2707c90e-4374-4d36-b63d-62a37717dd9b",
    "nome": "Pos-Laboral"
  },
  "turmaActual": {
    "id": "2ab0c048-9c38-4481-b24c-6278742a940b",
    "nome": "1o Ano - Pos-Laboral"
  },
  "matriculaActual": {
    "id": "73499593-66f3-4e2d-8e71-5e95102cf64f",
    "anoLectivo": 2026,
    "anoCurricular": 1,
    "estado": "activa"
  },
  "financeiro": {
    "temDivida": false,
    "dividaTotal": 0
  },
  "estado": "activo",
  "createdAt": "2026-05-31T10:00:00Z"
}
```

## Listar estudantes

```http
GET /estudantes?search=&cursoId=&regimeId=&turmaId=&anoLectivoId=&estado=&comDivida=&page=1&pageSize=20&sort=nomeCompleto
```

Query params:

| Campo | Tipo | Regra |
| --- | --- | --- |
| `search` | string | Pesquisa por nome, codigo, telefone, email ou numero de documento. |
| `cursoId` | uuid | Filtra pelo curso actual. |
| `regimeId` | uuid | Filtra pelo regime actual. |
| `turmaId` | uuid | Filtra pela turma actual. |
| `anoLectivoId` | uuid | Considera a matricula do ano lectivo informado. |
| `estado` | enum | `pre_matricula`, `activo`, `inactivo`, `suspenso`. |
| `comDivida` | boolean | Quando `true`, retorna apenas estudantes com saldo pendente. |

Response `200`:

```json
{
  "data": [
    {
      "id": "4ef63c88-c3d7-42f3-9f0d-69319a46593b",
      "codigo": "EBA-2026-001",
      "nomeCompleto": "Celeste Macamo",
      "telefonePrincipal": "840000010",
      "email": "celeste@example.com",
      "curso": {
        "id": "524c399e-f269-4810-b51b-6615b57138e6",
        "nome": "Teologia Basica"
      },
      "regime": {
        "id": "2707c90e-4374-4d36-b63d-62a37717dd9b",
        "nome": "Pos-Laboral"
      },
      "turmaActual": {
        "id": "2ab0c048-9c38-4481-b24c-6278742a940b",
        "nome": "1o Ano - Pos-Laboral"
      },
      "matriculaActual": {
        "id": "73499593-66f3-4e2d-8e71-5e95102cf64f",
        "anoLectivo": 2026,
        "anoCurricular": 1,
        "estado": "activa"
      },
      "financeiro": {
        "temDivida": false,
        "dividaTotal": 0
      },
      "estado": "activo",
      "createdAt": "2026-05-31T10:00:00Z"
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

## Obter estudante

```http
GET /estudantes/:id
```

Response `200`:

```json
{
  "data": {
    "id": "4ef63c88-c3d7-42f3-9f0d-69319a46593b",
    "codigo": "EBA-2026-001",
    "nomeCompleto": "Celeste Macamo",
    "estado": "activo",
    "dadosPessoais": {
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
    "origem": {
      "candidaturaId": "c7d5e5b4-7aa7-4e8d-9891-457c57dcda62",
      "numeroPedido": "CAND-2026-0001"
    },
    "academico": {
      "curso": {
        "id": "524c399e-f269-4810-b51b-6615b57138e6",
        "nome": "Teologia Basica"
      },
      "regime": {
        "id": "2707c90e-4374-4d36-b63d-62a37717dd9b",
        "nome": "Pos-Laboral"
      },
      "turmaActual": {
        "id": "2ab0c048-9c38-4481-b24c-6278742a940b",
        "nome": "1o Ano - Pos-Laboral",
        "anoCurricular": 1
      },
      "matriculaActual": {
        "id": "73499593-66f3-4e2d-8e71-5e95102cf64f",
        "anoLectivo": 2026,
        "estado": "activa"
      }
    },
    "financeiro": {
      "temDivida": false,
      "dividaTotal": 0,
      "ultimaObrigacaoPendente": null
    },
    "documentos": [
      {
        "id": "97f05f5e-9835-4b85-81e1-bd5964a9b516",
        "tipo": "documento_identificacao",
        "nomeOriginal": "bi-celeste.pdf",
        "mimeType": "application/pdf",
        "tamanhoBytes": 245120,
        "downloadUrl": "/api/v1/estudantes/4ef63c88-c3d7-42f3-9f0d-69319a46593b/documentos/97f05f5e-9835-4b85-81e1-bd5964a9b516/download",
        "createdAt": "2026-05-31T10:20:00Z"
      }
    ],
    "createdAt": "2026-05-31T10:00:00Z",
    "updatedAt": "2026-05-31T13:00:00Z"
  }
}
```

## Criar estudante manualmente

```http
POST /estudantes
```

Uso: cadastro excepcional de estudante antigo que ja existia antes do sistema. Para estudantes novos, usar `POST /candidaturas/:id/aprovar`.

Request:

```json
{
  "cursoId": "524c399e-f269-4810-b51b-6615b57138e6",
  "regimeId": "2707c90e-4374-4d36-b63d-62a37717dd9b",
  "nomeCompleto": "Mateus Cossa",
  "dataNascimento": "1997-03-05",
  "sexo": "masculino",
  "estadoCivil": "casado",
  "nomeConjuge": "Ana Cossa",
  "nacionalidade": "Mocambicana",
  "tipoDocumento": "BI",
  "numeroDocumento": "110100000001B",
  "telefonePrincipal": "840000011",
  "telefoneAlternativo": null,
  "email": "mateus@example.com",
  "morada": "Matola",
  "estado": "activo"
}
```

Validacoes:

| Campo | Regra |
| --- | --- |
| `cursoId` | Obrigatorio, existe em `courses.id`, curso activo. |
| `regimeId` | Obrigatorio, existe em `regimes.id`, regime activo. |
| `nomeCompleto` | Obrigatorio, string, max 180. |
| `sexo` | `masculino`, `feminino`, `nao_informado`. |
| `estadoCivil` | `solteiro`, `casado`, `viuvo`, `divorciado`, `nao_informado`. |
| `numeroDocumento` | Opcional, unico quando preenchido. |
| `telefonePrincipal` | Obrigatorio, unico quando normalizado. |
| `email` | Opcional, email valido, unico quando preenchido. |

Response `201`:

```json
{
  "data": {
    "id": "2ad38a1e-2a50-48ec-a735-843595ff9696",
    "codigo": "EBA-2026-002",
    "nomeCompleto": "Mateus Cossa",
    "estado": "activo",
    "createdAt": "2026-05-31T13:10:00Z"
  }
}
```

## Actualizar estudante

```http
PATCH /estudantes/:id
```

Request:

```json
{
  "nomeCompleto": "Celeste Macamo",
  "telefonePrincipal": "840000099",
  "email": "celeste.macamo@example.com",
  "morada": "Maputo, Bairro Central",
  "estado": "activo"
}
```

Response `200`:

```json
{
  "data": {
    "id": "4ef63c88-c3d7-42f3-9f0d-69319a46593b",
    "codigo": "EBA-2026-001",
    "nomeCompleto": "Celeste Macamo",
    "telefonePrincipal": "840000099",
    "email": "celeste.macamo@example.com",
    "morada": "Maputo, Bairro Central",
    "estado": "activo",
    "updatedAt": "2026-05-31T13:00:00Z"
  }
}
```

## Remover estudante

```http
DELETE /estudantes/:id
```

Response `204`: sem body.

Regra: se existir matricula, pagamento, nota, candidatura aprovada ou obrigacao financeira, nao remover fisicamente. Inactivar o estudante.

Response `409`:

```json
{
  "error": {
    "code": "estudante_com_historico",
    "message": "Este estudante possui historico academico ou financeiro. Inactive o registo em vez de remover."
  }
}
```

## Documentos do estudante

### Listar documentos

```http
GET /estudantes/:id/documentos
```

Response `200`:

```json
{
  "data": [
    {
      "id": "97f05f5e-9835-4b85-81e1-bd5964a9b516",
      "tipo": "documento_identificacao",
      "nomeOriginal": "bi-celeste.pdf",
      "mimeType": "application/pdf",
      "tamanhoBytes": 245120,
      "downloadUrl": "/api/v1/estudantes/4ef63c88-c3d7-42f3-9f0d-69319a46593b/documentos/97f05f5e-9835-4b85-81e1-bd5964a9b516/download",
      "createdAt": "2026-05-31T10:20:00Z"
    }
  ]
}
```

### Enviar documento

```http
POST /estudantes/:id/documentos
```

Content-Type: `multipart/form-data`

```text
tipo=documento_identificacao
ficheiro=@bi-celeste.pdf
```

Validacoes:

- `tipo`: obrigatorio, enum configurado pelo sistema.
- `ficheiro`: obrigatorio, `pdf`, `jpg` ou `png`, maximo 10 MB.
- Guardar ficheiro, nunca em `public`.

Response `201`:

```json
{
  "data": {
    "id": "97f05f5e-9835-4b85-81e1-bd5964a9b516",
    "tipo": "documento_identificacao",
    "nomeOriginal": "bi-celeste.pdf",
    "downloadUrl": "/api/v1/estudantes/4ef63c88-c3d7-42f3-9f0d-69319a46593b/documentos/97f05f5e-9835-4b85-81e1-bd5964a9b516/download"
  }
}
```

### Baixar documento

```http
GET /estudantes/:id/documentos/:documentoId/download
```

Response `200`: ficheiro binario.

Headers:

```http
Content-Type: application/pdf
Content-Disposition: attachment; filename="bi-celeste.pdf"
```

## Dados relacionados usados pelo frontend

```http
GET /estudantes/:id/cadeiras
GET /estudantes/:id/pagamentos
GET /estudantes/:id/notas
GET /estudantes/:id/matriculas
GET /estudantes/:id/pendencias
GET /estudantes/devedores
```

Estes endpoints devem devolver dados derivados e prontos para tabela, evitando que o frontend faca calculos financeiros ou academicos sensiveis.
