function fn() {
  var env = karate.env;
  if (!env) env = 'dev';

  var config = {
    env: env,
    baseUrl: '',
    uiBaseUrl: '',
    browser: karate.properties['browser'] || 'chrome'
  };

  if (env == 'dev') {
    config.baseUrl = 'https://conduit-api.bondaracademy.com';
    config.uiBaseUrl = 'https://conduit.bondaracademy.com';
  } else if (env == 'staging') {
    config.baseUrl = 'https://conduit-api.bondaracademy.com';
    config.uiBaseUrl = 'https://conduit.bondaracademy.com';
  } else if (env == 'prod') {
    config.baseUrl = 'https://conduit-api.bondaracademy.com';
    config.uiBaseUrl = 'https://conduit.bondaracademy.com';
  }

  karate.log('Environment:', env, '| Base URL:', config.baseUrl);
  return config;
}
