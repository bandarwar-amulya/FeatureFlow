import { Server } from "socket.io";

let io;

export const initializeRealtime = (httpServer) => {
  io = new Server(httpServer, {
    cors: {
      origin: "*",
    },
  });

  io.on("connection", (socket) => {
    console.log("Client connected:", socket.id);

    socket.on("disconnect", () => {
      console.log("Client disconnected:", socket.id);
    });
  });

  console.log("Socket.IO server initialized");

  return io;
};

export const emitFlagUpdate = (flagData) => {
  if (!io) {
    throw new Error("Socket.IO has not been initialized");
  }

  io.emit("flag-updated", flagData);
};
