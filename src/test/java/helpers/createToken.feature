Feature: create toke

Scenario: create a token
* url baseUrl
    Given path '/users/login'
    And request { "user":{"email":"#(email)","password":"#(password)"} }
    When method POST
    Then status 200
    * def authtoken = response.user.token