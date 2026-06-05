import { passwordService } from '@/services/password.service';
import { AppError } from '@/utils/appError';

import { usersRepository } from './users.repository';

export const usersService = {
  async create(input: { name: string; email: string; password: string }) {
    const existingUser = await usersRepository.findByEmail(input.email);

    if (existingUser) {
      throw AppError.conflict('Email already in use');
    }

    const passwordHash = await passwordService.hash(input.password);

    return usersRepository.create({
      name: input.name,
      email: input.email,
      passwordHash
    });
  },

  async findById(id: string) {
    const user = await usersRepository.findById(id);

    if (!user) {
      throw AppError.notFound('User not found');
    }

    return user;
  },

  list(options: { limit: number; offset: number }) {
    return usersRepository.list(options);
  }
};
