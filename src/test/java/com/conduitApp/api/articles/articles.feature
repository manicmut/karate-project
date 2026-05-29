@articles @regression
Feature: Articles API

  Background:
    * url baseUrl + '/api'

  @smoke
  Scenario: Get articles with default pagination
    Given path 'articles'
    And params { limit: 10, offset: 0 }
    When method GET
    Then status 200
    And match response == { articles: '#[]', articlesCount: '#number' }
    And assert response.articles.length <= 10

  Scenario: Verify article object structure
    Given path 'articles'
    And params { limit: 10, offset: 0 }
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
