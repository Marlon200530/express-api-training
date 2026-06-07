import { passwordService } from '@/services/password.service';
import { AppError } from '@/utils/appError';

import { usersRepository } from './users.repository';
import type { updateUserInput, updateUserPasswordInput } from './users.types';

export const usersService = {
  async create(input: {
    name: string;
    email: string;
    password: string;
    telefone: string;
    roleId: string;
  }) {
    // verificar se o email ja existe
    const user = await usersRepository.findByEmail(input.email);

    console.log(user);

    if (user) {
      throw AppError.conflict('O email já foi utilizado');
    }

    const role = await usersRepository.findRoleById(input.roleId);
    if (!role) {
      throw AppError.badRequest('O roleId informado não existe');
    }

    // fazer hash da password
    const passwordHash = await passwordService.hash(input.password);

    const { password: _password, ...rest } = input;

    const newUser = {
      ...rest,
      passwordHash
    };

    return await usersRepository.createUserWithRole(newUser);
  },

  async findById(id: string) {
    const user = await usersRepository.findById(id);

    if (!user) {
      throw AppError.notFound('User not found');
    }

    return user;
  },

  async deactivateById(id: string) {
    await this.findById(id);
    await usersRepository.deactivateById(id);
  },

  async updateById(id: string, data: updateUserInput) {
    await this.findById(id);

    const user = await usersRepository.updateById(id, data);

    return user;
  },

  async updatePasswordById(id: string, data: updateUserPasswordInput) {
    const user = await usersRepository.findByIdWithPassword(id);

    if (!user) {
      throw AppError.notFound('User not found');
    }

    const isPasswordMatching = await passwordService.compare(data.currentPassword, user.passwordHash);

    if (!isPasswordMatching) throw AppError.badRequest('Impossivel alterar a senha');

    const newPasswordHash = await passwordService.hash(data.newPassword);

    return await usersRepository.updatePasswordById(id, newPasswordHash);
  },

  list(options: { limit: number; offset: number }) {
    return usersRepository.list(options);
  }
};
