import { sql } from 'drizzle-orm';
import {
  bigint,
  boolean,
  check,
  customType,
  date,
  index,
  inet,
  integer,
  jsonb,
  numeric,
  pgTable,
  primaryKey,
  text,
  time,
  timestamp,
  uniqueIndex,
  uuid,
  varchar
} from 'drizzle-orm/pg-core';
import type { AnyPgColumn } from 'drizzle-orm/pg-core';

import {
  academicPeriodStatusEnum,
  academicYearStatusEnum,
  applicationStatusEnum,
  assessmentStatusEnum,
  attendanceStatusEnum,
  auditResultEnum,
  auditSeverityEnum,
  backlogRequestStatusEnum,
  classStatusEnum,
  courseStatusEnum,
  documentOwnerTypeEnum,
  documentStatusEnum,
  enrollmentStatusEnum,
  enrollmentTypeEnum,
  financialObligationStatusEnum,
  financialObligationTypeEnum,
  genderEnum,
  gradeSheetStatusEnum,
  gradeStatusEnum,
  lessonStatusEnum,
  maritalStatusEnum,
  openSubjectStatusEnum,
  paymentMethodEnum,
  paymentStatusEnum,
  permissionEffectEnum,
  permissionStatusEnum,
  regimeStatusEnum,
  registrationStatusEnum,
  reversalStatusEnum,
  roleStatusEnum,
  sessionStatusEnum,
  scholarshipBenefitStatusEnum,
  scholarshipIndicatedStatusEnum,
  scholarshipIndicatedTypeEnum,
  scholarshipStatusEnum,
  scholarshipTypeEnum,
  studentStatusEnum,
  studentSubjectOriginEnum,
  studentSubjectResultEnum,
  studentSubjectStatusEnum,
  subjectStatusEnum,
  systemLogLevelEnum,
  systemLogStatusEnum,
  teacherStatusEnum,
  userStatusEnum
} from './enums';

const citext = customType<{ data: string; driverData: string }>({
  dataType() {
    return 'citext';
  }
});

const id = () => uuid('id').defaultRandom().primaryKey();
const createdAt = () => timestamp('created_at', { withTimezone: true }).defaultNow().notNull();
const updatedAt = () => timestamp('updated_at', { withTimezone: true }).defaultNow().notNull();
const money = (name: string) => numeric(name, { precision: 12, scale: 2 });
const percentage = (name: string) => numeric(name, { precision: 5, scale: 2 });

export const users = pgTable(
  'users',
  {
    id: id(),
    name: varchar('nome', { length: 150 }).notNull(),
    email: citext('email').notNull().unique(),
    telefone: varchar('telefone', { length: 30 }),
    passwordHash: text('password_hash').notNull(),
    estado: userStatusEnum('estado').default('activo').notNull(),
    ultimoLoginAt: timestamp('ultimo_login_at', { withTimezone: true }),
    criadoPor: uuid('criado_por').references((): AnyPgColumn => users.id),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [index('users_estado_idx').on(table.estado)]
);

export const roles = pgTable('roles', {
  id: id(),
  codigo: varchar('codigo', { length: 80 }).notNull().unique(),
  nome: varchar('nome', { length: 100 }).notNull(),
  descricao: text('descricao'),
  estado: roleStatusEnum('estado').default('activa').notNull(),
  createdAt: createdAt(),
  updatedAt: updatedAt()
});



export const permissions = pgTable('permissions', {
  id: id(),
  codigo: varchar('codigo', { length: 140 }).notNull().unique(),
  nome: varchar('nome', { length: 150 }).notNull(),
  grupo: varchar('grupo', { length: 80 }).notNull(),
  descricao: text('descricao'),
  estado: permissionStatusEnum('estado').default('activa').notNull(),
  createdAt: createdAt(),
  updatedAt: updatedAt()
});


export const userRoles = pgTable(
  'user_roles',
  {
    userId: uuid('user_id')
      .references(() => users.id)
      .notNull(),
    roleId: uuid('role_id')
      .references(() => roles.id)
      .notNull(),
    createdAt: createdAt()
  },
  (table) => [primaryKey({ columns: [table.userId, table.roleId] })]
);

export const rolePermissions = pgTable(
  'role_permissions',
  {
    roleId: uuid('role_id')
      .references(() => roles.id)
      .notNull(),
    permissionId: uuid('permission_id')
      .references(() => permissions.id)
      .notNull(),
    createdAt: createdAt()
  },
  (table) => [primaryKey({ columns: [table.roleId, table.permissionId] })]
);

export const userPermissionOverrides = pgTable(
  'user_permission_overrides',
  {
    id: id(),
    userId: uuid('user_id')
      .references(() => users.id)
      .notNull(),
    permissionId: uuid('permission_id')
      .references(() => permissions.id)
      .notNull(),
    efeito: permissionEffectEnum('efeito').notNull(),
    motivo: text('motivo'),
    atribuidoPor: uuid('atribuido_por')
      .references(() => users.id)
      .notNull(),
    createdAt: createdAt()
  },
  (table) => [
    uniqueIndex('user_permission_overrides_user_permission_uidx').on(
      table.userId,
      table.permissionId
    )
  ]
);

export const userSessions = pgTable(
  'user_sessions',
  {
    id: id(),
    userId: uuid('user_id')
      .references(() => users.id)
      .notNull(),
    refreshTokenHash: text('refresh_token_hash').notNull(),
    ipAddress: inet('ip_address'),
    userAgent: text('user_agent'),
    estado: sessionStatusEnum('estado').default('activa').notNull(),
    expiresAt: timestamp('expires_at', { withTimezone: true }).notNull(),
    revokedAt: timestamp('revoked_at', { withTimezone: true }),
    createdAt: createdAt()
  },
  (table) => [
    index('user_sessions_user_estado_idx').on(table.userId, table.estado),
    index('user_sessions_expires_at_idx').on(table.expiresAt)
  ]
);

export const institutionSettings = pgTable('institution_settings', {
  id: id(),
  nomeInstituicao: varchar('nome_instituicao', { length: 180 }).notNull(),
  sigla: varchar('sigla', { length: 40 }).default('EBA').notNull(),
  nuit: varchar('nuit', { length: 30 }),
  email: citext('email'),
  telefone: varchar('telefone', { length: 30 }),
  endereco: text('endereco'),
  logoUrl: text('logo_url'),
  createdAt: createdAt(),
  updatedAt: updatedAt()
});

export const academicSettings = pgTable('academic_settings', {
  id: id(),
  anoLectivoActivoId: uuid('ano_lectivo_activo_id').references((): AnyPgColumn => anosLectivos.id),
  taxaInscricao: money('taxa_inscricao').default('600.00').notNull(),
  taxaMatricula: money('taxa_matricula').default('600.00').notNull(),
  taxaCartaoEstudante: money('taxa_cartao_estudante').default('400.00').notNull(),
  propinaBase: money('propina_base').default('750.00').notNull(),
  notaMinimaPadrao: percentage('nota_minima_padrao').default('10.00').notNull(),
  presencaMinimaPadrao: percentage('presenca_minima_padrao').default('75.00').notNull(),
  updatedBy: uuid('updated_by').references(() => users.id),
  createdAt: createdAt(),
  updatedAt: updatedAt()
});

export const cursos = pgTable('cursos', {
  id: id(),
  codigo: varchar('codigo', { length: 30 }).notNull().unique(),
  nome: varchar('nome', { length: 150 }).notNull(),
  descricao: text('descricao'),
  duracaoAnos: integer('duracao_anos').default(3).notNull(),
  estado: courseStatusEnum('estado').default('activo').notNull(),
  createdAt: createdAt(),
  updatedAt: updatedAt()
});

export const regimes = pgTable('regimes', {
  id: id(),
  nome: varchar('nome', { length: 80 }).notNull().unique(),
  descricao: text('descricao'),
  estado: regimeStatusEnum('estado').default('activo').notNull(),
  createdAt: createdAt(),
  updatedAt: updatedAt()
});

export const anosLectivos = pgTable('anos_lectivos', {
  id: id(),
  nome: varchar('nome', { length: 50 }).notNull().unique(),
  dataInicio: date('data_inicio').notNull(),
  dataFim: date('data_fim').notNull(),
  estado: academicYearStatusEnum('estado').default('planeado').notNull(),
  createdAt: createdAt(),
  updatedAt: updatedAt()
});

export const periodosLectivos = pgTable(
  'periodos_lectivos',
  {
    id: id(),
    anoLectivoId: uuid('ano_lectivo_id')
      .references(() => anosLectivos.id)
      .notNull(),
    nome: varchar('nome', { length: 100 }).notNull(),
    ordem: integer('ordem').notNull(),
    dataInicio: date('data_inicio').notNull(),
    dataFim: date('data_fim').notNull(),
    estado: academicPeriodStatusEnum('estado').default('planeado').notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    uniqueIndex('periodos_lectivos_ano_ordem_uidx').on(table.anoLectivoId, table.ordem),
    uniqueIndex('periodos_lectivos_ano_nome_uidx').on(table.anoLectivoId, table.nome)
  ]
);

export const cadeiras = pgTable(
  'cadeiras',
  {
    id: id(),
    cursoId: uuid('curso_id')
      .references(() => cursos.id)
      .notNull(),
    codigo: varchar('codigo', { length: 30 }).notNull().unique(),
    nome: varchar('nome', { length: 150 }).notNull(),
    descricao: text('descricao'),
    anoCurricular: integer('ano_curricular').notNull(),
    cargaHoraria: integer('carga_horaria'),
    precoBase: money('preco_base').notNull(),
    notaMinima: percentage('nota_minima').default('10.00').notNull(),
    presencaMinimaPercentual: percentage('presenca_minima_percentual').default('75.00').notNull(),
    estado: subjectStatusEnum('estado').default('activa').notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    index('cadeiras_curso_idx').on(table.cursoId),
    index('cadeiras_estado_idx').on(table.estado)
  ]
);

export const turmas = pgTable(
  'turmas',
  {
    id: id(),
    cursoId: uuid('curso_id')
      .references(() => cursos.id)
      .notNull(),
    anoLectivoId: uuid('ano_lectivo_id')
      .references(() => anosLectivos.id)
      .notNull(),
    regimeId: uuid('regime_id')
      .references(() => regimes.id)
      .notNull(),
    nome: varchar('nome', { length: 120 }).notNull(),
    anoCurricular: integer('ano_curricular').notNull(),
    capacidade: integer('capacidade').notNull(),
    horaInicio: time('hora_inicio').notNull(),
    horaFim: time('hora_fim').notNull(),
    estado: classStatusEnum('estado').default('por_iniciar').notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    uniqueIndex('turmas_curso_ano_regime_curricular_nome_uidx').on(
      table.cursoId,
      table.anoLectivoId,
      table.regimeId,
      table.anoCurricular,
      table.nome
    ),
    check('turmas_capacidade_positive_check', sql`${table.capacidade} > 0`)
  ]
);

export const professores = pgTable(
  'professores',
  {
    id: id(),
    userId: uuid('user_id')
      .references(() => users.id)
      .unique(),
    nomeCompleto: varchar('nome_completo', { length: 180 }).notNull(),
    sexo: genderEnum('sexo').default('nao_informado').notNull(),
    dataNascimento: date('data_nascimento'),
    tipoDocumento: varchar('tipo_documento', { length: 80 }),
    numeroDocumento: varchar('numero_documento', { length: 80 }),
    nuit: varchar('nuit', { length: 30 }),
    telefonePrincipal: varchar('telefone_principal', { length: 30 }),
    telefoneAlternativo: varchar('telefone_alternativo', { length: 30 }),
    email: citext('email'),
    morada: text('morada'),
    especialidade: varchar('especialidade', { length: 150 }),
    estado: teacherStatusEnum('estado').default('activo').notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    index('professores_estado_idx').on(table.estado),
    index('professores_nome_completo_idx').on(table.nomeCompleto),
    index('professores_email_idx').on(table.email)
  ]
);

export const documentosObrigatorios = pgTable('documentos_obrigatorios', {
  id: id(),
  nome: varchar('nome', { length: 150 }).notNull(),
  descricao: text('descricao'),
  ownerType: documentOwnerTypeEnum('owner_type').notNull(),
  obrigatorio: boolean('obrigatorio').default(true).notNull(),
  formatosPermitidos: text('formatos_permitidos')
    .array()
    .default(sql`ARRAY['pdf', 'jpg', 'jpeg', 'png']::text[]`)
    .notNull(),
  tamanhoMaxMb: integer('tamanho_max_mb').default(10).notNull(),
  estado: varchar('estado', { length: 20 }).default('activo').notNull(),
  createdAt: createdAt(),
  updatedAt: updatedAt()
});

export const professorDocumentos = pgTable(
  'professor_documentos',
  {
    id: id(),
    professorId: uuid('professor_id')
      .references(() => professores.id)
      .notNull(),
    documentoObrigatorioId: uuid('documento_obrigatorio_id').references(
      () => documentosObrigatorios.id
    ),
    nomeDocumento: varchar('nome_documento', { length: 150 }).notNull(),
    ficheiroUrl: text('ficheiro_url'),
    ficheiroNomeOriginal: varchar('ficheiro_nome_original', { length: 255 }),
    ficheiroMimeType: varchar('ficheiro_mime_type', { length: 120 }),
    ficheiroTamanhoBytes: bigint('ficheiro_tamanho_bytes', { mode: 'number' }),
    estado: documentStatusEnum('estado').default('pendente').notNull(),
    observacoes: text('observacoes'),
    validadoPor: uuid('validado_por').references(() => users.id),
    validadoAt: timestamp('validado_at', { withTimezone: true }),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    uniqueIndex('professor_documentos_professor_nome_uidx').on(
      table.professorId,
      table.nomeDocumento
    )
  ]
);

export const cadeirasAbertas = pgTable(
  'cadeiras_abertas',
  {
    id: id(),
    turmaId: uuid('turma_id')
      .references(() => turmas.id)
      .notNull(),
    cadeiraId: uuid('cadeira_id')
      .references(() => cadeiras.id)
      .notNull(),
    periodoLectivoId: uuid('periodo_lectivo_id')
      .references(() => periodosLectivos.id)
      .notNull(),
    professorId: uuid('professor_id').references(() => professores.id),
    propinaValor: money('propina_valor').notNull(),
    estado: openSubjectStatusEnum('estado').default('planeada').notNull(),
    estadoPauta: gradeSheetStatusEnum('estado_pauta').default('em_lancamento').notNull(),
    pautaFechadaAt: timestamp('pauta_fechada_at', { withTimezone: true }),
    pautaDisponibilizadaAt: timestamp('pauta_disponibilizada_at', { withTimezone: true }),
    pautaArquivadaAt: timestamp('pauta_arquivada_at', { withTimezone: true }),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    uniqueIndex('cadeiras_abertas_turma_cadeira_periodo_uidx').on(
      table.turmaId,
      table.cadeiraId,
      table.periodoLectivoId
    )
  ]
);

export const candidaturas = pgTable(
  'candidaturas',
  {
    id: id(),
    numeroPedido: varchar('numero_pedido', { length: 40 }).notNull().unique(),
    cursoId: uuid('curso_id')
      .references(() => cursos.id)
      .notNull(),
    regimeId: uuid('regime_id')
      .references(() => regimes.id)
      .notNull(),
    nomeCompleto: varchar('nome_completo', { length: 180 }).notNull(),
    dataNascimento: date('data_nascimento'),
    sexo: genderEnum('sexo').default('nao_informado').notNull(),
    estadoCivil: maritalStatusEnum('estado_civil').default('nao_informado').notNull(),
    nomeConjuge: varchar('nome_conjuge', { length: 180 }),
    nacionalidade: varchar('nacionalidade', { length: 100 }),
    tipoDocumento: varchar('tipo_documento', { length: 80 }),
    numeroDocumento: varchar('numero_documento', { length: 80 }),
    telefonePrincipal: varchar('telefone_principal', { length: 30 }).notNull(),
    telefoneAlternativo: varchar('telefone_alternativo', { length: 30 }),
    email: citext('email'),
    morada: text('morada'),
    igrejaOrigem: varchar('igreja_origem', { length: 180 }),
    pastorResponsavel: varchar('pastor_responsavel', { length: 180 }),
    telefonePastor: varchar('telefone_pastor', { length: 30 }),
    nivelAcademico: varchar('nivel_academico', { length: 120 }),
    profissao: varchar('profissao', { length: 120 }),
    experienciaMinisterial: text('experiencia_ministerial'),
    comoSoube: varchar('como_soube', { length: 150 }),
    estado: applicationStatusEnum('estado').default('pendente').notNull(),
    motivoPendencia: text('motivo_pendencia'),
    motivoRejeicao: text('motivo_rejeicao'),
    estudanteId: uuid('estudante_id')
      .references((): AnyPgColumn => estudantes.id)
      .unique(),
    submetidaAt: timestamp('submetida_at', { withTimezone: true }).defaultNow().notNull(),
    analisadaPor: uuid('analisada_por').references(() => users.id),
    analisadaAt: timestamp('analisada_at', { withTimezone: true }),
    aprovadaPor: uuid('aprovada_por').references(() => users.id),
    aprovadaAt: timestamp('aprovada_at', { withTimezone: true }),
    rejeitadaPor: uuid('rejeitada_por').references(() => users.id),
    rejeitadaAt: timestamp('rejeitada_at', { withTimezone: true }),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    index('candidaturas_estado_idx').on(table.estado),
    index('candidaturas_curso_idx').on(table.cursoId),
    index('candidaturas_numero_documento_idx').on(table.numeroDocumento),
    index('candidaturas_telefone_principal_idx').on(table.telefonePrincipal),
    index('candidaturas_submetida_at_idx').on(table.submetidaAt)
  ]
);

export const candidaturaDocumentos = pgTable(
  'candidatura_documentos',
  {
    id: id(),
    candidaturaId: uuid('candidatura_id')
      .references(() => candidaturas.id)
      .notNull(),
    documentoObrigatorioId: uuid('documento_obrigatorio_id').references(
      () => documentosObrigatorios.id
    ),
    nomeDocumento: varchar('nome_documento', { length: 150 }).notNull(),
    ficheiroUrl: text('ficheiro_url').notNull(),
    ficheiroNomeOriginal: varchar('ficheiro_nome_original', { length: 255 }),
    ficheiroMimeType: varchar('ficheiro_mime_type', { length: 120 }),
    ficheiroTamanhoBytes: bigint('ficheiro_tamanho_bytes', { mode: 'number' }),
    estado: documentStatusEnum('estado').default('submetido').notNull(),
    observacoes: text('observacoes'),
    validadoPor: uuid('validado_por').references(() => users.id),
    validadoAt: timestamp('validado_at', { withTimezone: true }),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    uniqueIndex('candidatura_documentos_candidatura_nome_uidx').on(
      table.candidaturaId,
      table.nomeDocumento
    )
  ]
);

export const estudantes = pgTable(
  'estudantes',
  {
    id: id(),
    codigo: varchar('codigo', { length: 40 }).notNull().unique(),
    nomeCompleto: varchar('nome_completo', { length: 180 }).notNull(),
    dataNascimento: date('data_nascimento'),
    sexo: genderEnum('sexo').default('nao_informado').notNull(),
    estadoCivil: maritalStatusEnum('estado_civil').default('nao_informado').notNull(),
    telefonePrincipal: varchar('telefone_principal', { length: 30 }),
    telefoneAlternativo: varchar('telefone_alternativo', { length: 30 }),
    email: citext('email'),
    morada: text('morada'),
    tipoDocumento: varchar('tipo_documento', { length: 80 }),
    numeroDocumento: varchar('numero_documento', { length: 80 }),
    nacionalidade: varchar('nacionalidade', { length: 100 }),
    igrejaOrigem: varchar('igreja_origem', { length: 180 }),
    pastorResponsavel: varchar('pastor_responsavel', { length: 180 }),
    telefonePastor: varchar('telefone_pastor', { length: 30 }),
    nivelAcademico: varchar('nivel_academico', { length: 120 }),
    estado: studentStatusEnum('estado').default('pre_matricula').notNull(),
    motivoEstado: text('motivo_estado'),
    dataEstado: date('data_estado'),
    dataUltimaFrequencia: date('data_ultima_frequencia'),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    index('estudantes_nome_completo_idx').on(table.nomeCompleto),
    index('estudantes_estado_idx').on(table.estado),
    index('estudantes_numero_documento_idx').on(table.numeroDocumento)
  ]
);

export const inscricoes = pgTable(
  'inscricoes',
  {
    id: id(),
    candidaturaId: uuid('candidatura_id')
      .references(() => candidaturas.id)
      .unique()
      .notNull(),
    estudanteId: uuid('estudante_id')
      .references(() => estudantes.id)
      .notNull(),
    cursoId: uuid('curso_id')
      .references(() => cursos.id)
      .notNull(),
    anoLectivoId: uuid('ano_lectivo_id')
      .references(() => anosLectivos.id)
      .notNull(),
    estado: registrationStatusEnum('estado').default('pendente_pagamento').notNull(),
    dataInscricao: date('data_inscricao').notNull(),
    observacoes: text('observacoes'),
    criadaPor: uuid('criada_por').references(() => users.id),
    criadaAt: timestamp('criada_at', { withTimezone: true }).defaultNow().notNull(),
    canceladaPor: uuid('cancelada_por').references(() => users.id),
    canceladaAt: timestamp('cancelada_at', { withTimezone: true }),
    motivoCancelamento: text('motivo_cancelamento'),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    uniqueIndex('inscricoes_estudante_curso_uidx').on(table.estudanteId, table.cursoId),
    index('inscricoes_estado_idx').on(table.estado),
    index('inscricoes_ano_lectivo_idx').on(table.anoLectivoId),
    index('inscricoes_data_inscricao_idx').on(table.dataInscricao)
  ]
);

export const estudanteDocumentos = pgTable(
  'estudante_documentos',
  {
    id: id(),
    estudanteId: uuid('estudante_id')
      .references(() => estudantes.id)
      .notNull(),
    documentoObrigatorioId: uuid('documento_obrigatorio_id').references(
      () => documentosObrigatorios.id
    ),
    nomeDocumento: varchar('nome_documento', { length: 150 }).notNull(),
    ficheiroUrl: text('ficheiro_url'),
    estado: documentStatusEnum('estado').default('pendente').notNull(),
    observacoes: text('observacoes'),
    validadoPor: uuid('validado_por').references(() => users.id),
    validadoAt: timestamp('validado_at', { withTimezone: true }),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    uniqueIndex('estudante_documentos_estudante_nome_uidx').on(
      table.estudanteId,
      table.nomeDocumento
    )
  ]
);

export const matriculas = pgTable(
  'matriculas',
  {
    id: id(),
    estudanteId: uuid('estudante_id')
      .references(() => estudantes.id)
      .notNull(),
    cursoId: uuid('curso_id')
      .references(() => cursos.id)
      .notNull(),
    turmaId: uuid('turma_id')
      .references(() => turmas.id)
      .notNull(),
    anoLectivoId: uuid('ano_lectivo_id')
      .references(() => anosLectivos.id)
      .notNull(),
    tipo: enrollmentTypeEnum('tipo').notNull(),
    estado: enrollmentStatusEnum('estado').default('pendente_pagamento').notNull(),
    dataMatricula: date('data_matricula').notNull(),
    motivoBloqueio: text('motivo_bloqueio'),
    motivoCancelamento: text('motivo_cancelamento'),
    regularizadaPor: uuid('regularizada_por').references(() => users.id),
    regularizadaAt: timestamp('regularizada_at', { withTimezone: true }),
    bloqueadaPor: uuid('bloqueada_por').references(() => users.id),
    bloqueadaAt: timestamp('bloqueada_at', { withTimezone: true }),
    canceladaPor: uuid('cancelada_por').references(() => users.id),
    canceladaAt: timestamp('cancelada_at', { withTimezone: true }),
    observacoes: text('observacoes'),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    uniqueIndex('matriculas_estudante_ano_uidx').on(table.estudanteId, table.anoLectivoId)
  ]
);

export const estudanteCadeiras = pgTable(
  'estudante_cadeiras',
  {
    id: id(),
    estudanteId: uuid('estudante_id')
      .references(() => estudantes.id)
      .notNull(),
    matriculaId: uuid('matricula_id')
      .references(() => matriculas.id)
      .notNull(),
    cadeiraAbertaId: uuid('cadeira_aberta_id')
      .references(() => cadeirasAbertas.id)
      .notNull(),
    origem: studentSubjectOriginEnum('origem').default('regular').notNull(),
    estado: studentSubjectStatusEnum('estado').default('pendente_pagamento').notNull(),
    mediaFinal: percentage('media_final'),
    percentualPresenca: percentage('percentual_presenca'),
    resultado: studentSubjectResultEnum('resultado').default('em_curso').notNull(),
    alocadoPor: uuid('alocado_por').references(() => users.id),
    alocadoAt: timestamp('alocado_at', { withTimezone: true }).defaultNow().notNull(),
    regularizadaPor: uuid('regularizada_por').references(() => users.id),
    regularizadaAt: timestamp('regularizada_at', { withTimezone: true }),
    canceladaPor: uuid('cancelada_por').references(() => users.id),
    canceladaAt: timestamp('cancelada_at', { withTimezone: true }),
    motivoCancelamento: text('motivo_cancelamento'),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    uniqueIndex('estudante_cadeiras_matricula_cadeira_uidx').on(
      table.matriculaId,
      table.cadeiraAbertaId
    ),
    uniqueIndex('estudante_cadeiras_estudante_cadeira_uidx').on(
      table.estudanteId,
      table.cadeiraAbertaId
    )
  ]
);

export const pedidosCadeirasAtraso = pgTable(
  'pedidos_cadeiras_atraso',
  {
    id: id(),
    estudanteId: uuid('estudante_id')
      .references(() => estudantes.id)
      .notNull(),
    matriculaId: uuid('matricula_id')
      .references(() => matriculas.id)
      .notNull(),
    cadeiraId: uuid('cadeira_id')
      .references(() => cadeiras.id)
      .notNull(),
    cadeiraAbertaId: uuid('cadeira_aberta_id').references(() => cadeirasAbertas.id),
    motivo: text('motivo').notNull(),
    estado: backlogRequestStatusEnum('estado').default('submetido').notNull(),
    registadoPor: uuid('registado_por')
      .references(() => users.id)
      .notNull(),
    registadoAt: timestamp('registado_at', { withTimezone: true }).defaultNow().notNull(),
    decididoPor: uuid('decidido_por').references(() => users.id),
    decididoAt: timestamp('decidido_at', { withTimezone: true }),
    observacaoDecisao: text('observacao_decisao'),
    estudanteCadeiraId: uuid('estudante_cadeira_id').references(() => estudanteCadeiras.id),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    index('pedidos_cadeiras_atraso_estudante_idx').on(table.estudanteId),
    index('pedidos_cadeiras_atraso_estado_idx').on(table.estado),
    index('pedidos_cadeiras_atraso_cadeira_idx').on(table.cadeiraId)
  ]
);

export const planosAula = pgTable('planos_aula', {
  id: id(),
  cadeiraAbertaId: uuid('cadeira_aberta_id')
    .references(() => cadeirasAbertas.id)
    .notNull(),
  professorId: uuid('professor_id')
    .references(() => professores.id)
    .notNull(),
  unidadeTema: varchar('unidade_tema', { length: 180 }).notNull(),
  semana: varchar('semana', { length: 80 }),
  titulo: varchar('titulo', { length: 180 }).notNull(),
  dataPrevista: date('data_prevista').notNull(),
  duracaoMinutos: integer('duracao_minutos').notNull(),
  modalidade: varchar('modalidade', { length: 80 }).default('Presencial').notNull(),
  objectivoGeral: text('objectivo_geral'),
  objectivosEspecificos: text('objectivos_especificos'),
  conteudos: text('conteudos'),
  metodologia: text('metodologia'),
  recursosDidacticos: text('recursos_didacticos'),
  estado: lessonStatusEnum('estado').default('planeada').notNull(),
  createdAt: createdAt(),
  updatedAt: updatedAt()
});

export const aulas = pgTable(
  'aulas',
  {
    id: id(),
    planoAulaId: uuid('plano_aula_id').references(() => planosAula.id),
    cadeiraAbertaId: uuid('cadeira_aberta_id')
      .references(() => cadeirasAbertas.id)
      .notNull(),
    professorId: uuid('professor_id')
      .references(() => professores.id)
      .notNull(),
    dataAula: date('data_aula').notNull(),
    horaInicio: time('hora_inicio'),
    horaFim: time('hora_fim'),
    duracaoMinutos: integer('duracao_minutos'),
    sala: varchar('sala', { length: 80 }),
    modalidade: varchar('modalidade', { length: 80 }).default('Presencial').notNull(),
    tema: varchar('tema', { length: 180 }),
    sumario: text('sumario'),
    observacaoGeral: text('observacao_geral'),
    estado: lessonStatusEnum('estado').default('em_edicao').notNull(),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    index('aulas_cadeira_data_idx').on(table.cadeiraAbertaId, table.dataAula),
    index('aulas_professor_data_idx').on(table.professorId, table.dataAula)
  ]
);

export const presencas = pgTable(
  'presencas',
  {
    id: id(),
    aulaId: uuid('aula_id')
      .references(() => aulas.id)
      .notNull(),
    estudanteCadeiraId: uuid('estudante_cadeira_id')
      .references(() => estudanteCadeiras.id)
      .notNull(),
    estudanteId: uuid('estudante_id')
      .references(() => estudantes.id)
      .notNull(),
    estado: attendanceStatusEnum('estado').default('nao_marcado').notNull(),
    observacao: text('observacao'),
    marcadoPor: uuid('marcado_por').references(() => users.id),
    marcadoAt: timestamp('marcado_at', { withTimezone: true }).defaultNow().notNull(),
    updatedAt: updatedAt()
  },
  (table) => [
    uniqueIndex('presencas_aula_estudante_uidx').on(table.aulaId, table.estudanteId),
    uniqueIndex('presencas_aula_estudante_cadeira_uidx').on(table.aulaId, table.estudanteCadeiraId)
  ]
);

export const avaliacoes = pgTable(
  'avaliacoes',
  {
    id: id(),
    cadeiraAbertaId: uuid('cadeira_aberta_id')
      .references(() => cadeirasAbertas.id)
      .notNull(),
    nome: varchar('nome', { length: 120 }).notNull(),
    pesoPercentual: percentage('peso_percentual').notNull(),
    notaMaxima: percentage('nota_maxima').default('20.00').notNull(),
    dataAvaliacao: date('data_avaliacao'),
    ordem: integer('ordem').notNull(),
    estado: assessmentStatusEnum('estado').default('activa').notNull(),
    createdBy: uuid('created_by').references(() => users.id),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [uniqueIndex('avaliacoes_cadeira_nome_uidx').on(table.cadeiraAbertaId, table.nome)]
);

export const notas = pgTable(
  'notas',
  {
    id: id(),
    avaliacaoId: uuid('avaliacao_id')
      .references(() => avaliacoes.id)
      .notNull(),
    estudanteCadeiraId: uuid('estudante_cadeira_id')
      .references(() => estudanteCadeiras.id)
      .notNull(),
    estudanteId: uuid('estudante_id')
      .references(() => estudantes.id)
      .notNull(),
    valor: percentage('valor'),
    estado: gradeStatusEnum('estado').default('pendente').notNull(),
    lancadaPor: uuid('lancada_por').references(() => users.id),
    lancadaAt: timestamp('lancada_at', { withTimezone: true }),
    observacao: text('observacao'),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    uniqueIndex('notas_avaliacao_estudante_uidx').on(table.avaliacaoId, table.estudanteId),
    uniqueIndex('notas_avaliacao_estudante_cadeira_uidx').on(
      table.avaliacaoId,
      table.estudanteCadeiraId
    )
  ]
);

export const notaAlteracoes = pgTable('nota_alteracoes', {
  id: id(),
  notaId: uuid('nota_id')
    .references(() => notas.id)
    .notNull(),
  valorAnterior: percentage('valor_anterior'),
  valorNovo: percentage('valor_novo'),
  motivo: text('motivo').notNull(),
  alteradaPor: uuid('alterada_por')
    .references(() => users.id)
    .notNull(),
  alteradaAt: timestamp('alterada_at', { withTimezone: true }).defaultNow().notNull()
});

export const pautas = pgTable('pautas', {
  id: id(),
  cadeiraAbertaId: uuid('cadeira_aberta_id')
    .references(() => cadeirasAbertas.id)
    .unique()
    .notNull(),
  estado: gradeSheetStatusEnum('estado').default('em_lancamento').notNull(),
  mediaTurma: percentage('media_turma'),
  totalEstudantes: integer('total_estudantes').default(0).notNull(),
  totalAprovados: integer('total_aprovados').default(0).notNull(),
  totalReprovados: integer('total_reprovados').default(0).notNull(),
  fechadaPor: uuid('fechada_por').references(() => users.id),
  fechadaAt: timestamp('fechada_at', { withTimezone: true }),
  disponibilizadaPor: uuid('disponibilizada_por').references(() => users.id),
  disponibilizadaAt: timestamp('disponibilizada_at', { withTimezone: true }),
  createdAt: createdAt(),
  updatedAt: updatedAt()
});

export const regrasMulta = pgTable('regras_multa', {
  id: id(),
  nome: varchar('nome', { length: 120 }).notNull(),
  diasAposVencimento: integer('dias_apos_vencimento').notNull(),
  percentual: percentage('percentual').notNull(),
  estado: varchar('estado', { length: 20 }).default('activa').notNull(),
  createdAt: createdAt(),
  updatedAt: updatedAt()
});

export const obrigacoesFinanceiras = pgTable(
  'obrigacoes_financeiras',
  {
    id: id(),
    estudanteId: uuid('estudante_id')
      .references(() => estudantes.id)
      .notNull(),
    anoLectivoId: uuid('ano_lectivo_id')
      .references(() => anosLectivos.id)
      .notNull(),
    candidaturaId: uuid('candidatura_id').references(() => candidaturas.id),
    inscricaoId: uuid('inscricao_id').references(() => inscricoes.id),
    matriculaId: uuid('matricula_id').references(() => matriculas.id),
    estudanteCadeiraId: uuid('estudante_cadeira_id').references(() => estudanteCadeiras.id),
    bolsaId: uuid('bolsa_id').references((): AnyPgColumn => bolsas.id),
    obrigacaoOrigemId: uuid('obrigacao_origem_id').references(
      (): AnyPgColumn => obrigacoesFinanceiras.id
    ),
    regraMultaId: uuid('regra_multa_id').references(() => regrasMulta.id),
    tipo: financialObligationTypeEnum('tipo').notNull(),
    descricao: text('descricao'),
    valorBase: money('valor_base').notNull(),
    valorDesconto: money('valor_desconto').default('0.00').notNull(),
    valorMulta: money('valor_multa').default('0.00').notNull(),
    valorTotal: money('valor_total').notNull(),
    valorPago: money('valor_pago').default('0.00').notNull(),
    dataVencimento: date('data_vencimento').notNull(),
    estado: financialObligationStatusEnum('estado').default('pendente').notNull(),
    observacoes: text('observacoes'),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    check(
      'obrigacoes_financeiras_origem_check',
      sql`${table.candidaturaId} is not null or ${table.inscricaoId} is not null or ${table.matriculaId} is not null or ${table.estudanteCadeiraId} is not null or ${table.obrigacaoOrigemId} is not null`
    ),
    check('obrigacoes_financeiras_valor_total_check', sql`${table.valorTotal} >= 0`),
    check('obrigacoes_financeiras_valor_pago_check', sql`${table.valorPago} >= 0`),
    check(
      'obrigacoes_financeiras_valor_pago_total_check',
      sql`${table.valorPago} <= ${table.valorTotal}`
    )
  ]
);

export const pagamentos = pgTable(
  'pagamentos',
  {
    id: id(),
    estudanteId: uuid('estudante_id')
      .references(() => estudantes.id)
      .notNull(),
    numeroRecibo: varchar('numero_recibo', { length: 100 }).notNull().unique(),
    metodo: paymentMethodEnum('metodo').notNull(),
    valorTotal: money('valor_total').notNull(),
    dataPagamento: date('data_pagamento').notNull(),
    referenciaExterna: varchar('referencia_externa', { length: 120 }),
    notas: text('notas'),
    estado: paymentStatusEnum('estado').default('confirmado').notNull(),
    confirmadoPor: uuid('confirmado_por').references(() => users.id),
    confirmadoAt: timestamp('confirmado_at', { withTimezone: true }),
    canceladoPor: uuid('cancelado_por').references(() => users.id),
    canceladoAt: timestamp('cancelado_at', { withTimezone: true }),
    motivoCancelamento: text('motivo_cancelamento'),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [check('pagamentos_valor_total_positive_check', sql`${table.valorTotal} > 0`)]
);

export const pagamentoItens = pgTable(
  'pagamento_itens',
  {
    id: id(),
    pagamentoId: uuid('pagamento_id')
      .references(() => pagamentos.id)
      .notNull(),
    obrigacaoFinanceiraId: uuid('obrigacao_financeira_id')
      .references(() => obrigacoesFinanceiras.id)
      .notNull(),
    descricao: text('descricao'),
    valorPago: money('valor_pago').notNull(),
    createdAt: createdAt()
  },
  (table) => [
    uniqueIndex('pagamento_itens_pagamento_obrigacao_uidx').on(
      table.pagamentoId,
      table.obrigacaoFinanceiraId
    ),
    check('pagamento_itens_valor_pago_positive_check', sql`${table.valorPago} > 0`)
  ]
);

export const bolsas = pgTable(
  'bolsas',
  {
    id: id(),
    beneficiarioId: uuid('beneficiario_id')
      .references(() => estudantes.id)
      .notNull(),
    originadorId: uuid('originador_id').references(() => estudantes.id),
    tipo: scholarshipTypeEnum('tipo').notNull(),
    percentualCoberturaBase: percentage('percentual_cobertura_base').default('100.00').notNull(),
    percentualCoberturaActual: percentage('percentual_cobertura_actual').default('0.00').notNull(),
    percentualPagamentoActual: percentage('percentual_pagamento_actual')
      .default('100.00')
      .notNull(),
    principaisActivosCount: integer('principais_activos_count').default(0).notNull(),
    principaisMinimos: integer('principais_minimos').default(6).notNull(),
    dataInicio: date('data_inicio').notNull(),
    dataFim: date('data_fim'),
    estado: scholarshipStatusEnum('estado').default('rascunho').notNull(),
    motivo: text('motivo'),
    ultimaRecalculoAt: timestamp('ultima_recalculo_at', { withTimezone: true }),
    aprovadaPor: uuid('aprovada_por').references(() => users.id),
    aprovadaAt: timestamp('aprovada_at', { withTimezone: true }),
    suspensaPor: uuid('suspensa_por').references(() => users.id),
    suspensaAt: timestamp('suspensa_at', { withTimezone: true }),
    canceladaPor: uuid('cancelada_por').references(() => users.id),
    canceladaAt: timestamp('cancelada_at', { withTimezone: true }),
    motivoCancelamento: text('motivo_cancelamento'),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    index('bolsas_beneficiario_estado_idx').on(table.beneficiarioId, table.estado),
    index('bolsas_originador_idx').on(table.originadorId),
    index('bolsas_tipo_estado_idx').on(table.tipo, table.estado),
    index('bolsas_datas_idx').on(table.dataInicio, table.dataFim)
  ]
);

export const bolsaBeneficios = pgTable(
  'bolsa_beneficios',
  {
    id: id(),
    bolsaId: uuid('bolsa_id')
      .references(() => bolsas.id)
      .notNull(),
    obrigacaoFinanceiraId: uuid('obrigacao_financeira_id')
      .references(() => obrigacoesFinanceiras.id)
      .notNull(),
    estudanteCadeiraId: uuid('estudante_cadeira_id').references(() => estudanteCadeiras.id),
    valorOriginal: money('valor_original').notNull(),
    percentualCoberturaAplicado: percentage('percentual_cobertura_aplicado').notNull(),
    valorCoberto: money('valor_coberto').notNull(),
    valorAPagar: money('valor_a_pagar').notNull(),
    estado: scholarshipBenefitStatusEnum('estado').default('pendente').notNull(),
    motivo: text('motivo'),
    aplicadoPor: uuid('aplicado_por').references(() => users.id),
    aplicadoAt: timestamp('aplicado_at', { withTimezone: true }),
    canceladoPor: uuid('cancelado_por').references(() => users.id),
    canceladoAt: timestamp('cancelado_at', { withTimezone: true }),
    createdAt: createdAt()
  },
  (table) => [
    uniqueIndex('bolsa_beneficios_bolsa_obrigacao_uidx').on(
      table.bolsaId,
      table.obrigacaoFinanceiraId
    ),
    index('bolsa_beneficios_obrigacao_idx').on(table.obrigacaoFinanceiraId),
    index('bolsa_beneficios_estado_idx').on(table.estado)
  ]
);

export const bolsaCondicionalIndicados = pgTable(
  'bolsa_condicional_indicados',
  {
    id: id(),
    bolsaId: uuid('bolsa_id')
      .references(() => bolsas.id)
      .notNull(),
    estudanteIndicadoId: uuid('estudante_indicado_id')
      .references(() => estudantes.id)
      .notNull(),
    tipo: scholarshipIndicatedTypeEnum('tipo').notNull(),
    estado: scholarshipIndicatedStatusEnum('estado').default('activo').notNull(),
    activoParaCalculo: boolean('activo_para_calculo').default(true).notNull(),
    ordem: integer('ordem'),
    promovidoDeReserva: boolean('promovido_de_reserva').default(false).notNull(),
    promovidoPor: uuid('promovido_por').references(() => users.id),
    promovidoAt: timestamp('promovido_at', { withTimezone: true }),
    motivoPromocao: text('motivo_promocao'),
    observacao: text('observacao'),
    associadoPor: uuid('associado_por').references(() => users.id),
    createdAt: createdAt(),
    updatedAt: updatedAt()
  },
  (table) => [
    uniqueIndex('bolsa_condicional_indicados_bolsa_estudante_uidx').on(
      table.bolsaId,
      table.estudanteIndicadoId
    ),
    index('bolsa_condicional_indicados_bolsa_tipo_estado_idx').on(
      table.bolsaId,
      table.tipo,
      table.estado
    ),
    index('bolsa_condicional_indicados_estudante_idx').on(table.estudanteIndicadoId)
  ]
);

export const eventosDominio = pgTable(
  'eventos_dominio',
  {
    id: id(),
    estudanteId: uuid('estudante_id').references(() => estudantes.id),
    modulo: varchar('modulo', { length: 80 }).notNull(),
    tipoEvento: varchar('tipo_evento', { length: 120 }).notNull(),
    titulo: varchar('titulo', { length: 180 }).notNull(),
    descricao: text('descricao'),
    entidade: varchar('entidade', { length: 120 }).notNull(),
    entidadeId: uuid('entidade_id').notNull(),
    estadoAnterior: varchar('estado_anterior', { length: 80 }),
    estadoNovo: varchar('estado_novo', { length: 80 }),
    motivo: text('motivo'),
    dadosResumo: jsonb('dados_resumo'),
    actorId: uuid('actor_id').references(() => users.id),
    ocorridoAt: timestamp('ocorrido_at', { withTimezone: true }).defaultNow().notNull(),
    createdAt: createdAt()
  },
  (table) => [
    index('eventos_dominio_estudante_ocorrido_idx').on(table.estudanteId, table.ocorridoAt.desc()),
    index('eventos_dominio_entidade_idx').on(table.entidade, table.entidadeId),
    index('eventos_dominio_modulo_tipo_idx').on(table.modulo, table.tipoEvento),
    index('eventos_dominio_actor_ocorrido_idx').on(table.actorId, table.ocorridoAt.desc())
  ]
);

export const auditLogs = pgTable(
  'audit_logs',
  {
    id: id(),
    requestId: varchar('request_id', { length: 80 }),
    actorId: uuid('actor_id').references(() => users.id),
    accao: varchar('accao', { length: 140 }).notNull(),
    modulo: varchar('modulo', { length: 80 }).notNull(),
    entidade: varchar('entidade', { length: 120 }),
    entidadeId: uuid('entidade_id'),
    resultado: auditResultEnum('resultado').default('sucesso').notNull(),
    severidade: auditSeverityEnum('severidade').default('media').notNull(),
    ipAddress: inet('ip_address'),
    userAgent: text('user_agent'),
    metadata: jsonb('metadata'),
    createdAt: createdAt()
  },
  (table) => [
    index('audit_logs_actor_created_idx').on(table.actorId, table.createdAt.desc()),
    index('audit_logs_modulo_created_idx').on(table.modulo, table.createdAt.desc()),
    index('audit_logs_entidade_idx').on(table.entidade, table.entidadeId),
    index('audit_logs_resultado_created_idx').on(table.resultado, table.createdAt.desc()),
    index('audit_logs_request_id_idx').on(table.requestId)
  ]
);

export const reversoes = pgTable(
  'reversoes',
  {
    id: id(),
    entidade: varchar('entidade', { length: 120 }).notNull(),
    entidadeId: uuid('entidade_id').notNull(),
    tipoActividade: varchar('tipo_actividade', { length: 120 }).notNull(),
    motivo: text('motivo').notNull(),
    impacto: jsonb('impacto'),
    estadoAnterior: varchar('estado_anterior', { length: 80 }),
    estadoNovo: varchar('estado_novo', { length: 80 }),
    estado: reversalStatusEnum('estado').default('executada').notNull(),
    solicitadaPor: uuid('solicitada_por')
      .references(() => users.id)
      .notNull(),
    executadaPor: uuid('executada_por').references(() => users.id),
    eventoDominioId: uuid('evento_dominio_id').references(() => eventosDominio.id),
    auditLogId: uuid('audit_log_id').references(() => auditLogs.id),
    executadaAt: timestamp('executada_at', { withTimezone: true }),
    bloqueioMotivo: text('bloqueio_motivo'),
    createdAt: createdAt()
  },
  (table) => [
    index('reversoes_entidade_idx').on(table.entidade, table.entidadeId),
    index('reversoes_tipo_created_idx').on(table.tipoActividade, table.createdAt.desc()),
    index('reversoes_solicitada_created_idx').on(table.solicitadaPor, table.createdAt.desc()),
    index('reversoes_estado_created_idx').on(table.estado, table.createdAt.desc())
  ]
);

export const systemLogs = pgTable(
  'system_logs',
  {
    id: id(),
    level: systemLogLevelEnum('level').notNull(),
    origem: varchar('origem', { length: 120 }).notNull(),
    mensagem: text('mensagem').notNull(),
    contexto: jsonb('contexto'),
    status: systemLogStatusEnum('status').default('novo').notNull(),
    resolvidoPor: uuid('resolvido_por').references(() => users.id),
    resolvidoAt: timestamp('resolvido_at', { withTimezone: true }),
    createdAt: createdAt()
  },
  (table) => [
    index('system_logs_level_created_idx').on(table.level, table.createdAt.desc()),
    index('system_logs_origem_created_idx').on(table.origem, table.createdAt.desc()),
    index('system_logs_status_created_idx').on(table.status, table.createdAt.desc())
  ]
);

export type User = typeof users.$inferSelect;
export type NewUser = typeof users.$inferInsert;
