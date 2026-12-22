const { exec } = require('child_process');

function calculate(userInput) {
  return eval(userInput);
}

function ping(userInput) {
  exec('ping ' + userInput);
}

module.exports = { calculate, ping };
