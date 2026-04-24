import express from "express";

const app = express();
const port = process.env.PORT || 8080;

app.get("/", (_req, res) => {
  res.json({
    service: "javascript",
    status: "ok",
    config: {
      database_url: process.env.DATABASE_URI || "",
      redis_endpoint: process.env.REDIS_ENDPOINT || ""
    }
  });
});

app.listen(port, () => {
  console.log(`javascript service listening on ${port}`);
});
