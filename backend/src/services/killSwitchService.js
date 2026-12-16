import prisma from "../config/database.js";
import { deleteCache } from "./cacheService.js";
export const activateKillSwitch = async (flagId) => {
  const result = await prisma.flagConfig.updateMany({
    where: {
      flagId: flagId,
    },
    data: {
      isEnabled: false,
    },
  });
  await deleteCache(`flag-config:${flagId}`);
  return {
    success: true,
    message: "Kill switch activated successfully",
    disabledConfigurations: result.count,
  };
};
