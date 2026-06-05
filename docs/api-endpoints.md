# Endpoints da API — SGA-EBA

> **Versão:** 1.0
> **Base path:** `/api/v1`
> **Formato:** JSON, excepto uploads com `multipart/form-data`
> **Autenticação:** `Authorization: Bearer <access_token>` nas rotas privadas
> **Moeda:** valores monetários em `MT`, sempre como número decimal

---

## 1. Convenções de Resposta

### Lista paginada

```json
{
  "data": [],
  "meta": {
    "page": 1,
    "pageSize": 10,
    "total": 0,
    "totalPages": 0
  }
}
```

### Entidade única

```json
{
  "data": {}
}
```

### Mutação

```json
{
  "message": "Operação concluída com sucesso.",
  "data": {}
}
```

### Erro

```json
{
  "message": "Não foi possível concluir a operação.",
  "errors": {
    "campo": ["Mensagem de validação"]
  }
}
```

---

## 2. Autenticação

### `POST /auth/login`

**Entrada**

```json
{
  "email": "admin@eba.ac.mz",
  "password": "senha"
}
```

**Saída**

```json
{
  "message": "Sessão iniciada.",
  "data": {
    "accessToken": "jwt",
    "refreshToken": "token",
    "user": {
      "id": "uuid",
      "nome": "Administrador EBA",
      "email": "admin@eba.ac.mz",
      "roles": ["admin"],
      "permissions": ["students.list", "finance.payments.view"]
    }
  }
}
```

### `POST /auth/refresh`

**Entrada**

```json
{
  "refreshToken": "token"
}
```

**Saída**

```json
{
  "data": {
    "accessToken": "jwt",
    "refreshToken": "token"
  }
}
```

### `POST /auth/logout`

**Entrada**

```json
{
  "refreshToken": "token"
}
```

**Saída**

```json
{
  "message": "Sessão terminada."
}
```

### `GET /auth/me`

**Saída**

```json
{
  "data": {
    "id": "uuid",
    "nome": "Secretaria Académica",
    "email": "secretaria@eba.ac.mz",
    "roles": ["secretaria"],
    "permissions": ["students.list", "students.create"]
  }
}
```

---

## 3. Utilizadores, Perfis e Permissões

### `GET /users`

**Query**

| Campo | Tipo | Obrigatório |
|---|---|---|
| `search` | string | não |
| `estado` | `activo | inactivo | bloqueado` | não |
| `role` | string | não |
| `page` | number | não |
| `pageSize` | number | não |

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "nome": "Marlon Nhantumbo",
      "email": "marlon@eba.ac.mz",
      "telefone": "856801089",
      "estado": "activo",
      "roles": ["admin"],
      "ultimoLoginAt": "2026-05-29T18:20:00Z"
    }
  ],
  "meta": { "page": 1, "pageSize": 10, "total": 1, "totalPages": 1 }
}
```

### `POST /users`

**Entrada**

```json
{
  "nome": "Novo Utilizador",
  "email": "user@eba.ac.mz",
  "telefone": "840000000",
  "password": "senha-inicial",
  "roleIds": ["uuid"]
}
```

**Saída**

```json
{
  "message": "Utilizador criado.",
  "data": {
    "id": "uuid",
    "nome": "Novo Utilizador",
    "email": "user@eba.ac.mz",
    "estado": "activo"
  }
}
```

### `PATCH /users/:id`

**Entrada**

```json
{
  "nome": "Nome Actualizado",
  "telefone": "850000000",
  "estado": "activo"
}
```

**Saída**

```json
{
  "message": "Utilizador actualizado.",
  "data": { "id": "uuid" }
}
```

### `PATCH /users/:id/roles`

**Entrada**

```json
{
  "roleIds": ["uuid-role-admin", "uuid-role-secretaria"]
}
```

**Saída**

```json
{
  "message": "Perfis actualizados.",
  "data": { "id": "uuid", "roles": ["admin", "secretaria"] }
}
```

### `GET /roles`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "codigo": "secretaria",
      "nome": "Secretaria",
      "estado": "activa",
      "permissionsCount": 12
    }
  ]
}
```

### `POST /roles`

**Entrada**

```json
{
  "codigo": "direccao_pedagogica",
  "nome": "Direcção Pedagógica",
  "descricao": "Gere estrutura académica e acompanhamento pedagógico."
}
```

### `GET /permissions`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "codigo": "students.list",
      "nome": "Listar estudantes",
      "grupo": "Estudantes",
      "estado": "activa"
    }
  ]
}
```

### `PATCH /roles/:id/permissions`

**Entrada**

```json
{
  "permissionIds": ["uuid"]
}
```

**Saída**

```json
{
  "message": "Permissões do perfil actualizadas."
}
```

---

## 4. Configurações Académicas

### `GET /settings/academic`

**Saída**

```json
{
  "data": {
    "anoLectivoActivoId": "uuid",
    "taxaInscricao": 600,
    "taxaMatricula": 600,
    "taxaCartaoEstudante": 400,
    "propinaBase": 750,
    "notaMinimaPadrao": 10,
    "presencaMinimaPadrao": 75
  }
}
```

### `PATCH /settings/academic`

**Entrada**

```json
{
  "anoLectivoActivoId": "uuid",
  "taxaInscricao": 600,
  "taxaMatricula": 600,
  "taxaCartaoEstudante": 400,
  "propinaBase": 750,
  "notaMinimaPadrao": 10,
  "presencaMinimaPadrao": 75
}
```

**Saída**

```json
{
  "message": "Configuração académica guardada."
}
```

---

## 5. Estrutura Académica

### `GET /academic-years`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "nome": "2026",
      "dataInicio": "2026-01-01",
      "dataFim": "2026-12-31",
      "estado": "aberto"
    }
  ]
}
```

### `POST /academic-years`

**Entrada**

```json
{
  "nome": "2026",
  "dataInicio": "2026-01-01",
  "dataFim": "2026-12-31",
  "estado": "aberto"
}
```

### `GET /courses`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "codigo": "TEO",
      "nome": "Teologia Básica",
      "duracaoAnos": 3,
      "estado": "activo"
    }
  ]
}
```

### `POST /courses`

**Entrada**

```json
{
  "codigo": "TEO",
  "nome": "Teologia Básica",
  "descricao": "Curso base de formação bíblica.",
  "duracaoAnos": 3
}
```

### `GET /regimes`

**Saída**

```json
{
  "data": [
    { "id": "uuid", "nome": "Pós-Laboral", "estado": "activo" }
  ]
}
```

### `GET /classes`

**Query:** `courseId`, `academicYearId`, `regimeId`, `estado`, `search`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "nome": "1º Ano - Pós-Laboral",
      "curso": "Teologia Básica",
      "regime": "Pós-Laboral",
      "anoLectivo": "2026",
      "anoCurricular": 1,
      "estado": "activa"
    }
  ]
}
```

### `POST /classes`

> Criado por Administração ou Direcção Pedagógica.

**Entrada**

```json
{
  "cursoId": "uuid",
  "anoLectivoId": "uuid",
  "regimeId": "uuid",
  "nome": "1º Ano - Pós-Laboral",
  "anoCurricular": 1,
  "capacidade": 40
}
```

### `GET /subjects`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "codigo": "TEO203",
      "nome": "Introdução à Teologia",
      "curso": "Teologia Básica",
      "anoRecomendado": 1,
      "notaMinima": 10,
      "presencaMinimaPercentual": 75,
      "estado": "activa"
    }
  ]
}
```

### `POST /subjects`

**Entrada**

```json
{
  "cursoId": "uuid",
  "codigo": "TEO203",
  "nome": "Introdução à Teologia",
  "descricao": "Fundamentos da teologia cristã.",
  "anoRecomendado": 1,
  "cargaHoraria": 40,
  "notaMinima": 10,
  "presencaMinimaPercentual": 75
}
```

### `GET /open-subjects`

**Query:** `classId`, `teacherId`, `periodId`, `estado`, `search`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "turma": "1º Ano - Pós-Laboral",
      "cadeira": "Introdução à Teologia",
      "professor": "Pr. Alberto Jopela",
      "periodo": "Maio a Abril",
      "dataInicio": "2026-05-01",
      "dataFim": "2026-04-30",
      "propinaValor": 750,
      "estado": "aberta",
      "estadoPauta": "em_lancamento"
    }
  ]
}
```

### `POST /open-subjects`

**Entrada**

```json
{
  "turmaId": "uuid",
  "cadeiraId": "uuid",
  "periodoLectivoId": "uuid",
  "professorId": "uuid",
  "dataInicio": "2026-05-01",
  "dataFim": "2026-04-30",
  "propinaValor": 750
}
```

---

## 6. Candidaturas e Inscrição Pública

### `GET /public/application-form`

**Saída**

```json
{
  "data": {
    "courses": [{ "id": "uuid", "nome": "Teologia Básica" }],
    "regimes": [{ "id": "uuid", "nome": "Pós-Laboral" }],
    "requiredDocuments": [
      {
        "id": "uuid",
        "nome": "Fotocópia do BI",
        "formatosPermitidos": ["pdf", "jpg", "png"],
        "tamanhoMaxMb": 10
      }
    ],
    "initialPayment": {
      "inscricao": 600,
      "matricula": 600,
      "cartaoEstudante": 400,
      "total": 1600
    }
  }
}
```

### `POST /public/applications`

**Content-Type:** `multipart/form-data`

**Entrada**

| Campo | Tipo |
|---|---|
| `courseId` | uuid |
| `regimeId` | uuid |
| `nomeCompleto` | string |
| `dataNascimento` | date |
| `sexo` | enum |
| `telefonePrincipal` | string |
| `email` | string |
| `igrejaOrigem` | string |
| `pastorResponsavel` | string |
| `documents[]` | file[] |

**Saída**

```json
{
  "message": "Candidatura submetida com sucesso.",
  "data": {
    "id": "uuid",
    "numeroPedido": "CAND-2026-0001",
    "estado": "submetida"
  }
}
```

### `GET /applications`

**Query:** `search`, `estado`, `courseId`, `dateFrom`, `dateTo`, `page`, `pageSize`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "numeroPedido": "CAND-2026-0001",
      "nomeCompleto": "Ana Luísa Manjate",
      "curso": "Teologia Básica",
      "telefonePrincipal": "840000000",
      "estado": "submetida",
      "submetidaAt": "2026-05-29T10:00:00Z",
      "documentosResumo": { "total": 5, "validos": 4, "pendentes": 1 }
    }
  ],
  "meta": { "page": 1, "pageSize": 10, "total": 1, "totalPages": 1 }
}
```

### `GET /applications/:id`

**Saída**

```json
{
  "data": {
    "id": "uuid",
    "numeroPedido": "CAND-2026-0001",
    "dadosPessoais": {
      "nomeCompleto": "Ana Luísa Manjate",
      "telefonePrincipal": "840000000",
      "email": "ana@email.com"
    },
    "curso": { "id": "uuid", "nome": "Teologia Básica" },
    "estado": "em_analise",
    "documentos": [
      {
        "id": "uuid",
        "nomeDocumento": "Fotocópia do BI",
        "ficheiroUrl": "https://...",
        "estado": "submetido"
      }
    ]
  }
}
```

### `PATCH /applications/:id/documents/:documentId/validate`

**Entrada**

```json
{
  "estado": "valido",
  "observacoes": "Documento legível."
}
```

**Saída**

```json
{
  "message": "Documento actualizado."
}
```

### `PATCH /applications/:id/return-for-correction`

**Entrada**

```json
{
  "motivo": "Falta anexar carta de recomendação."
}
```

### `PATCH /applications/:id/reject`

**Entrada**

```json
{
  "motivo": "Requisitos mínimos não cumpridos."
}
```

### `PATCH /applications/:id/approve`

**Entrada**

```json
{
  "anoLectivoId": "uuid",
  "gerarObrigacoesIniciais": true
}
```

**Saída**

```json
{
  "message": "Candidatura aprovada e estudante criado.",
  "data": {
    "applicationId": "uuid",
    "student": {
      "id": "uuid",
      "codigo": "EBA-2026-001",
      "nomeCompleto": "Ana Luísa Manjate"
    },
    "registration": {
      "id": "uuid",
      "estado": "pendente_pagamento"
    },
    "financialObligations": [
      { "id": "uuid", "tipo": "inscricao", "valorTotal": 600 },
      { "id": "uuid", "tipo": "matricula", "valorTotal": 600 },
      { "id": "uuid", "tipo": "cartao_estudante", "valorTotal": 400 }
    ]
  }
}
```

---

## 7. Estudantes

### `GET /students`

**Query:** `search`, `estado`, `courseId`, `classId`, `paymentStatus`, `page`, `pageSize`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "codigo": "EBA-2026-001",
      "nomeCompleto": "Ana Luísa Manjate",
      "telefonePrincipal": "840000000",
      "curso": "Teologia Básica",
      "turma": "1º Ano - Pós-Laboral",
      "estado": "activo",
      "dividaTotal": 750
    }
  ],
  "meta": { "page": 1, "pageSize": 10, "total": 1, "totalPages": 1 }
}
```

### `GET /students/:id/profile`

**Saída**

```json
{
  "data": {
    "student": {
      "id": "uuid",
      "codigo": "EBA-2026-001",
      "nomeCompleto": "Ana Luísa Manjate",
      "estado": "activo"
    },
    "matriculas": [],
    "cadeiras": [],
    "pagamentos": [],
    "notas": [],
    "documentos": [],
    "timeline": []
  }
}
```

### `PATCH /students/:id`

**Entrada**

```json
{
  "nomeCompleto": "Ana Luísa Manjate",
  "telefonePrincipal": "840000000",
  "email": "ana@email.com",
  "morada": "Maputo"
}
```

### `PATCH /students/:id/status`

**Entrada**

```json
{
  "estado": "suspenso",
  "motivo": "Pendência administrativa."
}
```

---

## 8. Matrículas

### `GET /enrollments`

**Query:** `search`, `studentId`, `academicYearId`, `classId`, `estado`, `page`, `pageSize`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "estudante": "Ana Luísa Manjate",
      "anoLectivo": "2026",
      "turma": "1º Ano - Pós-Laboral",
      "tipo": "primeira_matricula",
      "estado": "pendente",
      "dataMatricula": "2026-05-29"
    }
  ]
}
```

### `POST /enrollments`

**Entrada**

```json
{
  "studentId": "uuid",
  "courseId": "uuid",
  "classId": "uuid",
  "academicYearId": "uuid",
  "tipo": "primeira_matricula",
  "gerarObrigacaoMatricula": true
}
```

### `PATCH /enrollments/:id/regularize`

**Entrada**

```json
{
  "motivo": "Pagamento confirmado."
}
```

### `PATCH /enrollments/:id/block`

**Entrada**

```json
{
  "motivo": "Documentos pendentes."
}
```

### `PATCH /enrollments/:id/cancel`

**Entrada**

```json
{
  "motivo": "Matrícula criada indevidamente."
}
```

---

## 9. Cadeiras do Estudante e Pedidos de Cadeira em Atraso

### `GET /students/:id/subjects`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "cadeira": "Introdução à Teologia",
      "codigo": "TEO203",
      "professor": "Pr. Alberto Jopela",
      "propina": 750,
      "estado": "pendente_pagamento",
      "resultado": "em_curso"
    }
  ]
}
```

### `POST /students/:id/subjects`

**Entrada**

```json
{
  "matriculaId": "uuid",
  "cadeiraAbertaId": "uuid",
  "origem": "manual",
  "gerarObrigacaoFinanceira": true
}
```

### `PATCH /student-subjects/:id/cancel`

**Entrada**

```json
{
  "motivo": "Cadeira removida por excepção administrativa."
}
```

### `GET /backlog-requests`

**Query:** `studentId`, `status`, `subjectId`, `page`, `pageSize`

### `POST /backlog-requests`

**Entrada**

```json
{
  "studentId": "uuid",
  "matriculaId": "uuid",
  "cadeiraId": "uuid",
  "cadeiraAbertaId": "uuid",
  "motivo": "Estudante precisa repetir cadeira reprovada."
}
```

### `PATCH /backlog-requests/:id/approve`

**Entrada**

```json
{
  "observacao": "Pedido aprovado pela Direcção Pedagógica.",
  "gerarObrigacaoFinanceira": true
}
```

### `PATCH /backlog-requests/:id/reject`

**Entrada**

```json
{
  "observacao": "Cadeira não está aberta neste período."
}
```

---

## 10. Professores

### `GET /teachers`

**Query:** `search`, `estado`, `subjectId`, `page`, `pageSize`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "nomeCompleto": "Pr. Alberto Jopela",
      "telefonePrincipal": "840000000",
      "email": "prof@eba.ac.mz",
      "estado": "activo",
      "cadeirasAtribuidas": 2
    }
  ]
}
```

### `POST /teachers`

**Content-Type:** `multipart/form-data`

**Entrada**

| Campo | Tipo |
|---|---|
| `nomeCompleto` | string |
| `sexo` | enum |
| `dataNascimento` | date |
| `tipoDocumento` | string |
| `numeroDocumento` | string |
| `telefonePrincipal` | string |
| `email` | string |
| `documents[]` | file[] |

### `PATCH /teachers/:id`

**Entrada**

```json
{
  "nomeCompleto": "Pr. Alberto Jopela",
  "telefonePrincipal": "840000000",
  "email": "prof@eba.ac.mz",
  "estado": "activo"
}
```

### `POST /teachers/:id/assign-subject`

**Entrada**

```json
{
  "cadeiraAbertaId": "uuid"
}
```

---

## 11. Aulas, Planos e Frequências

### `GET /teacher/my-subjects`

**Saída**

```json
{
  "data": [
    {
      "cadeiraAbertaId": "uuid",
      "turma": "Turma A - 1º Ano",
      "cadeira": "Introdução à Teologia",
      "estudantes": 28,
      "frequenciaMedia": 88,
      "aproveitamento": 76
    }
  ]
}
```

### `POST /lesson-plans`

**Entrada**

```json
{
  "cadeiraAbertaId": "uuid",
  "unidadeTema": "Números Inteiros",
  "semana": "Semana 3",
  "titulo": "Operações com números inteiros",
  "dataPrevista": "2026-05-18",
  "duracaoMinutos": 90,
  "modalidade": "Presencial",
  "objectivoGeral": "Compreender e aplicar operações.",
  "objectivosEspecificos": "Reconhecer regras de sinais.",
  "conteudos": "Operações básicas.",
  "metodologia": "Aula expositiva dialogada.",
  "recursosDidacticos": "Quadro, manual e fichas."
}
```

### `POST /lessons`

**Entrada**

```json
{
  "planoAulaId": "uuid",
  "cadeiraAbertaId": "uuid",
  "dataAula": "2026-05-18",
  "horaInicio": "08:00",
  "horaFim": "09:30",
  "sala": "Sala 03",
  "tema": "Operações com números inteiros",
  "sumario": "Revisão inicial e exercícios.",
  "observacaoGeral": "Aula decorreu normalmente."
}
```

### `GET /lessons/:id/attendance`

**Saída**

```json
{
  "data": {
    "lesson": { "id": "uuid", "tema": "Operações com números inteiros" },
    "students": [
      {
        "studentId": "uuid",
        "studentSubjectId": "uuid",
        "codigo": "EBA-001",
        "nome": "Ana Luísa Manjate",
        "estado": "presente"
      }
    ]
  }
}
```

### `PUT /lessons/:id/attendance`

**Entrada**

```json
{
  "items": [
    { "studentSubjectId": "uuid", "estado": "presente", "observacao": null },
    { "studentSubjectId": "uuid", "estado": "falta", "observacao": "Ausente" }
  ]
}
```

---

## 12. Avaliações, Notas e Pautas

### `GET /open-subjects/:id/assessments`

**Saída**

```json
{
  "data": [
    { "id": "uuid", "nome": "Teste 1", "pesoPercentual": 20, "notaMaxima": 20, "ordem": 1 }
  ]
}
```

### `PUT /open-subjects/:id/assessments`

**Entrada**

```json
{
  "items": [
    { "id": "uuid", "nome": "Teste 1", "pesoPercentual": 20, "notaMaxima": 20, "ordem": 1 },
    { "nome": "Exame", "pesoPercentual": 40, "notaMaxima": 20, "ordem": 4 }
  ]
}
```

**Saída**

```json
{
  "message": "Configuração de avaliação guardada.",
  "data": { "pesoTotal": 100 }
}
```

### `GET /open-subjects/:id/grades`

**Saída**

```json
{
  "data": {
    "assessments": ["Teste 1", "Teste 2", "Trabalho", "Exame"],
    "students": [
      {
        "studentSubjectId": "uuid",
        "codigo": "2026001",
        "nome": "Ana Paula da Silva",
        "notas": { "Teste 1": 14, "Teste 2": 15, "Trabalho": 16, "Exame": 17 },
        "frequencia": 92,
        "mediaFinal": 15.8,
        "situacao": "aprovado"
      }
    ]
  }
}
```

### `PUT /open-subjects/:id/grades`

**Entrada**

```json
{
  "items": [
    {
      "studentSubjectId": "uuid",
      "assessmentId": "uuid",
      "valor": 14
    }
  ]
}
```

### `PATCH /grades/:id`

**Entrada**

```json
{
  "valor": 15,
  "motivo": "Correcção após revisão da prova."
}
```

### `PATCH /open-subjects/:id/grade-sheet/close`

**Entrada**

```json
{
  "observacao": "Pauta conferida pelo professor."
}
```

---

## 13. Financeiro

### `GET /financial-obligations`

**Query:** `studentId`, `status`, `type`, `academicYearId`, `dateFrom`, `dateTo`, `page`, `pageSize`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "estudante": "Ana Luísa Manjate",
      "tipo": "propina_cadeira",
      "descricao": "Propina - Introdução à Teologia",
      "valorTotal": 750,
      "valorPago": 0,
      "dataVencimento": "2026-06-10",
      "estado": "pendente"
    }
  ]
}
```

### `POST /financial-obligations`

**Entrada**

```json
{
  "studentId": "uuid",
  "academicYearId": "uuid",
  "type": "outro",
  "descricao": "Declaração académica",
  "valorBase": 200,
  "dataVencimento": "2026-06-10"
}
```

### `POST /payments`

**Entrada**

```json
{
  "studentId": "uuid",
  "numeroRecibo": "REC-2026-001",
  "metodo": "numerario",
  "dataPagamento": "2026-05-29",
  "referenciaExterna": null,
  "notas": "Pagamento confirmado na secretaria.",
  "items": [
    { "obrigacaoFinanceiraId": "uuid", "valorPago": 600 },
    { "obrigacaoFinanceiraId": "uuid", "valorPago": 400 }
  ]
}
```

**Saída**

```json
{
  "message": "Pagamento confirmado.",
  "data": {
    "id": "uuid",
    "numeroRecibo": "REC-2026-001",
    "valorTotal": 1000,
    "estado": "confirmado"
  }
}
```

### `GET /payments`

**Query:** `search`, `studentId`, `method`, `status`, `dateFrom`, `dateTo`, `page`, `pageSize`

### `PATCH /payments/:id/cancel`

**Entrada**

```json
{
  "motivo": "Recibo lançado no estudante errado."
}
```

### `GET /debtors`

**Query:** `search`, `courseId`, `classId`, `status`, `page`, `pageSize`

**Saída**

```json
{
  "data": [
    {
      "studentId": "uuid",
      "codigo": "EBA-2026-001",
      "nome": "Ana Luísa Manjate",
      "dividaTotal": 1500,
      "itensPendentes": 2,
      "estado": "Propinas em atraso"
    }
  ]
}
```

---

## 14. Bolsas

### `GET /scholarships`

**Query:** `studentId`, `originatorId`, `type`, `status`, `page`, `pageSize`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "beneficiario": "João Mateus",
      "originador": "João Mateus",
      "tipo": "condicional",
      "estado": "activa",
      "percentualCoberturaActual": 100,
      "percentualPagamentoActual": 0,
      "principaisActivos": 6,
      "reservasActivos": 1,
      "dataInicio": "2026-05-01",
      "dataFim": "2026-12-31"
    }
  ]
}
```

### `POST /scholarships`

**Entrada para bolsa social**

```json
{
  "beneficiarioId": "uuid",
  "tipo": "social",
  "percentualCoberturaBase": 50,
  "dataInicio": "2026-05-01",
  "dataFim": "2026-12-31",
  "motivo": "Bolsa aprovada pela Direcção."
}
```

**Entrada para bolsa condicional**

```json
{
  "beneficiarioId": "uuid-beneficiario",
  "originadorId": "uuid-originador",
  "tipo": "condicional",
  "percentualCoberturaBase": 100,
  "dataInicio": "2026-05-01",
  "dataFim": "2026-12-31",
  "motivo": "Beneficiário indicou estudantes para a EBA.",
  "principais": ["uuid-estudante-1", "uuid-estudante-2", "uuid-estudante-3", "uuid-estudante-4", "uuid-estudante-5", "uuid-estudante-6"],
  "reservas": ["uuid-estudante-7"]
}
```

**Saída**

```json
{
  "message": "Bolsa registada.",
  "data": {
    "id": "uuid",
    "estado": "rascunho",
    "principaisActivos": 6,
    "percentualCoberturaActual": 0,
    "percentualPagamentoActual": 100
  }
}
```

### `GET /scholarships/:id`

**Saída**

```json
{
  "data": {
    "id": "uuid",
    "beneficiario": { "id": "uuid", "codigo": "EBA-2026-001", "nome": "João Mateus", "estado": "activo" },
    "originador": { "id": "uuid", "codigo": "EBA-2026-001", "nome": "João Mateus" },
    "tipo": "condicional",
    "estado": "parcial",
    "percentualCoberturaActual": 75,
    "percentualPagamentoActual": 25,
    "principais": [
      { "id": "uuid", "nome": "Ana", "estado": "activo", "activoParaCalculo": true },
      { "id": "uuid", "nome": "Carlos", "estado": "desistente", "activoParaCalculo": false }
    ],
    "reservas": [
      { "id": "uuid", "nome": "Dina", "estado": "activo", "activoParaCalculo": true }
    ],
    "beneficios": [],
    "timeline": []
  }
}
```

### `PATCH /scholarships/:id/approve`

**Entrada**

```json
{
  "observacao": "Composição da bolsa validada pela Direcção."
}
```

**Saída**

```json
{
  "message": "Bolsa aprovada.",
  "data": {
    "id": "uuid",
    "estado": "activa",
    "percentualCoberturaActual": 100,
    "percentualPagamentoActual": 0
  }
}
```

### `POST /scholarships/:id/indicated-students`

> Adiciona principais ou reservas. Reservas não substituem principais automaticamente.

**Entrada**

```json
{
  "tipo": "reserva",
  "studentIds": ["uuid"],
  "observacao": "Estudante excedente indicado pelo beneficiário."
}
```

### `PATCH /scholarships/:id/indicated-students/:indicatedId/status`

**Entrada**

```json
{
  "estado": "desistente",
  "motivo": "Estudante indicado desistiu da escola."
}
```

**Saída**

```json
{
  "message": "Estado do indicado actualizado e bolsa recalculada.",
  "data": {
    "principaisActivos": 5,
    "estadoBolsa": "parcial",
    "percentualCoberturaActual": 75,
    "percentualPagamentoActual": 25
  }
}
```

### `PATCH /scholarships/:id/promote-reserve`

> Promove reserva para principal apenas por decisão manual da Direcção.

**Entrada**

```json
{
  "reserveIndicatedId": "uuid",
  "motivo": "Direcção aprovou nova composição da bolsa."
}
```

### `POST /scholarships/:id/recalculate`

**Entrada**

```json
{
  "motivo": "Recalcular após desistência de estudante principal."
}
```

**Saída**

```json
{
  "message": "Bolsa recalculada.",
  "data": {
    "principaisActivos": 4,
    "estado": "parcial",
    "percentualCoberturaActual": 50,
    "percentualPagamentoActual": 50
  }
}
```

### `PATCH /scholarships/:id/suspend`

**Entrada**

```json
{
  "motivo": "Beneficiário interrompeu temporariamente os estudos."
}
```

### `PATCH /scholarships/:id/cancel`

**Entrada**

```json
{
  "motivo": "Beneficiário desistiu definitivamente da escola."
}
```

**Saída**

```json
{
  "message": "Bolsa cancelada.",
  "data": {
    "id": "uuid",
    "estado": "cancelada"
  }
}
```

### `POST /scholarships/:id/benefits/preview`

**Entrada**

```json
{
  "obligationIds": ["uuid"]
}
```

**Saída**

```json
{
  "data": [
    {
      "obrigacaoFinanceiraId": "uuid",
      "descricao": "Propina - Introdução à Teologia",
      "valorOriginal": 750,
      "eligible": true,
      "percentualCobertura": 75,
      "valorCoberto": 562.5,
      "valorAPagar": 187.5,
      "warnings": []
    },
    {
      "obrigacaoFinanceiraId": "uuid",
      "descricao": "Repetição - Homilética I",
      "valorOriginal": 750,
      "eligible": false,
      "percentualCobertura": 0,
      "valorCoberto": 0,
      "valorAPagar": 750,
      "warnings": ["Bolsa não cobre cadeira repetida por reprovação."]
    }
  ]
}
```

### `POST /scholarships/:id/benefits/apply`

**Entrada**

```json
{
  "obligationIds": ["uuid"],
  "observacao": "Aplicar benefício nas propinas elegíveis."
}
```

**Saída**

```json
{
  "message": "Benefícios aplicados.",
  "data": {
    "aplicados": 1,
    "ignorados": 1,
    "valorTotalCoberto": 562.5
  }
}
```

### `GET /scholarships/:id/history`

**Saída**

```json
{
  "data": [
    {
      "tipoEvento": "bolsa_recalculada",
      "titulo": "Bolsa recalculada",
      "descricao": "Um estudante principal desistiu. Beneficiário passa a pagar 25%.",
      "estadoAnterior": "activa",
      "estadoNovo": "parcial",
      "responsavel": "Direcção Pedagógica",
      "ocorridoAt": "2026-05-29T14:30:00Z"
    }
  ]
}
```

## 15. Reversões

### `POST /reversals/preview`

**Entrada**

```json
{
  "entidade": "pagamentos",
  "entidadeId": "uuid",
  "tipoActividade": "pagamento"
}
```

**Saída**

```json
{
  "data": {
    "canReverse": true,
    "impact": [
      { "entity": "pagamentos", "id": "uuid", "from": "confirmado", "to": "revertido" },
      { "entity": "obrigacoes_financeiras", "id": "uuid", "from": "paga", "to": "pendente" }
    ],
    "warnings": []
  }
}
```

### `POST /reversals`

**Entrada**

```json
{
  "entidade": "pagamentos",
  "entidadeId": "uuid",
  "tipoActividade": "pagamento",
  "motivo": "Pagamento confirmado indevidamente."
}
```

**Saída**

```json
{
  "message": "Reversão executada.",
  "data": {
    "id": "uuid",
    "estado": "executada"
  }
}
```

### `GET /reversals`

**Query:** `entity`, `type`, `studentId`, `actorId`, `dateFrom`, `dateTo`, `page`, `pageSize`

---

## 16. Relatórios

### `GET /reports/enrolled`

**Query:** `search`, `courseId`, `regimeId`, `dateFrom`, `dateTo`, `page`, `pageSize`

### `GET /reports/active-students`

**Query:** `search`, `courseId`, `classId`, `academicYearId`, `page`, `pageSize`

### `GET /reports/pending`

**Query:** `search`, `kind`, `responsible`, `priority`, `page`, `pageSize`

### `GET /reports/student-history/:studentId`

**Saída**

```json
{
  "data": {
    "student": { "id": "uuid", "codigo": "EBA-2026-001", "nome": "Ana" },
    "timeline": [],
    "academic": [],
    "financial": [],
    "documents": [],
    "reversals": []
  }
}
```

---

## 17. Auditoria e Logs

### `GET /domain-events`

**Query:** `studentId`, `module`, `eventType`, `entity`, `entityId`, `actorId`, `dateFrom`, `dateTo`, `page`, `pageSize`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "tipoEvento": "pagamento_confirmado",
      "titulo": "Pagamento confirmado",
      "descricao": "Recibo REC-2026-001 confirmado.",
      "entidade": "pagamentos",
      "entidadeId": "uuid",
      "actor": "Secretaria Académica",
      "ocorridoAt": "2026-05-29T10:00:00Z"
    }
  ]
}
```

### `GET /audit-logs`

**Query:** `actorId`, `module`, `action`, `entity`, `result`, `severity`, `requestId`, `dateFrom`, `dateTo`, `page`, `pageSize`

**Saída**

```json
{
  "data": [
    {
      "id": "uuid",
      "requestId": "req-2026-0001",
      "actor": "Administrador EBA",
      "accao": "payments.confirm",
      "modulo": "financeiro",
      "entidade": "pagamentos",
      "entidadeId": "uuid",
      "resultado": "sucesso",
      "severidade": "alta",
      "createdAt": "2026-05-29T10:00:00Z"
    }
  ]
}
```

### `GET /system-logs`

**Query:** `level`, `origin`, `status`, `dateFrom`, `dateTo`, `page`, `pageSize`

### `PATCH /system-logs/:id/resolve`

**Entrada**

```json
{
  "observacao": "Erro reprocessado e resolvido."
}
```

---

## 18. Observações de Arquitectura

- Mutations críticas devem executar em transacção: aprovação de candidatura, matrícula, alocação em cadeira, pagamento, lançamento de notas e reversão.
- Toda mutation crítica deve criar `eventos_dominio`.
- `audit_logs` deve ser gerado por middleware/interceptor sempre que possível.
- A API deve devolver nomes prontos para UI quando isso evitar múltiplas queries simples, por exemplo `curso`, `turma`, `professor` em listagens.
- IDs continuam sempre disponíveis para navegação e mutations.
- Uploads devem devolver URL ou chave do object storage, nunca guardar ficheiro bruto na base de dados.

---

## 19. Cobertura Completa por Módulo e Tabela

Esta secção fecha a arquitectura de integração. Cada tabela principal do schema tem uma rota de leitura, criação/alteração quando aplicável, acções críticas reversíveis e eventos funcionais em `eventos_dominio`.

### Padrões Obrigatórios

- Listagens usam `GET`, filtros por query string e resposta `ApiListResponse<T>`.
- Detalhe usa `GET /:id` e resposta `ApiEntityResponse<T>`.
- Criação usa `POST` e resposta `ApiMutationResponse<T>`.
- Actualização parcial usa `PATCH`.
- Acções críticas não usam `DELETE` físico; usam endpoints semânticos como `cancel`, `revert`, `block`, `suspend`, `close`, `approve`.
- Uploads usam `multipart/form-data`.
- Toda acção crítica deve devolver pelo menos `{ message, data }` e gravar `eventos_dominio`.
- Erros de permissão, validação e sistema devem gravar `audit_logs` quando fizer sentido operacional.

### 19.1 Acesso, Utilizadores e Segurança

| Tabela | Endpoint | Entrada | Saída |
|---|---|---|---|
| `users` | `GET /users` | `search`, `role`, `status`, `page`, `pageSize` | utilizadores paginados |
| `users` | `GET /users/:id` | path `id` | utilizador com roles e permissões |
| `users` | `POST /users` | `nome`, `email`, `telefone`, `password`, `roleIds[]` | utilizador criado |
| `users` | `PATCH /users/:id` | dados parciais do utilizador | utilizador actualizado |
| `users` | `PATCH /users/:id/status` | `estado`, `motivo` | utilizador actualizado |
| `users` | `POST /users/:id/reset-password` | `motivo` | token temporário ou confirmação |
| `users` | `POST /users/:id/terminate-sessions` | `motivo` | sessões terminadas |
| `roles` | `GET /roles` | `search`, `status` | perfis paginados |
| `roles` | `GET /roles/:id` | path `id` | perfil com permissões |
| `roles` | `POST /roles` | `nome`, `codigo`, `descricao` | perfil criado |
| `roles` | `PATCH /roles/:id` | dados parciais | perfil actualizado |
| `role_permissions` | `PATCH /roles/:id/permissions` | `permissionIds[]` | permissões do perfil |
| `permissions` | `GET /permissions` | `module`, `status`, `search` | permissões paginadas |
| `user_permission_overrides` | `POST /users/:id/permission-overrides` | `permissionId`, `efeito`, `motivo` | override aplicado |
| `user_sessions` | `GET /users/:id/sessions` | `status`, `page`, `pageSize` | sessões do utilizador |
| `user_sessions` | `PATCH /sessions/:id/revoke` | `motivo` | sessão revogada |

### 19.2 Configurações

| Tabela | Endpoint | Entrada | Saída |
|---|---|---|---|
| `institution_settings` | `GET /settings/institution` | vazio | configurações institucionais |
| `institution_settings` | `PATCH /settings/institution` | `nomeInstituicao`, `nuit`, `endereco`, `telefone`, `email`, `website` | configuração actualizada |
| `academic_settings` | `GET /settings/academic` | vazio | valores académicos activos |
| `academic_settings` | `PATCH /settings/academic` | `anoLectivoActivo`, `taxaInscricao`, `taxaMatricula`, `cartaoEstudante`, `propinaBase` | configuração actualizada |

### 19.3 Estrutura Académica

| Tabela | Endpoint | Entrada | Saída |
|---|---|---|---|
| `anos_lectivos` | `GET /academic-years` | `status`, `search` | anos lectivos |
| `anos_lectivos` | `POST /academic-years` | `ano`, `dataInicio`, `dataFim` | ano lectivo criado |
| `anos_lectivos` | `PATCH /academic-years/:id` | dados parciais | ano actualizado |
| `anos_lectivos` | `PATCH /academic-years/:id/open` | `motivo` | ano aberto |
| `anos_lectivos` | `PATCH /academic-years/:id/close` | `motivo` | ano encerrado |
| `periodos_lectivos` | `GET /academic-periods` | `academicYearId`, `status` | períodos lectivos |
| `periodos_lectivos` | `POST /academic-periods` | `anoLectivoId`, `nome`, `dataInicio`, `dataFim` | período criado |
| `periodos_lectivos` | `PATCH /academic-periods/:id` | dados parciais | período actualizado |
| `cursos` | `GET /courses` | `search`, `status` | cursos |
| `cursos` | `POST /courses` | `nome`, `codigo`, `duracaoAnos` | curso criado |
| `cursos` | `PATCH /courses/:id` | dados parciais | curso actualizado |
| `regimes` | `GET /regimes` | `search`, `status` | regimes |
| `regimes` | `POST /regimes` | `nome`, `descricao` | regime criado |
| `regimes` | `PATCH /regimes/:id` | dados parciais | regime actualizado |
| `cadeiras` | `GET /subjects` | `courseId`, `year`, `status`, `search` | cadeiras |
| `cadeiras` | `POST /subjects` | `cursoId`, `codigo`, `nome`, `anoCurricular`, `preco` | cadeira criada |
| `cadeiras` | `PATCH /subjects/:id` | dados parciais | cadeira actualizada |
| `turmas` | `GET /classes` | `courseId`, `regimeId`, `academicYearId`, `status`, `search` | turmas |
| `turmas` | `POST /classes` | `cursoId`, `regimeId`, `anoLectivoId`, `nome`, `anoCurricular` | turma criada |
| `turmas` | `PATCH /classes/:id` | dados parciais | turma actualizada |
| `cadeiras_abertas` | `GET /open-subjects` | `classId`, `teacherId`, `academicYearId`, `periodId`, `status` | ofertas/cadeiras abertas |
| `cadeiras_abertas` | `POST /open-subjects` | `turmaId`, `cadeiraId`, `professorId`, `periodoLectivoId`, `dataInicio`, `dataFim` | oferta criada |
| `cadeiras_abertas` | `PATCH /open-subjects/:id` | dados parciais | oferta actualizada |
| `cadeiras_abertas` | `PATCH /open-subjects/:id/teacher` | `professorId` | professor atribuído |
| `cadeiras_abertas` | `GET /open-subjects/:id/students` | `search`, `status`, `page`, `pageSize` | estudantes da cadeira |

### 19.4 Candidaturas, Inscrições e Documentos

| Tabela | Endpoint | Entrada | Saída |
|---|---|---|---|
| `documentos_obrigatorios` | `GET /required-documents` | `ownerType`, `status` | documentos obrigatórios |
| `documentos_obrigatorios` | `POST /required-documents` | `nome`, `ownerType`, `obrigatorio` | documento obrigatório criado |
| `documentos_obrigatorios` | `PATCH /required-documents/:id` | dados parciais | documento actualizado |
| `candidaturas` | `GET /public/application-form` | vazio | cursos, regimes e documentos obrigatórios |
| `candidaturas` | `POST /public/applications` | `multipart/form-data` com dados pessoais e documentos | candidatura submetida |
| `candidaturas` | `GET /applications` | `search`, `courseId`, `regimeId`, `status`, `dateFrom`, `dateTo` | candidaturas paginadas |
| `candidaturas` | `GET /applications/:id` | path `id` | candidatura completa |
| `candidatura_documentos` | `GET /applications/:id/documents` | path `id` | documentos da candidatura |
| `candidatura_documentos` | `POST /applications/:id/documents` | `multipart/form-data` | documento anexado |
| `candidatura_documentos` | `PATCH /applications/:id/documents/:documentId/validate` | `estado`, `observacao` | documento validado |
| `candidaturas` | `PATCH /applications/:id/return-for-correction` | `motivo` | candidatura devolvida |
| `candidaturas` | `PATCH /applications/:id/reject` | `motivo` | candidatura rejeitada |
| `candidaturas` | `PATCH /applications/:id/approve` | `turmaId`, `observacao` | estudante, inscrição e obrigações geradas |
| `inscricoes` | `GET /registrations` | `studentId`, `status`, `dateFrom`, `dateTo` | inscrições |
| `inscricoes` | `GET /registrations/:id` | path `id` | inscrição completa |
| `inscricoes` | `PATCH /registrations/:id/cancel` | `motivo` | inscrição cancelada |

### 19.5 Estudantes, Matrículas e Cadeiras

| Tabela | Endpoint | Entrada | Saída |
|---|---|---|---|
| `estudantes` | `GET /students` | `search`, `courseId`, `classId`, `status`, `page`, `pageSize` | estudantes paginados |
| `estudantes` | `GET /students/:id` | path `id` | estudante base |
| `estudantes` | `GET /students/:id/profile` | path `id` | ficha completa do estudante |
| `estudantes` | `PATCH /students/:id` | dados parciais | estudante actualizado |
| `estudantes` | `PATCH /students/:id/status` | `estado`, `motivo` | estado actualizado |
| `estudante_documentos` | `GET /students/:id/documents` | `status`, `search` | documentos do estudante |
| `estudante_documentos` | `POST /students/:id/documents` | `multipart/form-data` | documento anexado |
| `estudante_documentos` | `PATCH /students/:id/documents/:documentId/validate` | `estado`, `observacao` | documento validado |
| `matriculas` | `GET /enrollments` | `studentId`, `classId`, `academicYearId`, `status` | matrículas |
| `matriculas` | `GET /students/:id/enrollments` | `academicYearId`, `status` | histórico de matrículas do estudante |
| `matriculas` | `POST /enrollments` | `estudanteId`, `turmaId`, `anoLectivoId`, `tipo`, `taxa` | matrícula criada |
| `matriculas` | `PATCH /enrollments/:id/regularize` | `observacao` | matrícula regularizada |
| `matriculas` | `PATCH /enrollments/:id/block` | `motivo` | matrícula bloqueada |
| `matriculas` | `PATCH /enrollments/:id/cancel` | `motivo` | matrícula cancelada |
| `estudante_cadeiras` | `GET /students/:id/subjects` | `status`, `result`, `search` | cadeiras atribuídas |
| `estudante_cadeiras` | `POST /students/:id/subjects` | `cadeiraAbertaId`, `origem`, `motivo` | cadeira adicionada |
| `estudante_cadeiras` | `PATCH /student-subjects/:id/cancel` | `motivo` | cadeira removida/cancelada |
| `estudante_cadeiras` | `GET /students/:id/subject-exceptions` | `academicYearId` | cadeiras removidas por excepção |
| `pedidos_cadeiras_atraso` | `GET /backlog-requests` | `studentId`, `status`, `subjectId` | pedidos paginados |
| `pedidos_cadeiras_atraso` | `POST /backlog-requests` | `estudanteId`, `cadeiraId`, `motivo` | pedido criado |
| `pedidos_cadeiras_atraso` | `PATCH /backlog-requests/:id/approve` | `observacao` | pedido aprovado e cadeira alocada |
| `pedidos_cadeiras_atraso` | `PATCH /backlog-requests/:id/reject` | `motivo` | pedido rejeitado |

### 19.6 Professores e Portal do Professor

| Tabela | Endpoint | Entrada | Saída |
|---|---|---|---|
| `professores` | `GET /teachers` | `search`, `status`, `subjectId`, `page`, `pageSize` | professores paginados |
| `professores` | `GET /teachers/:id` | path `id` | professor completo |
| `professores` | `POST /teachers` | dados pessoais + documentos opcionais | professor criado |
| `professores` | `PATCH /teachers/:id` | dados parciais | professor actualizado |
| `professores` | `PATCH /teachers/:id/remove` | `motivo` | professor removido logicamente |
| `professor_documentos` | `GET /teachers/:id/documents` | `status` | documentos do professor |
| `professor_documentos` | `POST /teachers/:id/documents` | `multipart/form-data` | documento anexado |
| `cadeiras_abertas` | `POST /teachers/:id/assign-subject` | `cadeiraAbertaId` | cadeira atribuída |
| `cadeiras_abertas` | `GET /teacher/my-subjects` | `classId`, `status` | cadeiras do professor autenticado |
| `turmas` | `GET /teacher/my-classes` | `subjectId`, `status` | turmas associadas ao professor |
| dashboards | `GET /teacher/dashboard` | vazio | cards, gráficos e minhas turmas |

### 19.7 Aulas, Planos e Frequência

| Tabela | Endpoint | Entrada | Saída |
|---|---|---|---|
| `planos_aula` | `GET /lesson-plans` | `classId`, `openSubjectId`, `teacherId`, `dateFrom`, `dateTo` | planos paginados |
| `planos_aula` | `GET /lesson-plans/:id` | path `id` | plano completo |
| `planos_aula` | `POST /lesson-plans` | `turmaId`, `cadeiraAbertaId`, `titulo`, `dataPrevista`, `duracaoMinutos`, detalhes pedagógicos | plano criado |
| `planos_aula` | `PATCH /lesson-plans/:id` | dados parciais | plano actualizado |
| `aulas` | `GET /lessons` | `classId`, `openSubjectId`, `teacherId`, `dateFrom`, `dateTo`, `status` | aulas paginadas |
| `aulas` | `POST /lessons` | `planoAulaId`, `cadeiraAbertaId`, `dataAula`, `horaInicio`, `horaFim`, `sumario` | aula criada |
| `aulas` | `PATCH /lessons/:id` | dados parciais | aula actualizada |
| `aulas` | `GET /lessons/:id/summary` | path `id` | resumo da sessão |
| `presencas` | `GET /lessons/:id/attendance` | path `id` | lista de presenças |
| `presencas` | `PUT /lessons/:id/attendance` | `presencas[]` com `estudanteId`, `estado`, `observacao` | frequência guardada |
| `presencas` | `GET /attendance` | `studentId`, `lessonId`, `openSubjectId`, `status` | presenças filtradas |

### 19.8 Avaliações, Notas e Pautas

| Tabela | Endpoint | Entrada | Saída |
|---|---|---|---|
| `avaliacoes` | `GET /open-subjects/:id/assessments` | path `id` | configuração de avaliações |
| `avaliacoes` | `PUT /open-subjects/:id/assessments` | `avaliacoes[]` com `nome`, `pesoPercentual`, `notaMaxima`, `ordem` | configuração substituída |
| `notas` | `GET /open-subjects/:id/grades` | path `id` | pauta de lançamento |
| `notas` | `PUT /open-subjects/:id/grades` | `notas[]` com `estudanteCadeiraId`, `avaliacaoId`, `valor` | notas gravadas |
| `notas` | `PATCH /grades/:id` | `valor`, `motivo` | nota alterada |
| `nota_alteracoes` | `GET /grades/:id/changes` | path `id` | histórico de alterações da nota |
| `pautas` | `GET /grade-sheets` | `openSubjectId`, `status`, `teacherId` | pautas paginadas |
| `pautas` | `GET /grade-sheets/:id` | path `id` | pauta completa |
| `pautas` | `PATCH /open-subjects/:id/grade-sheet/close` | `observacao` | pauta fechada |
| `pautas` | `PATCH /grade-sheets/:id/publish` | `observacao` | pauta disponibilizada |
| `pautas` | `PATCH /grade-sheets/:id/reopen` | `motivo` | pauta reaberta para correcção |

### 19.9 Financeiro

| Tabela | Endpoint | Entrada | Saída |
|---|---|---|---|
| `regras_multa` | `GET /fine-rules` | `status` | regras de multa |
| `regras_multa` | `POST /fine-rules` | `nome`, `percentagem`, `entraAposDias` | regra criada |
| `regras_multa` | `PATCH /fine-rules/:id` | dados parciais | regra actualizada |
| `obrigacoes_financeiras` | `GET /financial-obligations` | `studentId`, `type`, `status`, `dateFrom`, `dateTo` | obrigações paginadas |
| `obrigacoes_financeiras` | `GET /financial-obligations/:id` | path `id` | obrigação completa |
| `obrigacoes_financeiras` | `POST /financial-obligations` | `estudanteId`, `tipo`, `descricao`, `valorOriginal`, `dataVencimento` | obrigação criada |
| `obrigacoes_financeiras` | `PATCH /financial-obligations/:id/cancel` | `motivo` | obrigação cancelada |
| `obrigacoes_financeiras` | `POST /financial-obligations/recalculate-fines` | filtros opcionais | multas recalculadas |
| `pagamentos` | `GET /payments` | `studentId`, `method`, `status`, `dateFrom`, `dateTo` | pagamentos paginados |
| `pagamentos` | `GET /payments/:id` | path `id` | pagamento com itens |
| `pagamentos` | `POST /payments` | `estudanteId`, `metodo`, `itens[]`, `observacao` | pagamento registado |
| `pagamentos` | `PATCH /payments/:id/confirm` | vazio | pagamento confirmado |
| `pagamentos` | `PATCH /payments/:id/cancel` | `motivo` | pagamento cancelado |
| `pagamento_itens` | `GET /payments/:id/items` | path `id` | itens do pagamento |
| recibos | `GET /payments/:id/receipt` | path `id` | recibo em PDF/blob |
| devedores | `GET /debtors` | `search`, `courseId`, `classId`, `status` | relatório de devedores |

### 19.10 Bolsas

| Tabela | Endpoint | Entrada | Saída |
|---|---|---|---|
| `bolsas` | `GET /scholarships` | `studentId`, `originatorId`, `type`, `status` | bolsas paginadas |
| `bolsas` | `GET /scholarships/:id` | path `id` | bolsa completa |
| `bolsas` | `POST /scholarships` | `beneficiarioId`, `originadorId`, `tipo`, datas, principais, reservas | bolsa criada |
| `bolsas` | `PATCH /scholarships/:id` | dados parciais permitidos | bolsa actualizada |
| `bolsas` | `PATCH /scholarships/:id/approve` | `observacao` | bolsa aprovada |
| `bolsas` | `POST /scholarships/:id/recalculate` | `motivo` | bolsa recalculada |
| `bolsas` | `PATCH /scholarships/:id/suspend` | `motivo` | bolsa suspensa |
| `bolsas` | `PATCH /scholarships/:id/cancel` | `motivo` | bolsa cancelada |
| `bolsa_condicional_indicados` | `POST /scholarships/:id/indicated-students` | `tipo`, `studentIds[]`, `observacao` | indicados adicionados |
| `bolsa_condicional_indicados` | `PATCH /scholarships/:id/indicated-students/:indicatedId/status` | `estado`, `motivo` | indicado actualizado e bolsa recalculada |
| `bolsa_condicional_indicados` | `PATCH /scholarships/:id/promote-reserve` | `reserveIndicatedId`, `motivo` | reserva promovido manualmente |
| `bolsa_beneficios` | `POST /scholarships/:id/benefits/preview` | `obligationIds[]` | elegibilidade e valores por obrigação |
| `bolsa_beneficios` | `POST /scholarships/:id/benefits/apply` | `obligationIds[]` | benefícios aplicados |
| histórico | `GET /scholarships/:id/history` | `page`, `pageSize` | eventos da bolsa |

### 19.11 Reversões

| Tabela | Endpoint | Entrada | Saída |
|---|---|---|---|
| `reversoes` | `POST /reversals/preview` | `entidadeTipo`, `entidadeId`, `motivo` | impacto previsto |
| `reversoes` | `POST /reversals` | `entidadeTipo`, `entidadeId`, `motivo` | reversão criada/executada |
| `reversoes` | `GET /reversals` | `entityType`, `status`, `dateFrom`, `dateTo` | reversões paginadas |
| `reversoes` | `GET /reversals/:id` | path `id` | reversão completa |
| `reversoes` | `PATCH /reversals/:id/execute` | vazio ou `observacao` | reversão executada |
| `reversoes` | `PATCH /reversals/:id/cancel` | `motivo` | reversão cancelada |

### 19.12 Relatórios, Auditoria e Logs

| Tabela/View | Endpoint | Entrada | Saída |
|---|---|---|---|
| `vw_relatorio_inscritos` | `GET /reports/enrolled` | `courseId`, `regimeId`, `dateFrom`, `dateTo`, `status` | inscritos paginados |
| `vw_relatorio_activos` | `GET /reports/active-students` | `courseId`, `classId`, `academicYearId` | estudantes activos paginados |
| `vw_relatorio_pendencias` | `GET /reports/pending` | `type`, `severity`, `status`, `owner` | pendências paginadas |
| `vw_estudante_timeline` | `GET /reports/student-history/:studentId` | `module`, `dateFrom`, `dateTo` | histórico funcional |
| dashboards | `GET /reports/dashboards/:role` | `role` no path | cards e gráficos do painel |
| `eventos_dominio` | `GET /domain-events` | `module`, `entityType`, `entityId`, `actorId`, datas | eventos funcionais |
| `audit_logs` | `GET /audit-logs` | `module`, `result`, `severity`, `actorId`, datas | auditoria técnica |
| `system_logs` | `GET /system-logs` | `level`, `service`, `status`, datas | logs do sistema |
| `system_logs` | `PATCH /system-logs/:id/resolve` | `observacao` | log resolvido |
| `system_logs` | `PATCH /system-logs/:id/ignore` | `observacao` | log ignorado |

---

## 20. Alinhamento Frontend/API

O frontend deve consumir estes endpoints através de `src/api/modules/*`. A UI não deve chamar `fetch` directamente em páginas.

### Mapa de módulos do frontend

| Área da UI | Cliente API |
|---|---|
| Login, utilizador actual | `authApi` |
| Utilizadores, perfis e permissões | `usersApi`, `rolesApi`, `permissionsApi` |
| Perfil institucional e académico | `settingsApi` |
| Cursos, regimes, turmas, cadeiras e ofertas | `coursesApi`, `regimesApi`, `classesApi`, `subjectsApi`, `openSubjectsApi` |
| Inscrição pública/candidaturas | `publicApplicationsApi`, `applicationsApi`, `requiredDocumentsApi` |
| Estudantes/ficha/documentos | `studentsDomainApi` |
| Matrículas/cadeiras do estudante | `enrollmentsApi`, `studentSubjectsApi`, `backlogRequestsApi` |
| Professores | `teachersApi`, `teacherPortalApi` |
| Plano de aulas/frequência | `lessonPlansApi`, `lessonsApi`, `attendanceApi` |
| Notas/pautas | `assessmentsApi`, `gradesApi` |
| Finanças | `financialObligationsApi`, `paymentsApi`, `debtorsApi`, `fineRulesApi` |
| Bolsas | `scholarshipsApi` |
| Reversões | `reversalsApi` |
| Relatórios | `reportsApi` |
| Auditoria/logs | `domainEventsApi`, `auditLogsApi`, `systemLogsApi` |
