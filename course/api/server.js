const express = require("express");
const { createClient } = require("redis");

const app = express();
const PORT = process.env.PORT || 3000;
const REDIS_HOST = process.env.REDIS_HOST || "localhost";
const REDIS_PORT = readRedisPort(process.env.REDIS_PORT);

const redisClient = createClient({
  url: `redis://${REDIS_HOST}:${REDIS_PORT}`,
  disableOfflineQueue: true,
  socket: { connectTimeout: 2000 }
});
redisClient.on("error", () => console.error("redis_client_error"));
// 연결은 요청마다 만들지 않고 백그라운드에서 한 번 시작합니다.
redisClient.connect().catch(() => console.error("redis_connect_failed"));

app.get("/", (req, res) => {
  res.json({ message: "FlowBoard API", redisHost: REDIS_HOST });
});

app.get("/health", (req, res) => {
  res.json({ status: "ok" });
});

app.get("/ready", (req, res) => {
  res.status(redisClient.isReady ? 200 : 503).json({ ready: redisClient.isReady });
});

// Redis에 연결해 방문 횟수를 1 증가시키고 반환한다.
// Chapter 6에서는 이 엔드포인트를 호출하면 Redis가 아직 없어 오류가 발생하는 것이
// 정상이다. Chapter 7에서 Redis Container를 연결하면 정상 동작한다.
app.get("/api/count", async (req, res) => {
  try {
    if (!redisClient.isReady) {
      return res.status(503).json({ error: "서비스가 아직 준비되지 않았습니다" });
    }
    const count = await redisClient.incr("visit-count");
    res.json({ count });
  } catch {
    console.error("redis_command_failed");
    res.status(500).json({ error: "요청을 처리할 수 없습니다" });
  }
});

app.listen(PORT, () => {
  console.log(`API server listening on port ${PORT}`);
});

function readRedisPort(value = "6379") {
  if (!/^\d+$/.test(value) || Number(value) < 1 || Number(value) > 65535) {
    console.error("redis_port_invalid");
    process.exit(1);
  }
  return Number(value);
}
