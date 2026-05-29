function fn() {
  var env = karate.env;
  if (!env) env = 'dev';

  var config = {
    env: env,
    baseUrl: '',
    uiBaseUrl: '',
    browser: karate.properties['browser'] || 'chrome',
    email: '',
    password: ''
  };

  if (env == 'dev') {
    config.baseUrl = 'https://conduit-api.bondaracademy.com/api';
    config.uiBaseUrl = 'https://conduit.bondaracademy.com';
    config.email = 'karate@karate12.com';
    config.password = 'karate@123';
  } else if (env == 'staging') {
    config.baseUrl = 'https://conduit-api.bondaracademy.com/api';
    config.uiBaseUrl = 'https://conduit.bondaracademy.com';
    config.email = 'karate@karate12.com';
    config.password = 'karate@123';
  } else if (env == 'prod') {
    config.baseUrl = 'https://conduit-api.bondaracademy.com';
    config.uiBaseUrl = 'https://conduit.bondaracademy.com';
    config.email = 'karate@karate12.com';
    config.password = 'karate@123';
  }

  var tokenResponse = karate.callSingle('classpath:helpers/createToken.feature', config);
  config.accessToken = tokenResponse.authtoken;

  karate.configure('report', { showLog: true });
  karate.log('Environment:', env, '| Base URL:', config.baseUrl);
  return config;
}
