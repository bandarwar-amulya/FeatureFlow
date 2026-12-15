import redisClient from "./redisClient.js";

//retrieve the data from postgresql
export const getCache = async (key) => {
  const data = await redisClient.get(key);

  return data ? JSON.parse(data) : null;
};
//store the data from postgresql to redis
export const setCache = async (key, value, expiration = 3600) => {
  await redisClient.set(key, JSON.stringify(value), {
    EX: expiration,
  });
};
//delete the old data
export const deleteCache = async (key) => {
  await redisClient.del(key);
};
