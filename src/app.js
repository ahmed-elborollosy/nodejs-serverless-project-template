async function processRequest(input) {
  return {
    statusCode: 200,
    body: JSON.stringify({ message: "Hello World!", input }),
  };
}
module.exports = { processRequest };
