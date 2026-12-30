const { defineConfig } = require("cypress");

module.exports = defineConfig({
  defaultBrowser: 'chrome',
  e2e: {
    baseUrl: 'https://lms.experimente5.happlearning.com.br',// implement node event listeners here
    //retries: 2, //2 tentativas de execução
    setupNodeEvents(on, config) {
      
    },
  },
});
