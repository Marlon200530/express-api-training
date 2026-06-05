# Schema Completo da Base de Dados — SGA-EBA

> **Base de dados:** PostgreSQL 16+
> **Versão do documento:** 1.0
> **Alinhamento:** SRS_SGA-EBA v1.1 + frontend actual em React
> **Moeda:** MT
> **Princípio central:** registos críticos não devem ser apagados fisicamente; devem mudar de estado e manter histórico/auditoria.

---

## 1. Convenções Gerais

- Todas as tabelas usam `uuid` como chave primária.
- Todas as datas com hora usam `timestamptz` para preservar fuso horário.
- Campos monetários usam `numeric(12,2)` e representam valores em `MT`.
- Campos de estado usam enums PostgreSQL quando o domínio é fechado.
- Todas as acções críticas devem gerar um registo funcional em `eventos_dominio` e, quando necessário, um registo técnico em `audit_logs`.
- Não criar tabelas de histórico por entidade por padrão, como `estudante_cadeira_historico`. Esse padrão aumenta a manutenção e duplica dados. Use `eventos_dominio` para a linha do tempo funcional e `audit_logs` para rastreio técnico.
- O estudante não tem login autenticado nesta fase; ele apenas usa o formulário público de inscrição.
- A candidatura/inscrição pública existe antes do estudante. O estudante só nasce após aprovação da candidatura.

---

## 2. Extensões PostgreSQL

```sql
create extension if not exists "pgcrypto";
create extension if not exists "citext";
```

---

## 3. Enums

### 3.1 Acesso e segurança

| Enum | Valores |
|---|---|
| `user_status` | `activo`, `inactivo`, `bloqueado` |
| `role_status` | `activa`, `inactiva` |
| `permission_status` | `activa`, `inactiva` |
| `permission_effect` | `permitir`, `negar` |
| `session_status` | `activa`, `expirada`, `terminada`, `revogada` |

### 3.2 Académico

| Enum | Valores |
|---|---|
| `academic_year_status` | `planeado`, `aberto`, `encerrado`, `cancelado` |
| `academic_period_status` | `planeado`, `aberto`, `encerrado`, `cancelado` |
| `course_status` | `activo`, `inactivo` |
| `subject_status` | `activa`, `inactiva` |
| `class_status` | `activa`, `encerrada`, `cancelada` |
| `regime_status` | `activo`, `inactivo` |
| `open_subject_status` | `planeada`, `aberta`, `a_decorrer`, `concluida`, `cancelada` |
| `grade_sheet_status` | `em_lancamento`, `fechada`, `disponibilizada`, `rectificada`, `arquivada` |
| `teacher_status` | `activo`, `inactivo`, `suspenso` |

### 3.3 Candidaturas, estudantes e documentos

| Enum | Valores |
|---|---|
| `application_status` | `submetida`, `em_analise`, `pendente_correcao`, `aprovada`, `rejeitada`, `cancelada`, `revertida` |
| `application_decision` | `aprovar`, `rejeitar`, `devolver_correcao` |
| `registration_status` | `pendente_pagamento`, `activa`, `cancelada`, `revertida` |
| `student_status` | `pre_inscrito`, `activo`, `nao_matriculado`, `matricula_pendente`, `matriculado`, `regularizado`, `em_divida`, `suspenso`, `interrompido`, `desistente`, `reintegrado`, `reiniciado`, `concluido` |
| `document_status` | `pendente`, `submetido`, `valido`, `invalido`, `substituido`, `dispensado` |
| `document_owner_type` | `candidatura`, `estudante`, `professor` |
| `gender` | `masculino`, `feminino`, `outro`, `nao_informado` |
| `marital_status` | `solteiro`, `casado`, `divorciado`, `viuvo`, `nao_informado` |

### 3.4 Matrículas e cadeiras do estudante

| Enum | Valores |
|---|---|
| `enrollment_type` | `primeira_matricula`, `renovacao`, `reintegracao`, `reinicio` |
| `enrollment_status` | `pendente`, `regularizada`, `bloqueada`, `cancelada`, `revertida` |
| `student_subject_origin` | `regular`, `manual`, `pedido_atraso`, `excepcao_direccao` |
| `student_subject_status` | `pendente_pagamento`, `regularizada`, `activa`, `cancelada`, `concluida`, `revertida` |
| `student_subject_result` | `em_curso`, `aprovado`, `reprovado_nota`, `reprovado_falta`, `cancelado`, `pendente` |
| `backlog_request_status` | `submetido`, `em_analise`, `aprovado`, `rejeitado`, `cancelado`, `revertido` |

### 3.5 Aulas, presenças e notas

| Enum | Valores |
|---|---|
| `lesson_status` | `planeada`, `em_edicao`, `realizada`, `cancelada`, `revertida` |
| `attendance_status` | `nao_marcado`, `presente`, `falta`, `atraso`, `justificado` |
| `assessment_status` | `activa`, `inactiva`, `arquivada` |
| `grade_status` | `pendente`, `lancada`, `alterada`, `revertida` |
| `final_result_status` | `aprovado`, `reprovado`, `reprovado_por_faltas`, `pendente` |

### 3.6 Financeiro, bolsas e reversões

| Enum | Valores |
|---|---|
| `financial_obligation_type` | `inscricao`, `matricula`, `cartao_estudante`, `propina_cadeira`, `multa`, `documento`, `outro` |
| `financial_obligation_status` | `pendente`, `paga`, `vencida`, `multada`, `parcial`, `isenta`, `cancelada`, `revertida` |
| `payment_method` | `numerario`, `pos`, `mpesa`, `emola`, `transferencia`, `deposito`, `outro` |
| `payment_status` | `rascunho`, `confirmado`, `cancelado`, `estornado`, `revertido` |
| `scholarship_type` | `social`, `condicional`, `institucional`, `outro` |
| `scholarship_status` | `rascunho`, `submetida`, `activa`, `parcial`, `suspensa`, `cancelada`, `expirada`, `revertida` |
| `scholarship_benefit_status` | `pendente`, `aplicado`, `cancelado`, `revertido` |
| `scholarship_indicated_type` | `principal`, `reserva` |
| `scholarship_indicated_status` | `activo`, `inactivo`, `desistente`, `removido` |
| `reversal_status` | `pendente`, `executada`, `bloqueada`, `cancelada` |

### 3.7 Sistema

| Enum | Valores |
|---|---|
| `audit_severity` | `baixa`, `media`, `alta`, `critica` |
| `audit_result` | `sucesso`, `falha`, `negado` |
| `system_log_level` | `debug`, `info`, `warning`, `error`, `critical` |
| `system_log_status` | `novo`, `em_analise`, `resolvido`, `ignorado` |

---

## 4. Acesso, Utilizadores e Permissões

### `users`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `nome` | varchar(150) | NOT NULL |
| `email` | citext | NOT NULL, UNIQUE |
| `telefone` | varchar(30) | NULL |
| `password_hash` | text | NOT NULL |
| `estado` | user_status | NOT NULL, default `activo` |
| `ultimo_login_at` | timestamptz | NULL |
| `criado_por` | uuid | FK -> `users.id`, NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(email)`, `(estado)`

### `roles`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `codigo` | varchar(80) | NOT NULL, UNIQUE |
| `nome` | varchar(100) | NOT NULL |
| `descricao` | text | NULL |
| `estado` | role_status | NOT NULL, default `activa` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Seed recomendado:** `admin`, `secretaria`, `tesouraria`, `direccao_geral`, `direccao_pedagogica`, `professor`, `responsavel_bolsas`.

### `permissions`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `codigo` | varchar(140) | NOT NULL, UNIQUE |
| `nome` | varchar(150) | NOT NULL |
| `grupo` | varchar(80) | NOT NULL |
| `descricao` | text | NULL |
| `estado` | permission_status | NOT NULL, default `activa` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Nota:** os códigos devem espelhar o frontend, por exemplo `students.list`, `students.create`, `finance.payments.view`, `access.audit.view`.

### `user_roles`

| Coluna | Tipo | Restrições |
|---|---|---|
| `user_id` | uuid | PK parcial, FK -> `users.id`, NOT NULL |
| `role_id` | uuid | PK parcial, FK -> `roles.id`, NOT NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |

**PK:** `(user_id, role_id)`

### `role_permissions`

| Coluna | Tipo | Restrições |
|---|---|---|
| `role_id` | uuid | PK parcial, FK -> `roles.id`, NOT NULL |
| `permission_id` | uuid | PK parcial, FK -> `permissions.id`, NOT NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |

**PK:** `(role_id, permission_id)`

### `user_permission_overrides`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `user_id` | uuid | FK -> `users.id`, NOT NULL |
| `permission_id` | uuid | FK -> `permissions.id`, NOT NULL |
| `efeito` | permission_effect | NOT NULL |
| `motivo` | text | NULL |
| `atribuido_por` | uuid | FK -> `users.id`, NOT NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |

**Índice único:** `(user_id, permission_id)`

### `user_sessions`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `user_id` | uuid | FK -> `users.id`, NOT NULL |
| `refresh_token_hash` | text | NOT NULL |
| `ip_address` | inet | NULL |
| `user_agent` | text | NULL |
| `estado` | session_status | NOT NULL, default `activa` |
| `expires_at` | timestamptz | NOT NULL |
| `revoked_at` | timestamptz | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(user_id, estado)`, `(expires_at)`

---

## 5. Configurações Institucionais e Académicas

### `institution_settings`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `nome_instituicao` | varchar(180) | NOT NULL |
| `sigla` | varchar(40) | NOT NULL, default `EBA` |
| `nuit` | varchar(30) | NULL |
| `email` | citext | NULL |
| `telefone` | varchar(30) | NULL |
| `endereco` | text | NULL |
| `logo_url` | text | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

### `academic_settings`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `ano_lectivo_activo_id` | uuid | FK -> `anos_lectivos.id`, NULL |
| `taxa_inscricao` | numeric(12,2) | NOT NULL, default `600.00` |
| `taxa_matricula` | numeric(12,2) | NOT NULL, default `600.00` |
| `taxa_cartao_estudante` | numeric(12,2) | NOT NULL, default `400.00` |
| `propina_base` | numeric(12,2) | NOT NULL, default `750.00` |
| `nota_minima_padrao` | numeric(5,2) | NOT NULL, default `10.00` |
| `presenca_minima_padrao` | numeric(5,2) | NOT NULL, default `75.00` |
| `updated_by` | uuid | FK -> `users.id`, NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

---

## 6. Estrutura Académica

### `cursos`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `codigo` | varchar(30) | NOT NULL, UNIQUE |
| `nome` | varchar(150) | NOT NULL |
| `descricao` | text | NULL |
| `duracao_anos` | int | NOT NULL, default `3` |
| `estado` | course_status | NOT NULL, default `activo` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

### `regimes`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `nome` | varchar(80) | NOT NULL, UNIQUE |
| `descricao` | text | NULL |
| `estado` | regime_status | NOT NULL, default `activo` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Seed recomendado:** `Pós-Laboral`, `Sábado`, `Intensivo`.

### `anos_lectivos`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `nome` | varchar(50) | NOT NULL, UNIQUE |
| `data_inicio` | date | NOT NULL |
| `data_fim` | date | NOT NULL |
| `estado` | academic_year_status | NOT NULL, default `planeado` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

### `periodos_lectivos`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `ano_lectivo_id` | uuid | FK -> `anos_lectivos.id`, NOT NULL |
| `nome` | varchar(100) | NOT NULL |
| `ordem` | int | NOT NULL |
| `data_inicio` | date | NOT NULL |
| `data_fim` | date | NOT NULL |
| `estado` | academic_period_status | NOT NULL, default `planeado` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índices únicos:** `(ano_lectivo_id, ordem)`, `(ano_lectivo_id, nome)`

### `cadeiras`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `curso_id` | uuid | FK -> `cursos.id`, NOT NULL |
| `codigo` | varchar(30) | NOT NULL, UNIQUE |
| `nome` | varchar(150) | NOT NULL |
| `descricao` | text | NULL |
| `ano_recomendado` | int | NULL |
| `carga_horaria` | int | NULL |
| `nota_minima` | numeric(5,2) | NOT NULL, default `10.00` |
| `presenca_minima_percentual` | numeric(5,2) | NOT NULL, default `75.00` |
| `estado` | subject_status | NOT NULL, default `activa` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(curso_id)`, `(codigo)`, `(estado)`

### `turmas`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `curso_id` | uuid | FK -> `cursos.id`, NOT NULL |
| `ano_lectivo_id` | uuid | FK -> `anos_lectivos.id`, NOT NULL |
| `regime_id` | uuid | FK -> `regimes.id`, NOT NULL |
| `nome` | varchar(120) | NOT NULL |
| `ano_curricular` | int | NOT NULL |
| `capacidade` | int | NULL |
| `estado` | class_status | NOT NULL, default `activa` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índice único:** `(curso_id, ano_lectivo_id, regime_id, nome)`

### `professores`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `user_id` | uuid | FK -> `users.id`, UNIQUE, NULL |
| `nome_completo` | varchar(180) | NOT NULL |
| `sexo` | gender | NOT NULL, default `nao_informado` |
| `data_nascimento` | date | NULL |
| `tipo_documento` | varchar(80) | NULL |
| `numero_documento` | varchar(80) | NULL |
| `nuit` | varchar(30) | NULL |
| `telefone_principal` | varchar(30) | NULL |
| `telefone_alternativo` | varchar(30) | NULL |
| `email` | citext | NULL |
| `morada` | text | NULL |
| `especialidade` | varchar(150) | NULL |
| `estado` | teacher_status | NOT NULL, default `activo` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(estado)`, `(nome_completo)`, `(email)`

### `professor_documentos`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `professor_id` | uuid | FK -> `professores.id`, NOT NULL |
| `documento_obrigatorio_id` | uuid | FK -> `documentos_obrigatorios.id`, NULL |
| `nome_documento` | varchar(150) | NOT NULL |
| `ficheiro_url` | text | NULL |
| `ficheiro_nome_original` | varchar(255) | NULL |
| `ficheiro_mime_type` | varchar(120) | NULL |
| `ficheiro_tamanho_bytes` | bigint | NULL |
| `estado` | document_status | NOT NULL, default `pendente` |
| `observacoes` | text | NULL |
| `validado_por` | uuid | FK -> `users.id`, NULL |
| `validado_at` | timestamptz | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índice único:** `(professor_id, nome_documento)`

### `cadeiras_abertas`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `turma_id` | uuid | FK -> `turmas.id`, NOT NULL |
| `cadeira_id` | uuid | FK -> `cadeiras.id`, NOT NULL |
| `periodo_lectivo_id` | uuid | FK -> `periodos_lectivos.id`, NOT NULL |
| `professor_id` | uuid | FK -> `professores.id`, NULL |
| `data_inicio` | date | NOT NULL |
| `data_fim` | date | NOT NULL |
| `propina_valor` | numeric(12,2) | NOT NULL |
| `estado` | open_subject_status | NOT NULL, default `planeada` |
| `estado_pauta` | grade_sheet_status | NOT NULL, default `em_lancamento` |
| `pauta_fechada_at` | timestamptz | NULL |
| `pauta_disponibilizada_at` | timestamptz | NULL |
| `pauta_arquivada_at` | timestamptz | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índice único:** `(turma_id, cadeira_id, periodo_lectivo_id)`

---

## 7. Candidaturas, Inscrições Públicas e Documentos

### `documentos_obrigatorios`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `nome` | varchar(150) | NOT NULL |
| `descricao` | text | NULL |
| `owner_type` | document_owner_type | NOT NULL |
| `obrigatorio` | boolean | NOT NULL, default `true` |
| `formatos_permitidos` | text[] | NOT NULL, default `'{pdf,jpg,jpeg,png}'` |
| `tamanho_max_mb` | int | NOT NULL, default `10` |
| `estado` | varchar(20) | NOT NULL, default `activo` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

### `candidaturas`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `numero_pedido` | varchar(40) | NOT NULL, UNIQUE |
| `curso_id` | uuid | FK -> `cursos.id`, NOT NULL |
| `regime_id` | uuid | FK -> `regimes.id`, NULL |
| `nome_completo` | varchar(180) | NOT NULL |
| `data_nascimento` | date | NULL |
| `sexo` | gender | NOT NULL, default `nao_informado` |
| `estado_civil` | marital_status | NOT NULL, default `nao_informado` |
| `nome_conjuge` | varchar(180) | NULL |
| `nacionalidade` | varchar(100) | NULL |
| `tipo_documento` | varchar(80) | NULL |
| `numero_documento` | varchar(80) | NULL |
| `telefone_principal` | varchar(30) | NOT NULL |
| `telefone_alternativo` | varchar(30) | NULL |
| `email` | citext | NULL |
| `morada` | text | NULL |
| `igreja_origem` | varchar(180) | NULL |
| `pastor_responsavel` | varchar(180) | NULL |
| `telefone_pastor` | varchar(30) | NULL |
| `nivel_academico` | varchar(120) | NULL |
| `profissao` | varchar(120) | NULL |
| `experiencia_ministerial` | text | NULL |
| `como_soube` | varchar(150) | NULL |
| `estado` | application_status | NOT NULL, default `submetida` |
| `motivo_pendencia` | text | NULL |
| `motivo_rejeicao` | text | NULL |
| `estudante_id` | uuid | FK -> `estudantes.id`, NULL, UNIQUE |
| `submetida_at` | timestamptz | NOT NULL, default `now()` |
| `analisada_por` | uuid | FK -> `users.id`, NULL |
| `analisada_at` | timestamptz | NULL |
| `aprovada_por` | uuid | FK -> `users.id`, NULL |
| `aprovada_at` | timestamptz | NULL |
| `rejeitada_por` | uuid | FK -> `users.id`, NULL |
| `rejeitada_at` | timestamptz | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(estado)`, `(curso_id)`, `(numero_documento)`, `(telefone_principal)`, `(submetida_at)`

### `candidatura_documentos`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `candidatura_id` | uuid | FK -> `candidaturas.id`, NOT NULL |
| `documento_obrigatorio_id` | uuid | FK -> `documentos_obrigatorios.id`, NULL |
| `nome_documento` | varchar(150) | NOT NULL |
| `ficheiro_url` | text | NOT NULL |
| `ficheiro_nome_original` | varchar(255) | NULL |
| `ficheiro_mime_type` | varchar(120) | NULL |
| `ficheiro_tamanho_bytes` | bigint | NULL |
| `estado` | document_status | NOT NULL, default `submetido` |
| `observacoes` | text | NULL |
| `validado_por` | uuid | FK -> `users.id`, NULL |
| `validado_at` | timestamptz | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índice único:** `(candidatura_id, nome_documento)`

### `inscricoes`

> Registo formal da inscrição inicial depois da candidatura aprovada. A candidatura é o pedido público; a inscrição é o acto administrativo de entrada no curso.

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `candidatura_id` | uuid | FK -> `candidaturas.id`, UNIQUE, NOT NULL |
| `estudante_id` | uuid | FK -> `estudantes.id`, NOT NULL |
| `curso_id` | uuid | FK -> `cursos.id`, NOT NULL |
| `ano_lectivo_id` | uuid | FK -> `anos_lectivos.id`, NOT NULL |
| `estado` | registration_status | NOT NULL, default `pendente_pagamento` |
| `data_inscricao` | date | NOT NULL |
| `observacoes` | text | NULL |
| `criada_por` | uuid | FK -> `users.id`, NULL |
| `criada_at` | timestamptz | NOT NULL, default `now()` |
| `cancelada_por` | uuid | FK -> `users.id`, NULL |
| `cancelada_at` | timestamptz | NULL |
| `motivo_cancelamento` | text | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índice único:** `(estudante_id, curso_id)`
**Índices:** `(estado)`, `(ano_lectivo_id)`, `(data_inscricao)`

---

## 8. Estudantes, Matrículas e Ficha Completa

### `estudantes`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `codigo` | varchar(40) | NOT NULL, UNIQUE |
| `candidatura_id` | uuid | FK -> `candidaturas.id`, NULL, UNIQUE |
| `nome_completo` | varchar(180) | NOT NULL |
| `data_nascimento` | date | NULL |
| `sexo` | gender | NOT NULL, default `nao_informado` |
| `estado_civil` | marital_status | NOT NULL, default `nao_informado` |
| `telefone_principal` | varchar(30) | NULL |
| `telefone_alternativo` | varchar(30) | NULL |
| `email` | citext | NULL |
| `morada` | text | NULL |
| `tipo_documento` | varchar(80) | NULL |
| `numero_documento` | varchar(80) | NULL |
| `nacionalidade` | varchar(100) | NULL |
| `igreja_origem` | varchar(180) | NULL |
| `pastor_responsavel` | varchar(180) | NULL |
| `telefone_pastor` | varchar(30) | NULL |
| `nivel_academico` | varchar(120) | NULL |
| `estado` | student_status | NOT NULL, default `pre_inscrito` |
| `motivo_estado` | text | NULL |
| `data_estado` | date | NULL |
| `data_ultima_frequencia` | date | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(codigo)`, `(nome_completo)`, `(estado)`, `(numero_documento)`

### `estudante_documentos`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `estudante_id` | uuid | FK -> `estudantes.id`, NOT NULL |
| `documento_obrigatorio_id` | uuid | FK -> `documentos_obrigatorios.id`, NULL |
| `nome_documento` | varchar(150) | NOT NULL |
| `ficheiro_url` | text | NULL |
| `estado` | document_status | NOT NULL, default `pendente` |
| `observacoes` | text | NULL |
| `validado_por` | uuid | FK -> `users.id`, NULL |
| `validado_at` | timestamptz | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índice único:** `(estudante_id, nome_documento)`

### `matriculas`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `estudante_id` | uuid | FK -> `estudantes.id`, NOT NULL |
| `curso_id` | uuid | FK -> `cursos.id`, NOT NULL |
| `turma_id` | uuid | FK -> `turmas.id`, NOT NULL |
| `ano_lectivo_id` | uuid | FK -> `anos_lectivos.id`, NOT NULL |
| `tipo` | enrollment_type | NOT NULL |
| `estado` | enrollment_status | NOT NULL, default `pendente` |
| `data_matricula` | date | NOT NULL |
| `motivo_bloqueio` | text | NULL |
| `motivo_cancelamento` | text | NULL |
| `regularizada_por` | uuid | FK -> `users.id`, NULL |
| `regularizada_at` | timestamptz | NULL |
| `bloqueada_por` | uuid | FK -> `users.id`, NULL |
| `bloqueada_at` | timestamptz | NULL |
| `cancelada_por` | uuid | FK -> `users.id`, NULL |
| `cancelada_at` | timestamptz | NULL |
| `observacoes` | text | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índice único:** `(estudante_id, ano_lectivo_id)`

### `estudante_cadeiras`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `estudante_id` | uuid | FK -> `estudantes.id`, NOT NULL |
| `matricula_id` | uuid | FK -> `matriculas.id`, NOT NULL |
| `cadeira_aberta_id` | uuid | FK -> `cadeiras_abertas.id`, NOT NULL |
| `origem` | student_subject_origin | NOT NULL, default `regular` |
| `estado` | student_subject_status | NOT NULL, default `pendente_pagamento` |
| `media_final` | numeric(5,2) | NULL |
| `percentual_presenca` | numeric(5,2) | NULL |
| `resultado` | student_subject_result | NOT NULL, default `em_curso` |
| `alocado_por` | uuid | FK -> `users.id`, NULL |
| `alocado_at` | timestamptz | NOT NULL, default `now()` |
| `regularizada_por` | uuid | FK -> `users.id`, NULL |
| `regularizada_at` | timestamptz | NULL |
| `cancelada_por` | uuid | FK -> `users.id`, NULL |
| `cancelada_at` | timestamptz | NULL |
| `motivo_cancelamento` | text | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índices únicos:** `(matricula_id, cadeira_aberta_id)`, `(estudante_id, cadeira_aberta_id)`

---

## 9. Cadeiras em Atraso e Pedidos

### `pedidos_cadeiras_atraso`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `estudante_id` | uuid | FK -> `estudantes.id`, NOT NULL |
| `matricula_id` | uuid | FK -> `matriculas.id`, NOT NULL |
| `cadeira_id` | uuid | FK -> `cadeiras.id`, NOT NULL |
| `cadeira_aberta_id` | uuid | FK -> `cadeiras_abertas.id`, NULL |
| `motivo` | text | NOT NULL |
| `estado` | backlog_request_status | NOT NULL, default `submetido` |
| `registado_por` | uuid | FK -> `users.id`, NOT NULL |
| `registado_at` | timestamptz | NOT NULL, default `now()` |
| `decidido_por` | uuid | FK -> `users.id`, NULL |
| `decidido_at` | timestamptz | NULL |
| `observacao_decisao` | text | NULL |
| `estudante_cadeira_id` | uuid | FK -> `estudante_cadeiras.id`, NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(estudante_id)`, `(estado)`, `(cadeira_id)`

---

## 10. Aulas, Planos de Aula, Sumários e Presenças

### `planos_aula`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `cadeira_aberta_id` | uuid | FK -> `cadeiras_abertas.id`, NOT NULL |
| `professor_id` | uuid | FK -> `professores.id`, NOT NULL |
| `unidade_tema` | varchar(180) | NOT NULL |
| `semana` | varchar(80) | NULL |
| `titulo` | varchar(180) | NOT NULL |
| `data_prevista` | date | NOT NULL |
| `duracao_minutos` | int | NOT NULL |
| `modalidade` | varchar(80) | NOT NULL, default `Presencial` |
| `objectivo_geral` | text | NULL |
| `objectivos_especificos` | text | NULL |
| `conteudos` | text | NULL |
| `metodologia` | text | NULL |
| `recursos_didacticos` | text | NULL |
| `estado` | lesson_status | NOT NULL, default `planeada` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

### `aulas`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `plano_aula_id` | uuid | FK -> `planos_aula.id`, NULL |
| `cadeira_aberta_id` | uuid | FK -> `cadeiras_abertas.id`, NOT NULL |
| `professor_id` | uuid | FK -> `professores.id`, NOT NULL |
| `data_aula` | date | NOT NULL |
| `hora_inicio` | time | NULL |
| `hora_fim` | time | NULL |
| `duracao_minutos` | int | NULL |
| `sala` | varchar(80) | NULL |
| `modalidade` | varchar(80) | NOT NULL, default `Presencial` |
| `tema` | varchar(180) | NULL |
| `sumario` | text | NULL |
| `observacao_geral` | text | NULL |
| `estado` | lesson_status | NOT NULL, default `em_edicao` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(cadeira_aberta_id, data_aula)`, `(professor_id, data_aula)`

### `presencas`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `aula_id` | uuid | FK -> `aulas.id`, NOT NULL |
| `estudante_cadeira_id` | uuid | FK -> `estudante_cadeiras.id`, NOT NULL |
| `estudante_id` | uuid | FK -> `estudantes.id`, NOT NULL |
| `estado` | attendance_status | NOT NULL, default `nao_marcado` |
| `observacao` | text | NULL |
| `marcado_por` | uuid | FK -> `users.id`, NULL |
| `marcado_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índices únicos:** `(aula_id, estudante_id)`, `(aula_id, estudante_cadeira_id)`

---

## 11. Avaliações, Notas e Pautas

### `avaliacoes`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `cadeira_aberta_id` | uuid | FK -> `cadeiras_abertas.id`, NOT NULL |
| `nome` | varchar(120) | NOT NULL |
| `peso_percentual` | numeric(5,2) | NOT NULL |
| `nota_maxima` | numeric(5,2) | NOT NULL, default `20.00` |
| `data_avaliacao` | date | NULL |
| `ordem` | int | NOT NULL |
| `estado` | assessment_status | NOT NULL, default `activa` |
| `created_by` | uuid | FK -> `users.id`, NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índice único:** `(cadeira_aberta_id, nome)`

### `notas`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `avaliacao_id` | uuid | FK -> `avaliacoes.id`, NOT NULL |
| `estudante_cadeira_id` | uuid | FK -> `estudante_cadeiras.id`, NOT NULL |
| `estudante_id` | uuid | FK -> `estudantes.id`, NOT NULL |
| `valor` | numeric(5,2) | NULL |
| `estado` | grade_status | NOT NULL, default `pendente` |
| `lancada_por` | uuid | FK -> `users.id`, NULL |
| `lancada_at` | timestamptz | NULL |
| `observacao` | text | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índices únicos:** `(avaliacao_id, estudante_id)`, `(avaliacao_id, estudante_cadeira_id)`

### `nota_alteracoes`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `nota_id` | uuid | FK -> `notas.id`, NOT NULL |
| `valor_anterior` | numeric(5,2) | NULL |
| `valor_novo` | numeric(5,2) | NULL |
| `motivo` | text | NOT NULL |
| `alterada_por` | uuid | FK -> `users.id`, NOT NULL |
| `alterada_at` | timestamptz | NOT NULL, default `now()` |

### `pautas`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `cadeira_aberta_id` | uuid | FK -> `cadeiras_abertas.id`, NOT NULL, UNIQUE |
| `estado` | grade_sheet_status | NOT NULL, default `em_lancamento` |
| `media_turma` | numeric(5,2) | NULL |
| `total_estudantes` | int | NOT NULL, default `0` |
| `total_aprovados` | int | NOT NULL, default `0` |
| `total_reprovados` | int | NOT NULL, default `0` |
| `fechada_por` | uuid | FK -> `users.id`, NULL |
| `fechada_at` | timestamptz | NULL |
| `disponibilizada_por` | uuid | FK -> `users.id`, NULL |
| `disponibilizada_at` | timestamptz | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

---

## 12. Financeiro, Pagamentos, Dívidas e Multas

### `regras_multa`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `nome` | varchar(120) | NOT NULL |
| `dias_apos_vencimento` | int | NOT NULL |
| `percentual` | numeric(5,2) | NOT NULL |
| `estado` | varchar(20) | NOT NULL, default `activa` |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

### `obrigacoes_financeiras`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `estudante_id` | uuid | FK -> `estudantes.id`, NOT NULL |
| `ano_lectivo_id` | uuid | FK -> `anos_lectivos.id`, NOT NULL |
| `candidatura_id` | uuid | FK -> `candidaturas.id`, NULL |
| `inscricao_id` | uuid | FK -> `inscricoes.id`, NULL |
| `matricula_id` | uuid | FK -> `matriculas.id`, NULL |
| `estudante_cadeira_id` | uuid | FK -> `estudante_cadeiras.id`, NULL |
| `bolsa_id` | uuid | FK -> `bolsas.id`, NULL |
| `obrigacao_origem_id` | uuid | FK -> `obrigacoes_financeiras.id`, NULL |
| `regra_multa_id` | uuid | FK -> `regras_multa.id`, NULL |
| `tipo` | financial_obligation_type | NOT NULL |
| `descricao` | text | NULL |
| `valor_base` | numeric(12,2) | NOT NULL |
| `valor_desconto` | numeric(12,2) | NOT NULL, default `0.00` |
| `valor_multa` | numeric(12,2) | NOT NULL, default `0.00` |
| `valor_total` | numeric(12,2) | NOT NULL |
| `valor_pago` | numeric(12,2) | NOT NULL, default `0.00` |
| `data_vencimento` | date | NOT NULL |
| `estado` | financial_obligation_status | NOT NULL, default `pendente` |
| `observacoes` | text | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Regra:** pelo menos uma origem deve existir: `candidatura_id`, `inscricao_id`, `matricula_id`, `estudante_cadeira_id` ou `obrigacao_origem_id`.

### `pagamentos`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `estudante_id` | uuid | FK -> `estudantes.id`, NOT NULL |
| `numero_recibo` | varchar(100) | NOT NULL, UNIQUE |
| `metodo` | payment_method | NOT NULL |
| `valor_total` | numeric(12,2) | NOT NULL |
| `data_pagamento` | date | NOT NULL |
| `referencia_externa` | varchar(120) | NULL |
| `notas` | text | NULL |
| `estado` | payment_status | NOT NULL, default `confirmado` |
| `confirmado_por` | uuid | FK -> `users.id`, NULL |
| `confirmado_at` | timestamptz | NULL |
| `cancelado_por` | uuid | FK -> `users.id`, NULL |
| `cancelado_at` | timestamptz | NULL |
| `motivo_cancelamento` | text | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

### `pagamento_itens`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `pagamento_id` | uuid | FK -> `pagamentos.id`, NOT NULL |
| `obrigacao_financeira_id` | uuid | FK -> `obrigacoes_financeiras.id`, NOT NULL |
| `descricao` | text | NULL |
| `valor_pago` | numeric(12,2) | NOT NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |

**Índice único:** `(pagamento_id, obrigacao_financeira_id)`

---

## 13. Bolsas de Estudo

> A bolsa é um benefício financeiro aplicado ao estudante beneficiário. Para bolsa condicional, o benefício depende de estudantes indicados. O sistema deve separar claramente: beneficiário, originador, principais, reservas, benefícios aplicados e eventos históricos.

### Regras principais

1. O `beneficiario_id` é o estudante que recebe o benefício financeiro.
2. Em bolsa condicional, o `originador_id` é o estudante que trouxe/indicou os estudantes. Normalmente é igual ao beneficiário, mas pode ser diferente quando a Direcção aprovar uma bolsa adicional para terceiro.
3. Bolsa condicional completa exige 6 estudantes principais activos.
4. Reservas não substituem automaticamente estudantes principais desistentes.
5. Se o beneficiário da bolsa desistir definitivamente, a bolsa deve ser cancelada.
6. Nenhuma bolsa cobre cadeira repetida por reprovação.
7. Toda mudança relevante deve gerar `eventos_dominio`.

### Cálculo recomendado para bolsa condicional

| Principais activos | Estado calculado | Percentual pago pelo beneficiário | Percentual coberto pela bolsa |
|---:|---|---:|---:|
| 6 ou mais | `activa` | 0% | 100% |
| 5 | `parcial` | 25% | 75% |
| 4 | `parcial` | 50% | 50% |
| 3 | `parcial` | 75% | 25% |
| 2 ou menos | `suspensa` ou `cancelada`, conforme decisão | 100% | 0% |

### `bolsas`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `beneficiario_id` | uuid | FK -> `estudantes.id`, NOT NULL |
| `originador_id` | uuid | FK -> `estudantes.id`, NULL. Usado principalmente em bolsa condicional |
| `tipo` | scholarship_type | NOT NULL |
| `percentual_cobertura_base` | numeric(5,2) | NOT NULL, default `100.00` |
| `percentual_cobertura_actual` | numeric(5,2) | NOT NULL, default `0.00` |
| `percentual_pagamento_actual` | numeric(5,2) | NOT NULL, default `100.00` |
| `principais_activos_count` | int | NOT NULL, default `0` |
| `principais_minimos` | int | NOT NULL, default `6` |
| `data_inicio` | date | NOT NULL |
| `data_fim` | date | NULL |
| `estado` | scholarship_status | NOT NULL, default `rascunho` |
| `motivo` | text | NULL |
| `ultima_recalculo_at` | timestamptz | NULL |
| `aprovada_por` | uuid | FK -> `users.id`, NULL |
| `aprovada_at` | timestamptz | NULL |
| `suspensa_por` | uuid | FK -> `users.id`, NULL |
| `suspensa_at` | timestamptz | NULL |
| `cancelada_por` | uuid | FK -> `users.id`, NULL |
| `cancelada_at` | timestamptz | NULL |
| `motivo_cancelamento` | text | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(beneficiario_id, estado)`, `(originador_id)`, `(tipo, estado)`, `(data_inicio, data_fim)`

**Nota de arquitectura:** os campos `percentual_cobertura_actual`, `percentual_pagamento_actual` e `principais_activos_count` são redundância controlada para performance. O valor pode ser recalculado a partir de `bolsa_condicional_indicados`, mas fica gravado para consultas rápidas em financeiro e relatórios.

### `bolsa_beneficios`

> Guarda onde a bolsa foi realmente aplicada. Isto evita perder histórico quando a bolsa muda depois.

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `bolsa_id` | uuid | FK -> `bolsas.id`, NOT NULL |
| `obrigacao_financeira_id` | uuid | FK -> `obrigacoes_financeiras.id`, NOT NULL |
| `estudante_cadeira_id` | uuid | FK -> `estudante_cadeiras.id`, NULL |
| `valor_original` | numeric(12,2) | NOT NULL |
| `percentual_cobertura_aplicado` | numeric(5,2) | NOT NULL |
| `valor_coberto` | numeric(12,2) | NOT NULL |
| `valor_a_pagar` | numeric(12,2) | NOT NULL |
| `estado` | scholarship_benefit_status | NOT NULL, default `pendente` |
| `motivo` | text | NULL |
| `aplicado_por` | uuid | FK -> `users.id`, NULL |
| `aplicado_at` | timestamptz | NULL |
| `cancelado_por` | uuid | FK -> `users.id`, NULL |
| `cancelado_at` | timestamptz | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |

**Índice único:** `(bolsa_id, obrigacao_financeira_id)`
**Índices:** `(obrigacao_financeira_id)`, `(estado)`

**Regra:** se a cadeira associada à obrigação for repetição por reprovação, não criar benefício. A obrigação deve ficar integralmente a cargo do estudante.

### `bolsa_condicional_indicados`

> Guarda estudantes indicados para justificar a bolsa condicional. Principais contam para o cálculo; reservas ficam registados, mas não substituem principais automaticamente.

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `bolsa_id` | uuid | FK -> `bolsas.id`, NOT NULL |
| `estudante_indicado_id` | uuid | FK -> `estudantes.id`, NOT NULL |
| `tipo` | scholarship_indicated_type | NOT NULL |
| `estado` | scholarship_indicated_status | NOT NULL, default `activo` |
| `activo_para_calculo` | boolean | NOT NULL, default `true` |
| `ordem` | int | NULL |
| `promovido_de_reserva` | boolean | NOT NULL, default `false` |
| `promovido_por` | uuid | FK -> `users.id`, NULL |
| `promovido_at` | timestamptz | NULL |
| `motivo_promocao` | text | NULL |
| `observacao` | text | NULL |
| `associado_por` | uuid | FK -> `users.id`, NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |
| `updated_at` | timestamptz | NOT NULL, default `now()` |

**Índice único:** `(bolsa_id, estudante_indicado_id)`
**Índices:** `(bolsa_id, tipo, estado)`, `(estudante_indicado_id)`

**Regra:** quando um principal desistir, o sistema recalcula a bolsa com menos um principal activo. Um reserva só passa a principal por decisão manual da Direcção, preenchendo `promovido_de_reserva`, `promovido_por`, `promovido_at` e `motivo_promocao`.

### Eventos obrigatórios de bolsa

Toda alteração relevante deve gravar `eventos_dominio` com `modulo = bolsas`.

| Evento | Quando gravar |
|---|---|
| `bolsa_criada` | bolsa registada |
| `bolsa_aprovada` | bolsa passa a poder afectar obrigações |
| `bolsa_recalculada` | número de principais activos mudou |
| `bolsa_suspensa` | situação temporária ou pendente de decisão |
| `bolsa_cancelada` | beneficiário desistiu ou Direcção cancelou |
| `bolsa_beneficio_aplicado` | benefício aplicado a uma obrigação financeira |
| `bolsa_beneficio_cancelado` | benefício removido/revertido |
| `bolsa_indicado_adicionado` | principal ou reserva associado |
| `bolsa_reserva_promovido` | reserva convertido manualmente em principal |

### Regras funcionais de bolsa condicional

- `RF-BOL-001`: registar bolsa condicional com beneficiário, originador, principais, reservas, percentuais e responsável.
- `RF-BOL-002`: associar estudantes principais à bolsa.
- `RF-BOL-003`: associar estudantes reserva sem substituição automática.
- `RF-BOL-004`: recalcular bolsa quando principal desistir, ficar inactivo ou deixar de cumprir critérios.
- `RF-BOL-005`: cancelar bolsa quando beneficiário desistir definitivamente.
- `RF-BOL-006`: suspender bolsa por situação pendente de decisão.
- `RF-BOL-007`: impedir bolsa sobre cadeira reprovada/repetida.
- `RF-BOL-008`: guardar histórico completo em `eventos_dominio`.

### Regra de negócio final

A bolsa condicional é concedida a um estudante beneficiário quando este, ou um originador aprovado pela Direcção, indica estudantes para a EBA. Para ter bolsa completa, a bolsa deve possuir 6 estudantes principais activos. Se o número de principais activos reduzir, a bolsa deve ser recalculada: 5 principais activos geram pagamento de 25%, 4 geram pagamento de 50%, 3 geram pagamento de 75%, e 2 ou menos fazem o beneficiário perder ou suspender a bolsa conforme decisão da escola.

Estudantes reserva podem ser registados quando houver indicados acima do mínimo exigido, mas não substituem automaticamente estudantes principais desistentes. Qualquer alteração da composição da bolsa depende de aprovação da Direcção e deve ficar registada em eventos de domínio.

Se o beneficiário da bolsa desistir definitivamente da escola, a bolsa deve ser cancelada. A bolsa cancelada não pode ser transferida automaticamente para outro estudante. Nenhuma bolsa cobre cadeira reprovada; quando o estudante bolseiro repetir uma cadeira por reprovação, a obrigação financeira deve ser integral.

---

## 14. Auditoria, Eventos de Domínio e Reversões

> Esta é a parte mais sensível da arquitectura. Para manter a base simples e performática, não usamos uma tabela de histórico para cada entidade. Em vez disso:
>
> - `eventos_dominio` guarda acontecimentos funcionais que aparecem no histórico do estudante e relatórios.
> - `audit_logs` guarda rastreio técnico e de segurança: quem fez, de onde veio, se falhou ou teve acesso negado.
> - `reversoes` guarda processos de reversão, porque reversão é uma acção de negócio com motivo, impacto e permissões.
> - `system_logs` guarda logs operacionais do próprio sistema.

### Quando usar cada tabela

| Necessidade | Tabela |
|---|---|
| Mostrar histórico do estudante | `eventos_dominio` |
| Saber quem alterou uma matrícula/cadeira/pagamento | `eventos_dominio` + `audit_logs` |
| Rastrear login, permissão negada, erro de API, origem/IP | `audit_logs` |
| Reverter pagamento, matrícula, inscrição, cadeira ou obrigação | `reversoes` |
| Mostrar logs internos do sistema | `system_logs` |
| Alteração de nota com valor anterior e novo | `nota_alteracoes`, além de `eventos_dominio` |

### Por que não manter `estudante_cadeira_historico`?

Uma tabela como `estudante_cadeira_historico` só guardaria mudanças de estado da cadeira do estudante. O problema é que o mesmo padrão teria de ser repetido para candidatura, inscrição, matrícula, pagamento, obrigação, documento e bolsa. Isso cria muitas tabelas pequenas, queries mais difíceis e mais pontos para o backend esquecer de gravar histórico.

A alternativa mais simples e controlável é gravar eventos funcionais centralizados em `eventos_dominio`, com `entidade`, `entidade_id`, `estado_anterior`, `estado_novo`, `motivo` e `actor_id`. Assim a ficha do estudante consegue montar uma linha do tempo única sem juntar dez tabelas de histórico.

### `eventos_dominio`

> Eventos de negócio relevantes. Esta tabela alimenta a linha do tempo do estudante, relatórios de reversões e histórico administrativo.

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `estudante_id` | uuid | FK -> `estudantes.id`, NULL |
| `modulo` | varchar(80) | NOT NULL. Ex: `candidaturas`, `matriculas`, `financeiro`, `avaliacao` |
| `tipo_evento` | varchar(120) | NOT NULL. Ex: `matricula_regularizada`, `pagamento_confirmado` |
| `titulo` | varchar(180) | NOT NULL |
| `descricao` | text | NULL |
| `entidade` | varchar(120) | NOT NULL |
| `entidade_id` | uuid | NOT NULL |
| `estado_anterior` | varchar(80) | NULL |
| `estado_novo` | varchar(80) | NULL |
| `motivo` | text | NULL |
| `dados_resumo` | jsonb | NULL. Apenas dados úteis para UI, nunca payload gigante |
| `actor_id` | uuid | FK -> `users.id`, NULL |
| `ocorrido_at` | timestamptz | NOT NULL, default `now()` |
| `created_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(estudante_id, ocorrido_at desc)`, `(entidade, entidade_id)`, `(modulo, tipo_evento)`, `(actor_id, ocorrido_at desc)`

**Exemplos de `tipo_evento`:**

| Tipo | Quando gravar |
|---|---|
| `candidatura_submetida` | candidato envia inscrição pública |
| `candidatura_aprovada` | Secretaria aprova candidatura |
| `estudante_criado` | estudante nasce a partir da candidatura |
| `inscricao_activada` | inscrição inicial fica activa |
| `matricula_criada` | matrícula anual criada |
| `matricula_regularizada` | pagamento/isenção regulariza matrícula |
| `cadeira_alocada` | estudante é associado a cadeira aberta |
| `cadeira_removida` | alocação é cancelada ou revertida |
| `pagamento_confirmado` | pagamento manual confirmado |
| `pagamento_revertido` | pagamento é estornado/revertido |
| `nota_alterada` | nota é alterada com motivo |
| `bolsa_aprovada` | bolsa começa a impactar obrigações |
| `reversao_executada` | reversão crítica concluída |

### `audit_logs`

> Trilha técnica de auditoria. Deve ser leve, append-only e consultável por administradores. Não substitui eventos de domínio.

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `request_id` | varchar(80) | NULL, usado para correlacionar API/logs |
| `actor_id` | uuid | FK -> `users.id`, NULL |
| `accao` | varchar(140) | NOT NULL. Ex: `students.create`, `payments.confirm` |
| `modulo` | varchar(80) | NOT NULL |
| `entidade` | varchar(120) | NULL |
| `entidade_id` | uuid | NULL |
| `resultado` | audit_result | NOT NULL, default `sucesso` |
| `severidade` | audit_severity | NOT NULL, default `media` |
| `ip_address` | inet | NULL |
| `user_agent` | text | NULL |
| `metadata` | jsonb | NULL, payload reduzido e sanitizado |
| `created_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(actor_id, created_at desc)`, `(modulo, created_at desc)`, `(entidade, entidade_id)`, `(resultado, created_at desc)`, `(request_id)`

**Política de payload:** `metadata` não deve guardar documentos, ficheiros, passwords, tokens ou payloads enormes. Para mudanças de estado, preferir `eventos_dominio`.

### `reversoes`

> Reversão é uma operação de negócio, não apenas auditoria. Por isso tem tabela própria. Ela permite validar impacto, bloquear reversões indevidas e apresentar relatório de reversões.

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `entidade` | varchar(120) | NOT NULL |
| `entidade_id` | uuid | NOT NULL |
| `tipo_actividade` | varchar(120) | NOT NULL. Ex: `pagamento`, `matricula`, `cadeira`, `inscricao` |
| `motivo` | text | NOT NULL |
| `impacto` | jsonb | NULL. Lista resumida de entidades afectadas |
| `estado_anterior` | varchar(80) | NULL |
| `estado_novo` | varchar(80) | NULL |
| `estado` | reversal_status | NOT NULL, default `executada` |
| `solicitada_por` | uuid | FK -> `users.id`, NOT NULL |
| `executada_por` | uuid | FK -> `users.id`, NULL |
| `evento_dominio_id` | uuid | FK -> `eventos_dominio.id`, NULL |
| `audit_log_id` | uuid | FK -> `audit_logs.id`, NULL |
| `executada_at` | timestamptz | NULL |
| `bloqueio_motivo` | text | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(entidade, entidade_id)`, `(tipo_actividade, created_at desc)`, `(solicitada_por, created_at desc)`, `(estado, created_at desc)`

### `system_logs`

> Logs do próprio sistema. Útil para a tela de logs, suporte técnico e diagnóstico.

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | uuid | PK, default `gen_random_uuid()` |
| `level` | system_log_level | NOT NULL |
| `origem` | varchar(120) | NOT NULL |
| `mensagem` | text | NOT NULL |
| `contexto` | jsonb | NULL |
| `status` | system_log_status | NOT NULL, default `novo` |
| `resolvido_por` | uuid | FK -> `users.id`, NULL |
| `resolvido_at` | timestamptz | NULL |
| `created_at` | timestamptz | NOT NULL, default `now()` |

**Índices:** `(level, created_at desc)`, `(origem, created_at desc)`, `(status, created_at desc)`

---

## 16. Relatórios e Views Recomendadas

Estas views não substituem tabelas, mas alinham directamente com as telas do frontend.

### `vw_relatorio_inscritos`

Campos recomendados: `estudante_id`, `codigo`, `nome_completo`, `curso`, `turma`, `regime`, `data_inscricao`, `estado`, `documentos_estado`, `pagamento_estado`.

### `vw_relatorio_activos`

Campos recomendados: `estudante_id`, `codigo`, `nome_completo`, `curso`, `turma`, `ano_lectivo`, `situacao_financeira`, `total_cadeiras`, `media_actual`, `presenca_media`.

### `vw_relatorio_pendencias`

Campos recomendados: `estudante_id`, `codigo`, `nome_completo`, `tipo_pendencia`, `motivo`, `responsavel`, `prioridade`, `created_at`.

### `vw_estudante_timeline`

Campos recomendados: `estudante_id`, `tipo_evento`, `titulo`, `descricao`, `entidade`, `entidade_id`, `estado_anterior`, `estado_novo`, `motivo`, `responsavel`, `ocorrido_at`.

---

## 17. Alinhamento com o Frontend Actual

| Área do frontend | Tabelas principais |
|---|---|
| `/inscricao` | `candidaturas`, `candidatura_documentos`, `documentos_obrigatorios` |
| Aprovação de inscrição | `candidaturas`, `inscricoes`, `estudantes`, `obrigacoes_financeiras` |
| Estudantes / ficha | `estudantes`, `matriculas`, `estudante_cadeiras`, `estudante_documentos`, `eventos_dominio`, view `vw_estudante_timeline` |
| Documentos | `documentos_obrigatorios`, `candidatura_documentos`, `estudante_documentos` |
| Matrículas | `matriculas`, `eventos_dominio`, `obrigacoes_financeiras` |
| Cadeiras abertas | `cadeiras`, `turmas`, `periodos_lectivos`, `cadeiras_abertas` |
| Professores | `professores`, `professor_documentos`, `cadeiras_abertas`, `documentos_obrigatorios` |
| Plano de aulas | `planos_aula`, `aulas` |
| Frequências | `aulas`, `presencas`, `estudante_cadeiras` |
| Lançamento de notas | `avaliacoes`, `notas`, `nota_alteracoes`, `pautas` |
| Pagamentos | `obrigacoes_financeiras`, `pagamentos`, `pagamento_itens` |
| Devedores | `obrigacoes_financeiras`, `regras_multa`, `pagamentos` |
| Bolsas | `bolsas`, `bolsa_beneficios`, `bolsa_condicional_indicados` |
| Auditoria | `audit_logs`, `eventos_dominio`, `reversoes` |
| Logs do sistema | `system_logs` |
| Relatórios | views `vw_*` acima |

---

## 18. Regras Críticas de Integridade

1. Uma candidatura aprovada deve gerar exactamente uma inscrição formal e exactamente um estudante.
2. Um estudante não pode ter dois códigos iguais.
3. Uma matrícula é única por estudante e ano lectivo.
4. Uma cadeira aberta é única por turma, cadeira e período.
5. Uma alocação em cadeira é única por estudante e cadeira aberta.
6. Cadeira em atraso só deve ser alocada por `pedidos_cadeiras_atraso` aprovado.
7. Pagamentos confirmados não devem ser apagados; devem ser cancelados, estornados ou revertidos.
8. Toda reversão exige motivo e utilizador responsável.
9. Alterações de nota exigem motivo e histórico.
10. Bolsas só afectam obrigações após aprovação.
11. Bolsa não cobre automaticamente repetição de cadeira reprovada sem autorização especial.
12. O professor só pode operar cadeiras abertas onde é `professor_id`.
13. Todas as operações críticas devem gravar `eventos_dominio`; quando houver contexto técnico, segurança ou erro, também devem gravar `audit_logs`.

---

## 19. Endpoints Naturais para Integração API

- `GET /candidaturas`
- `POST /candidaturas`
- `PATCH /candidaturas/:id/analisar`
- `PATCH /candidaturas/:id/aprovar`
- `PATCH /candidaturas/:id/rejeitar`
- `GET /inscricoes`
- `GET /estudantes`
- `GET /estudantes/:id/ficha`
- `POST /matriculas`
- `POST /cadeiras-abertas`
- `POST /estudantes/:id/cadeiras`
- `POST /pedidos-cadeiras-atraso`
- `POST /pagamentos`
- `POST /reversoes`
- `GET /relatorios/inscritos`
- `GET /relatorios/activos`
- `GET /relatorios/pendencias`
- `GET /audit-logs`
- `GET /eventos-dominio`
- `GET /system-logs`
