Feature: Tags API

  Background:
    * url baseUrl + '/api'

  Scenario: Get all tags
    Given path 'tags'
    When method GET
    Then status 200
    And match response == { tags: '#[]' }

  Scenario: Verify tags are strings
    Given path 'tags'
    When method GET
    Then status 200
    And match each response.tags == '#string'
