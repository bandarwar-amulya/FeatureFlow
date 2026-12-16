import { getSystemHealth } from "../services/monitoringService.js";

export const monitoringController = async (req, res) => {
  try {
    const health = await getSystemHealth();

    const statusCode = health.status === "healthy" ? 200 : 503;

    return res.status(statusCode).json({
      success: health.status === "healthy",
      data: health,
    });
  } catch (error) {
    console.error("Monitoring Error:", error);

    return res.status(500).json({
      success: false,
      message: "Failed to retrieve system health",
    });
  }
};
