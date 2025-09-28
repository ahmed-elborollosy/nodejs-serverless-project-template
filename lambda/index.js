const { processRequest } = require("./src/app");

exports.handler = async (event) => {
  const input = event.body ? JSON.parse(event.body) : event;
  return processRequest(input);
};
