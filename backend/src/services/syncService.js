import prisma from "../config/database.js";
import { setCache } from "./cacheService.js";

export const getAllFlagConfigurations = async () => {
  const configs = await prisma.flagConfig.findMany({
    include: {
      environment: true,
      rules: true,
      overrides: true,
    },
  });

  return configs;
};

export const groupConfigsByFlag = (configs) => {
  const groupedConfigs = new Map();

  for (const config of configs) {
    if (!groupedConfigs.has(config.flagId)) {
      groupedConfigs.set(config.flagId, []);
    }

    groupedConfigs.get(config.flagId).push(config);
  }

  return groupedConfigs;
};

export const syncConfigsToCache = async (groupedConfigs) => {
  for (const [flagId, configs] of groupedConfigs) {
    await setCache(`flag-config:${flagId}`, configs);
  }

  return {
    success: true,
    message: "Configurations synchronized successfully",
    syncedFlags: groupedConfigs.size,
  };
};

export const syncAllConfigurations = async () => {
  const configs = await getAllFlagConfigurations();

  const groupedConfigs = groupConfigsByFlag(configs);

  const result = await syncConfigsToCache(groupedConfigs);

  return result;
};
