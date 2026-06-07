import { passwordService } from '@/services/password.service';
import { AppError } from '@/utils/appError';

import { authRepository } from './auth.repository';

export type AuthUser = {
  id: string;
  name: string;
  email: string;
  telefone: string;
  role: string ;
};

export const authService = {
  async login(input: { email: string; password: string }): Promise<AuthUser> {
    const user = await authRepository.findUserByEmail(input.email);

    if (!user) {
      throw AppError.unauthorized('Invalid email or password');
    }

    const passwordMatches = await passwordService.compare(input.password, user.passwordHash);

    if (!passwordMatches) {
      throw AppError.unauthorized('Invalid email or password');
    }

    return {
      id: user.id,
      name: user.name,
      email: user.email,
      telefone: user.telefone ?? '',
      role: user.role?.codigo ?? ''
    };
  }
};
