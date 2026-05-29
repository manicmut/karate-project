Feature: Login UI

  Background:
    * configure driver = { type: '#(browser)', headless: true }
    * driver uiBaseUrl + '/login'

  Scenario: Successful login
    * input('#username', 'testuser')
    * input('#password', 'password123')
    * click('button[type=submit]')
    * waitForUrl('/dashboard')
    * match driver.title contains 'Dashboard'

  Scenario: Failed login with invalid credentials
    * input('#username', 'wronguser')
    * input('#password', 'wrongpass')
    * click('button[type=submit]')
    * waitFor('.error-message')
    * match text('.error-message') contains 'Invalid credentials'
