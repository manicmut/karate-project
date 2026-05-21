Feature: Articles API

  Background:
    * url baseUrl + '/api'

  Scenario: Get articles with default pagination
    Given path 'articles'
    And param limit = 10
    And param offset = 0
    When method GET
    Then status 200
    And match response == { articles: '#[]', articlesCount: '#number' }
    And match response.articles.length <= 10

  Scenario: Verify article object structure
    Given path 'articles'
    And param limit = 10
    And param offset = 0
    When method GET
    Then status 200
    And match each response.articles contains
      """
      {
        slug: '#string',
        title: '#string',
        description: '#string',
        body: '#string',
        tagList: '#[]',
        createdAt: '#string',
        updatedAt: '#string',
        favorited: '#boolean',
        favoritesCount: '#number',
        author: '#object'
      }
      """
