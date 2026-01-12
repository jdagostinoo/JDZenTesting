// ===============================
// Aikido Zen – Full Demo Setup
// ===============================

// 1. Include Zen BEFORE anything else
const Zen = require('@aikidosec/firewall');

const express = require('express');
const app = express();

// 2. Middleware to attach business context
// (normally this would come after auth)
app.use((req, res, next) => {

  // Simulated authenticated user
  Zen.setUser({
    id: "demo-user-1",
    name: "Demo User"
  });

  // Simulated business group / tenant
  Zen.setRateLimitGroup({
    id: "demo-company-1"
  });

  next();
});

// 3. Add Zen middleware as early as possible
Zen.addExpressMiddleware(app);

// 4. Sample endpoint
app.get('/user', (req, res) => {
  res.json({
    status: "ok",
    message: "Aikido Zen rate limit demo endpoint"
  });
});

// 5. Start server
app.listen(3000, () => {
  console.log("Demo app running on http://localhost:3000");
});
