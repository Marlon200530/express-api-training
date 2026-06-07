import { RequestHandler } from 'express';
import { rolesService } from './roles.service';

export const rolesController = {
  create: (async (req, res) => {
    const role = await rolesService.create(req.body);

    res.json({
        sucess: true,
        data: {
            role
        }
    })
  }) satisfies RequestHandler
  ,



  
};
