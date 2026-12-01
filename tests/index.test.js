const { describe, it } = require('node:test');
const assert = require('node:assert/strict');
const request = require('supertest');

const app = require('../index');

describe('Codingwale Node.js Application', () => {

    it('GET / should return Hello Codingwale', async () => {

        const response = await request(app).get('/');

        assert.equal(response.statusCode, 200);

        assert.match(response.text, /Hello Codingwale/);

    });

    it('GET /health should return application health', async () => {

        const response = await request(app).get('/health');

        assert.equal(response.statusCode, 200);

        assert.equal(response.body.status, 'success');

        assert.equal(response.body.message, 'Application is healthy');

    });

});