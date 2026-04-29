const express = require('express');
const app = express();
const port = process.env.PORT || 4545;

app.get('/', (req, res) => {
  res.send('MohSin you will succeed in DevOps');
});

app.listen(port, () => {
  console.log(`App listening at http://localhost:${port}`);
});
