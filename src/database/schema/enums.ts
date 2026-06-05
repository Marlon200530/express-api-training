import { pgEnum } from 'drizzle-orm/pg-core';

export const userStatusEnum = pgEnum('user_status', ['activo', 'inactivo', 'bloqueado']);
export const roleStatusEnum = pgEnum('role_status', ['activa', 'inactiva']);
export const permissionStatusEnum = pgEnum('permission_status', ['activa', 'inactiva']);
export const permissionEffectEnum = pgEnum('permission_effect', ['permitir', 'negar']);
export const sessionStatusEnum = pgEnum('session_status', [
  'activa',
  'expirada',
  'terminada',
  'revogada'
]);

export const academicYearStatusEnum = pgEnum('academic_year_status', [
  'planeado',
  'aberto',
  'encerrado',
  'cancelado'
]);
export const academicPeriodStatusEnum = pgEnum('academic_period_status', [
  'planeado',
  'aberto',
  'encerrado',
  'cancelado'
]);
export const courseStatusEnum = pgEnum('course_status', ['activo', 'inactivo']);
export const subjectStatusEnum = pgEnum('subject_status', ['activa', 'inactiva']);
export const classStatusEnum = pgEnum('class_status', ['activa', 'por_iniciar', 'encerrada']);
export const regimeStatusEnum = pgEnum('regime_status', ['activo', 'inactivo']);
export const openSubjectStatusEnum = pgEnum('open_subject_status', [
  'planeada',
  'aberta',
  'a_decorrer',
  'concluida',
  'cancelada'
]);
export const gradeSheetStatusEnum = pgEnum('grade_sheet_status', [
  'em_lancamento',
  'fechada',
  'disponibilizada',
  'rectificada',
  'arquivada'
]);
export const teacherStatusEnum = pgEnum('teacher_status', ['activo', 'inactivo', 'suspenso']);

export const applicationStatusEnum = pgEnum('application_status', [
  'pendente',
  'aprovada',
  'rejeitada'
]);
export const applicationDecisionEnum = pgEnum('application_decision', [
  'aprovar',
  'rejeitar',
  'devolver_correcao'
]);
export const registrationStatusEnum = pgEnum('registration_status', [
  'pendente_pagamento',
  'activa',
  'cancelada',
  'revertida'
]);
export const studentStatusEnum = pgEnum('student_status', [
  'pre_matricula',
  'activo',
  'inactivo',
  'suspenso'
]);
export const documentStatusEnum = pgEnum('document_status', [
  'pendente',
  'submetido',
  'valido',
  'invalido',
  'substituido',
  'dispensado'
]);
export const documentOwnerTypeEnum = pgEnum('document_owner_type', [
  'candidatura',
  'estudante',
  'professor'
]);
export const genderEnum = pgEnum('gender', ['masculino', 'feminino', 'outro', 'nao_informado']);
export const maritalStatusEnum = pgEnum('marital_status', [
  'solteiro',
  'casado',
  'divorciado',
  'viuvo',
  'nao_informado'
]);

export const enrollmentTypeEnum = pgEnum('enrollment_type', [
  'primeira_matricula',
  'renovacao',
  'reintegracao',
  'reinicio'
]);
export const enrollmentStatusEnum = pgEnum('enrollment_status', [
  'pendente_pagamento',
  'activa',
  'bloqueada',
  'cancelada'
]);
export const studentSubjectOriginEnum = pgEnum('student_subject_origin', [
  'regular',
  'manual',
  'pedido_atraso',
  'excepcao_direccao'
]);

export const studentSubjectStatusEnum = pgEnum('student_subject_status', [
  'pendente_pagamento',
  'regularizada',
  'activa',
  'cancelada',
  'concluida',
  'revertida'
]);
export const studentSubjectResultEnum = pgEnum('student_subject_result', [
  'em_curso',
  'aprovado',
  'reprovado_nota',
  'reprovado_falta',
  'cancelado',
  'pendente'
]);
export const backlogRequestStatusEnum = pgEnum('backlog_request_status', [
  'submetido',
  'em_analise',
  'aprovado',
  'rejeitado',
  'cancelado',
  'revertido'
]);

export const lessonStatusEnum = pgEnum('lesson_status', [
  'planeada',
  'em_edicao',
  'realizada',
  'cancelada',
  'revertida'
]);
export const attendanceStatusEnum = pgEnum('attendance_status', [
  'nao_marcado',
  'presente',
  'falta',
  'atraso',
  'justificado'
]);
export const assessmentStatusEnum = pgEnum('assessment_status', [
  'activa',
  'inactiva',
  'arquivada'
]);
export const gradeStatusEnum = pgEnum('grade_status', [
  'pendente',
  'lancada',
  'alterada',
  'revertida'
]);

export const finalResultStatusEnum = pgEnum('final_result_status', [
  'aprovado',
  'reprovado',
  'reprovado_por_faltas',
  'pendente'
]);

export const financialObligationTypeEnum = pgEnum('financial_obligation_type', [
  'taxa_inscricao',
  'taxa_matricula',
  'cartao_estudante',
  'propina_cadeira',
  'multa',
  'documento',
  'outro'
]);
export const financialObligationStatusEnum = pgEnum('financial_obligation_status', [
  'pendente',
  'paga',
  'vencida',
  'multada',
  'parcial',
  'isenta',
  'cancelada',
  'revertida'
]);
export const paymentMethodEnum = pgEnum('payment_method', [
  'numerario',
  'pos',
  'mpesa',
  'emola',
  'transferencia',
  'deposito',
  'outro'
]);

export const paymentStatusEnum = pgEnum('payment_status', ['confirmado', 'anulado']);
export const scholarshipTypeEnum = pgEnum('scholarship_type', [
  'social',
  'condicional',
  'institucional',
  'outro'
]);
export const scholarshipStatusEnum = pgEnum('scholarship_status', [
  'rascunho',
  'submetida',
  'activa',
  'parcial',
  'suspensa',
  'cancelada',
  'expirada',
  'revertida'
]);
export const scholarshipBenefitStatusEnum = pgEnum('scholarship_benefit_status', [
  'pendente',
  'aplicado',
  'cancelado',
  'revertido'
]);
export const scholarshipIndicatedTypeEnum = pgEnum('scholarship_indicated_type', [
  'principal',
  'reserva'
]);
export const scholarshipIndicatedStatusEnum = pgEnum('scholarship_indicated_status', [
  'activo',
  'inactivo',
  'desistente',
  'removido'
]);
export const reversalStatusEnum = pgEnum('reversal_status', [
  'pendente',
  'executada',
  'bloqueada',
  'cancelada'
]);

export const auditSeverityEnum = pgEnum('audit_severity', ['baixa', 'media', 'alta', 'critica']);
export const auditResultEnum = pgEnum('audit_result', ['sucesso', 'falha', 'negado']);
export const systemLogLevelEnum = pgEnum('system_log_level', [
  'debug',
  'info',
  'warning',
  'error',
  'critical'
]);
export const systemLogStatusEnum = pgEnum('system_log_status', [
  'novo',
  'em_analise',
  'resolvido',
  'ignorado'
]);
