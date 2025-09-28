const express = require("express");
const bodyParser = require("body-parser");
const { processRequest } = require("./src/app");

const app = express();
app.use(bodyParser.json());

app.post("/", async (req, res) => {
  const result = await processRequest(req.body);
  res.status(result.statusCode).send(result.body);
});

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`Server running at http://localhost:${port}`));
