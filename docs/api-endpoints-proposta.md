# Proposta de Endpoints da API

> Base path: `/api/v1`
> Autenticação: sessão por cookie `HttpOnly`
> Formato: JSON, excepto uploads com `multipart/form-data`
> Convenção: usar plural, recursos claros e acções apenas para fluxos de negócio.

## Convenções

### Resposta padrão

```json
{
  "data": {}
}
```

Para listas:

```json
{
  "data": [],
  "meta": {
    "page": 1,
    "pageSize": 20,
    "total": 0,
    "totalPages": 0
  }
}
```

### Listagem

```http
GET /recurso?search=&page=1&pageSize=20
```

### CRUD

```http
POST   /recurso
GET    /recurso
GET    /recurso/:id
PUT    /recurso/:id
PATCH  /recurso/:id
DELETE /recurso/:id
```

### Acções de negócio

```http
POST /recurso/:id/aprovar
POST /recurso/:id/rejeitar
POST /recurso/:id/confirmar
POST /recurso/:id/anular
```

## Mapa do Frontend

Esta secção mapeia as telas reais do frontend para os endpoints que o backend precisa expor.

### Autenticação

| Tela frontend | Endpoints |
|---|---|
| `/login` | `POST /sessoes`, `GET /sessoes/actual` |
| `/register` | `POST /utilizadores` |
| Perfil no dashboard | `GET /sessoes/actual`, `GET /perfil`, `PATCH /perfil` |

### Dashboards

| Tela frontend | Endpoints |
|---|---|
| `/admin/dashboard` | `GET /dashboards/admin` |
| `/secretaria/dashboard` | `GET /dashboards/secretaria` |
| `/tesouraria/dashboard` | `GET /dashboards/tesouraria` |
| `/professor/dashboard` | `GET /dashboards/professor` |

### Candidaturas

| Tela frontend | Endpoints |
|---|---|
| `/inscricao` | `POST /candidaturas`, `POST /candidaturas/:id/documentos` |
| `/candidaturas` | `GET /candidaturas`, `POST /candidaturas/:id/aprovar`, `POST /candidaturas/:id/rejeitar` |
| `/candidaturas/:applicationId` | `GET /candidaturas/:id`, `GET /candidaturas/:id/documentos`, `GET /candidaturas/:id/documentos/:documentoId` |

### Estudantes

| Tela frontend | Endpoints |
|---|---|
| `/estudantes` | `GET /estudantes`, `DELETE /estudantes/:id` |
| `/estudantes/registar` | `POST /estudantes` |
| `/estudantes/documentos` | `GET /pendencias?tipo=documento`, `GET /estudantes/:id/documentos` |
| `/estudantes/:studentId` | `GET /estudantes/:id`, `GET /estudantes/:id/cadeiras`, `GET /estudantes/:id/pagamentos`, `GET /estudantes/:id/notas`, `GET /estudantes/:id/matriculas` |
| Ficha do estudante, adicionar cadeira | `POST /estudantes/:id/cadeiras` |
| Ficha do estudante, remover cadeira | `DELETE /estudantes/:id/cadeiras/:atribuicaoId` |

### Matrículas

| Tela frontend | Endpoints |
|---|---|
| `/matriculas/nova` | `GET /matriculas/renovacoes`, `POST /estudantes/:id/matriculas` |
| `/matriculas/reintegracao` | `GET /estudantes?estado=inactivo`, `POST /estudantes/:id/matriculas` |

### Finanças

| Tela frontend | Endpoints |
|---|---|
| `/financas/pagamentos` | `GET /estudantes`, `GET /estudantes/:id/dividas`, `POST /pagamentos` |
| `/financas/historico` | `GET /pagamentos`, `GET /pagamentos/:id`, `POST /pagamentos/:id/anular` |
| `/financas/devedores` | `GET /estudantes/devedores`, `GET /estudantes/:id/dividas` |

### Cadeiras

| Tela frontend | Endpoints |
|---|---|
| `/cadeiras` | `GET /professores/:id/cadeiras`, `GET /cadeiras/:id/estudantes` |
| `/cadeiras/abertas` | `GET /cadeiras`, `POST /cadeiras`, `PATCH /cadeiras/:id` |
| `/cadeiras/:subjectId/estudantes` | `GET /cadeiras/:id/estudantes`, `POST /cadeiras/:id/estudantes`, `DELETE /cadeiras/:id/estudantes/:estudanteId` |
| `/cadeiras/pautas` | `GET /pautas`, `GET /cadeiras/:id/pautas` |

### Turmas

| Tela frontend | Endpoints |
|---|---|
| `/turmas` | `GET /turmas`, `DELETE /turmas/:id` |
| `/turmas/registar` | `POST /turmas` |
| `/turmas/:turmaId` | `GET /turmas/:id`, `GET /turmas/:id/estudantes` |
| `/professor/turmas` | `GET /professores/:id/turmas` |

### Professores

| Tela frontend | Endpoints |
|---|---|
| `/professores` | `GET /professores`, `DELETE /professores/:id` |
| `/professores/registar` | `POST /professores` |

### Avaliação

| Tela frontend | Endpoints |
|---|---|
| `/avaliacao/lancar-notas` | `GET /professores/:id/cadeiras`, `GET /pautas/:id/notas`, `POST /pautas/:id/notas/lancamento-em-massa` |
| `/avaliacao/pautas` | `GET /pautas`, `POST /pautas/:id/publicar`, `POST /pautas/:id/fechar` |
| `/avaliacao/frequencias` | `GET /frequencias`, `POST /frequencias` |

### Pendências e Relatórios

| Tela frontend | Endpoints |
|---|---|
| `/pendencias` | `GET /pendencias`, `PATCH /pendencias/:id` |
| `/relatorios` | `GET /relatorios/professor` |
| `/relatorios/inscritos` | `GET /relatorios/estudantes-inscritos` |
| `/relatorios/activos` | `GET /relatorios/estudantes-activos` |
| `/relatorios/pendencias` | `GET /relatorios/pendencias` |

### Acessos e Sistema

| Tela frontend | Endpoints |
|---|---|
| `/acessos/utilizadores` | `GET /utilizadores`, `POST /utilizadores`, `PATCH /utilizadores/:id` |
| `/acessos/permissoes` | `GET /roles`, `GET /permissoes`, `PATCH /roles/:id/permissoes` |
| `/acessos/auditoria` | `GET /auditoria` |
| `/sistema/logs` | `GET /sistema/logs` |
| `/configuracoes/perfil` | `GET /perfil`, `PATCH /perfil` |
| `/configuracoes/academico` | `GET /cursos`, `GET /periodos`, `GET /turmas`, `GET /cadeiras` |
| `/configuracoes/academico?tab=cadeiras` | `GET /turmas/:turmaId/periodos/:periodoId/cadeiras`, `POST /turmas/:turmaId/periodos/:periodoId/cadeiras`, `DELETE /turmas/:turmaId/periodos/:periodoId/cadeiras/:atribuicaoId` |

## Autenticação e Sessões

```http
POST   /sessoes
GET    /sessoes/actual
DELETE /sessoes/actual
```

### Payloads

```json
POST /sessoes
{
  "email": "admin@eba.co.mz",
  "password": "senha"
}
```

```json
GET /sessoes/actual
{
  "data": {
    "id": "uuid",
    "nome": "Administrador EBA",
    "email": "admin@eba.co.mz",
    "roles": ["admin"],
    "permissoes": ["estudantes.listar", "pagamentos.criar"]
  }
}
```

## Utilizadores

```http
POST   /utilizadores
GET    /utilizadores
GET    /utilizadores/:id
PUT    /utilizadores/:id
PATCH  /utilizadores/:id
DELETE /utilizadores/:id

GET    /utilizadores/:id/roles
PATCH  /utilizadores/:id/roles
GET    /utilizadores/:id/permissoes
PATCH  /utilizadores/:id/permissoes
```

## Perfil do Utilizador Actual

```http
GET   /perfil
PATCH /perfil
```

### Filtros

```http
GET /utilizadores?search=&estado=activo&role=secretaria&page=1&pageSize=20
```

## Roles e Permissões

### Roles

```http
POST   /roles
GET    /roles
GET    /roles/:id
PUT    /roles/:id
PATCH  /roles/:id
DELETE /roles/:id

GET    /roles/:id/permissoes
PATCH  /roles/:id/permissoes
```

### Permissões

```http
POST   /permissoes
GET    /permissoes
GET    /permissoes/:id
PUT    /permissoes/:id
PATCH  /permissoes/:id
DELETE /permissoes/:id
```

### Exemplos de permissões

```txt
utilizadores.listar
utilizadores.criar
candidaturas.listar
candidaturas.aprovar
candidaturas.rejeitar
estudantes.listar
matriculas.criar
pagamentos.criar
turmas.gerir
notas.lancar
pautas.publicar
```

## Cursos

```http
POST   /cursos
GET    /cursos
GET    /cursos/:id
PUT    /cursos/:id
PATCH  /cursos/:id
DELETE /cursos/:id

GET    /cursos/:id/cadeiras
POST   /cursos/:id/cadeiras
DELETE /cursos/:id/cadeiras/:cadeiraId
```

### Filtros

```http
GET /cursos?search=&estado=activo&page=1&pageSize=20
```

## Candidaturas

Estados: `pendente`, `aprovada`, `rejeitada`.

```http
POST   /candidaturas
GET    /candidaturas
GET    /candidaturas/:id
PATCH  /candidaturas/:id
DELETE /candidaturas/:id

POST   /candidaturas/:id/aprovar
POST   /candidaturas/:id/rejeitar
```

### Documentos da candidatura

```http
GET    /candidaturas/:id/documentos
POST   /candidaturas/:id/documentos
GET    /candidaturas/:id/documentos/:documentoId
DELETE /candidaturas/:id/documentos/:documentoId
```

### Filtros

```http
GET /candidaturas?search=&estado=pendente&cursoId=&regime=&page=1&pageSize=20
```

### Rejeitar candidatura

```json
POST /candidaturas/:id/rejeitar
{
  "motivo": "Documento obrigatório em falta."
}
```

## Estudantes

```http
POST   /estudantes
GET    /estudantes
GET    /estudantes/:id
PUT    /estudantes/:id
PATCH  /estudantes/:id
DELETE /estudantes/:id

GET    /estudantes/devedores
GET    /estudantes/:id/documentos
GET    /estudantes/:id/cadeiras
POST   /estudantes/:id/cadeiras
PATCH  /estudantes/:id/cadeiras/:atribuicaoId
DELETE /estudantes/:id/cadeiras/:atribuicaoId
GET    /estudantes/:id/pagamentos
GET    /estudantes/:id/notas
GET    /estudantes/:id/matriculas
GET    /estudantes/:id/pendencias
GET    /estudantes/:id/dividas
```

### Atribuir cadeira a estudante

```json
POST /estudantes/:id/cadeiras
{
  "cadeiraId": "uuid",
  "turmaId": "uuid",
  "periodoId": "uuid"
}
```

### Remover cadeira atribuída a estudante

Este endpoint remove a atribuição da cadeira ao estudante. O `atribuicaoId` é o ID da relação entre estudante, cadeira, turma e período.

```http
DELETE /estudantes/:id/cadeiras/:atribuicaoId
```

Alternativa simples, se o sistema garantir que o estudante nunca terá a mesma cadeira em períodos diferentes:

```http
DELETE /estudantes/:id/cadeiras/:cadeiraId
```

### Filtros

```http
GET /estudantes?search=&cursoId=&turmaId=&estado=activo&page=1&pageSize=20
GET /estudantes/devedores?cursoId=&turmaId=&page=1&pageSize=20
```

## Matrículas

Tipos: `nova`, `renovacao`, `reintegracao`.

```http
POST   /matriculas
GET    /matriculas
GET    /matriculas/renovacoes
GET    /matriculas/:id
PUT    /matriculas/:id
PATCH  /matriculas/:id
DELETE /matriculas/:id

POST   /matriculas/:id/confirmar
POST   /matriculas/:id/cancelar

GET    /estudantes/:id/matriculas
POST   /estudantes/:id/matriculas
```

### Nova matrícula por candidatura aprovada

```json
POST /matriculas
{
  "tipo": "nova",
  "candidaturaId": "uuid",
  "turmaId": "uuid",
  "anoLectivoId": "uuid"
}
```

### Renovação de estudante antigo

```json
POST /estudantes/:id/matriculas
{
  "tipo": "renovacao",
  "turmaId": "uuid",
  "anoLectivoId": "uuid"
}
```

## Pendências

```http
GET   /pendencias
GET   /pendencias/:id
PATCH /pendencias/:id

GET   /estudantes/:id/pendencias
```

### Filtros

```http
GET /pendencias?tipo=documento&estado=aberta&page=1&pageSize=20
GET /pendencias?tipo=pagamento_inicial
GET /pendencias?tipo=matricula_bloqueada
GET /pendencias?tipo=propina
GET /pendencias?tipo=multa
```

Tipos sugeridos:

```txt
documento
pagamento_inicial
matricula_bloqueada
propina
multa
academica
```

## Pagamentos

```http
POST /pagamentos
GET  /pagamentos
GET  /pagamentos/:id

POST /pagamentos/:id/anular

GET  /estudantes/:id/pagamentos
GET  /estudantes/:id/dividas
```

### Criar pagamento

```json
POST /pagamentos
{
  "estudanteId": "uuid",
  "metodo": "numerario",
  "dataPagamento": "2026-05-30",
  "observacoes": "Pagamento no balcão",
  "itens": [
    {
      "tipo": "propina",
      "referenciaId": "uuid",
      "descricao": "Propina de Novembro",
      "valor": 750
    },
    {
      "tipo": "multa",
      "referenciaId": "uuid",
      "descricao": "Multa por atraso",
      "valor": 50
    }
  ]
}
```

### Itens de pagamento

```txt
inscricao
matricula
cartao
propina
multa
documento
cadeira
```

## Cadeiras

```http
POST   /cadeiras
GET    /cadeiras
GET    /cadeiras/:id
PUT    /cadeiras/:id
PATCH  /cadeiras/:id
DELETE /cadeiras/:id

GET    /cadeiras/:id/estudantes
POST   /cadeiras/:id/estudantes
DELETE /cadeiras/:id/estudantes/:estudanteId

GET    /estudantes/:id/cadeiras
POST   /estudantes/:id/cadeiras
DELETE /estudantes/:id/cadeiras/:atribuicaoId
```

### Filtros

```http
GET /cadeiras?cursoId=&periodoId=&estado=activa&page=1&pageSize=20
```

## Períodos Lectivos

Exemplos: `2026 - 1º semestre`, `2026 - 2º semestre`, `2026 - anual`.

```http
POST   /periodos
GET    /periodos
GET    /periodos/:id
PUT    /periodos/:id
PATCH  /periodos/:id
DELETE /periodos/:id
```

## Turmas

```http
POST   /turmas
GET    /turmas
GET    /turmas/:id
PUT    /turmas/:id
PATCH  /turmas/:id
DELETE /turmas/:id

GET    /turmas/:id/estudantes
POST   /turmas/:id/estudantes
DELETE /turmas/:id/estudantes/:estudanteId
```

### Cadeiras atribuídas à turma por período

Este é o fluxo para dizer que uma turma terá certas cadeiras num determinado período lectivo.

```http
GET    /turmas/:turmaId/periodos/:periodoId/cadeiras
POST   /turmas/:turmaId/periodos/:periodoId/cadeiras
GET    /turmas/:turmaId/periodos/:periodoId/cadeiras/:atribuicaoId
PATCH  /turmas/:turmaId/periodos/:periodoId/cadeiras/:atribuicaoId
DELETE /turmas/:turmaId/periodos/:periodoId/cadeiras/:atribuicaoId
```

### Payload de atribuição

```json
POST /turmas/:turmaId/periodos/:periodoId/cadeiras
{
  "cadeiraId": "uuid",
  "professorId": "uuid",
  "cargaHoraria": 48,
  "diaSemana": "sabado",
  "horaInicio": "08:00",
  "horaFim": "10:00"
}
```

### Atalhos úteis

```http
GET /turmas/:id/cadeiras
GET /turmas/:id/pautas
GET /turmas/:id/notas
```

## Professores

```http
POST   /professores
GET    /professores
GET    /professores/:id
PUT    /professores/:id
PATCH  /professores/:id
DELETE /professores/:id

GET    /professores/:id/cadeiras
GET    /professores/:id/turmas
GET    /professores/:id/pautas
```

## Pautas

```http
POST   /pautas
GET    /pautas
GET    /pautas/:id
PATCH  /pautas/:id
DELETE /pautas/:id

POST   /pautas/:id/publicar
POST   /pautas/:id/fechar
POST   /pautas/:id/reabrir

GET    /turmas/:turmaId/pautas
GET    /turmas/:turmaId/pautas/:pautaId
GET    /cadeiras/:cadeiraId/pautas
```

## Notas

Notas devem ser tratadas como recurso próprio, mas normalmente ligadas a uma pauta.

```http
POST   /notas
GET    /notas
GET    /notas/:id
PUT    /notas/:id
PATCH  /notas/:id
DELETE /notas/:id

GET    /estudantes/:id/notas
GET    /turmas/:id/notas
GET    /cadeiras/:id/notas
GET    /pautas/:id/notas
POST   /pautas/:id/notas
PATCH  /pautas/:id/notas/:notaId
DELETE /pautas/:id/notas/:notaId
```

### Lançamento em massa

```http
POST /pautas/:id/notas/lancamento-em-massa
```

```json
{
  "notas": [
    {
      "estudanteId": "uuid",
      "nota1": 14,
      "nota2": 16,
      "exame": 15,
      "observacao": "Bom aproveitamento"
    }
  ]
}
```

### Filtros

```http
GET /notas?estudanteId=&turmaId=&cadeiraId=&periodoId=&anoLectivoId=
GET /pautas/:id/notas?estado=aprovado
```

## Frequências / Presenças

```http
POST   /frequencias
GET    /frequencias
GET    /frequencias/:id
PATCH  /frequencias/:id
DELETE /frequencias/:id

GET    /estudantes/:id/frequencias
GET    /turmas/:id/frequencias
GET    /cadeiras/:id/frequencias
```

## Relatórios

```http
GET /relatorios/estudantes-inscritos
GET /relatorios/estudantes-activos
GET /relatorios/devedores
GET /relatorios/matriculas
GET /relatorios/pagamentos
GET /relatorios/notas
GET /relatorios/pendencias
```

## Dashboards

Os dashboards devem devolver dados já agregados para evitar muitas chamadas no frontend.

### Dashboard por perfil

```http
GET /dashboards/admin
GET /dashboards/secretaria
GET /dashboards/tesouraria
GET /dashboards/professor
```

### Resposta sugerida

```json
GET /dashboards/secretaria
{
  "data": {
    "cards": [
      {
        "id": "estudantes-activos",
        "label": "Estudantes activos",
        "value": 124,
        "trend": "up",
        "trendLabel": "+8%"
      }
    ],
    "graficos": {
      "matriculasPorMes": [],
      "estadoEstudantes": []
    },
    "listas": {
      "ultimasCandidaturas": [],
      "pendenciasRecentes": []
    }
  }
}
```

### Cards / métricas

```http
GET /dashboards/admin/cards
GET /dashboards/secretaria/cards
GET /dashboards/tesouraria/cards
GET /dashboards/professor/cards
```

### Gráficos

```http
GET /dashboards/admin/graficos
GET /dashboards/secretaria/graficos
GET /dashboards/tesouraria/graficos
GET /dashboards/professor/graficos
```

### Listas recentes

```http
GET /dashboards/admin/recentes
GET /dashboards/secretaria/recentes
GET /dashboards/tesouraria/recentes
GET /dashboards/professor/recentes
```

### Dashboard admin

```http
GET /dashboards/admin?anoLectivoId=&periodoId=
GET /dashboards/admin/cards
GET /dashboards/admin/graficos/matriculas
GET /dashboards/admin/graficos/receitas
GET /dashboards/admin/graficos/estado-estudantes
GET /dashboards/admin/recentes
GET /dashboards/admin/alertas
```

Métricas sugeridas:

```txt
totalEstudantes
estudantesActivos
candidaturasPendentes
matriculasConfirmadas
receitaMensal
totalDividas
pendenciasAbertas
turmasActivas
```

### Dashboard secretaria

```http
GET /dashboards/secretaria?anoLectivoId=&periodoId=
GET /dashboards/secretaria/cards
GET /dashboards/secretaria/graficos/candidaturas
GET /dashboards/secretaria/graficos/matriculas
GET /dashboards/secretaria/recentes/candidaturas
GET /dashboards/secretaria/recentes/matriculas
GET /dashboards/secretaria/pendencias
```

Métricas sugeridas:

```txt
candidaturasPendentes
candidaturasAprovadas
matriculasPorConfirmar
renovacoesPendentes
documentosPendentes
estudantesActivos
```

### Dashboard tesouraria

```http
GET /dashboards/tesouraria?anoLectivoId=&periodoId=
GET /dashboards/tesouraria/cards
GET /dashboards/tesouraria/graficos/receitas
GET /dashboards/tesouraria/graficos/dividas
GET /dashboards/tesouraria/recentes/pagamentos
GET /dashboards/tesouraria/devedores
```

Métricas sugeridas:

```txt
receitaHoje
receitaMensal
pagamentosPendentes
totalDividas
estudantesDevedores
pagamentosAnulados
```

### Dashboard professor

```http
GET /dashboards/professor?anoLectivoId=&periodoId=
GET /dashboards/professor/cards
GET /dashboards/professor/turmas
GET /dashboards/professor/cadeiras
GET /dashboards/professor/graficos/aproveitamento
GET /dashboards/professor/graficos/frequencias
GET /dashboards/professor/recentes/notas
GET /dashboards/professor/pendencias
```

Métricas sugeridas:

```txt
turmasAtribuidas
cadeirasAtribuidas
estudantesLeccionados
pautasPendentes
frequenciaMedia
aproveitamentoMedio
```

### Dashboard do estudante, se existir portal

```http
GET /dashboards/estudante
GET /dashboards/estudante/cards
GET /dashboards/estudante/cadeiras
GET /dashboards/estudante/notas
GET /dashboards/estudante/pagamentos
GET /dashboards/estudante/pendencias
```

### Endpoints agregados reutilizáveis

```http
GET /metricas/estudantes
GET /metricas/candidaturas
GET /metricas/matriculas
GET /metricas/pagamentos
GET /metricas/pendencias
GET /metricas/notas
GET /metricas/frequencias
```

Esses endpoints podem ser usados internamente pelos dashboards ou directamente por ecrãs analíticos.

## Auditoria e Sistema

```http
GET /auditoria
GET /auditoria/:id

GET /sistema/logs
GET /sistema/estado
```
