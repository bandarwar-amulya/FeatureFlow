import cron from "node-cron";
import { syncAllConfigurations } from "../services/syncService.js";

export const startSyncJob = () => {
  cron.schedule("* * * * *", async () => {
    try {
      console.log("Starting scheduled sync...");

      const result = await syncAllConfigurations();

      console.log("Scheduled Sync Result:", result);
    } catch (error) {
      console.error("Scheduled Sync Failed:", error);
    }
  });

  console.log("Background Sync Job started");
};
