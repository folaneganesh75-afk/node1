// const express = require('express')
// const app = express()
// const port = 3000

// app.get('/', (req, res) => {
//   res.send('<h1>Hello Codingwale -- GithubAction - Docker Deployment.</h1>')
// })

// app.listen(port,'0.0.0.0', () => {
//   console.log(`Example app listening on port ${port}`)
// })

const express = require('express');

const app = express();

const port = process.env.PORT || 3000;

app.get('/', (req, res) => {
    res.send('<h1> Hello Argo Cd...Thank you Akash!!!</h1>');
});

app.get('/health', (req, res) => {
    res.status(200).json({
        status: 'success',
        message: 'Application is healthy'
    });
});

if (require.main === module) {
    app.listen(port, '0.0.0.0', () => {
        console.log(`Example app listening on port ${port}`);
    });
}

module.exports = app;
