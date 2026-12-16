import express from "express";
import { monitoringController } from "./monitoringController.js";

const router = express.Router();

router.get("/health", monitoringController);

export default router;
