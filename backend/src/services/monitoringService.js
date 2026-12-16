import prisma from "../config/database.js";
import redisClient from "./redisClient.js";

export const checkDatabase = async () => {
  try {
    await prisma.$queryRaw`SELECT 1`;

    return {
      status: "healthy",
      message: "Database is connected",
    };
  } catch (error) {
    return {
      status: "unhealthy",
      message: "Database connection failed",
    };
  }
};

export const checkRedis = async () => {
  try {
    await redisClient.ping();

    return {
      status: "healthy",
      message: "Redis is connected",
    };
  } catch (error) {
    return {
      status: "unhealthy",
      message: "Redis connection failed",
    };
  }
};

export const getSystemHealth = async () => {
  const [database, redis] = await Promise.all([checkDatabase(), checkRedis()]);

  return {
    status:
      database.status === "healthy" && redis.status === "healthy"
        ? "healthy"
        : "unhealthy",

    services: {
      database,
      redis,
    },
  };
};
