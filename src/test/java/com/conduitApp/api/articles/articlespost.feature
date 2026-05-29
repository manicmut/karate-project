@articlespost
Feature: Article post API

  Background:
    * url baseUrl
    * def token = accessToken
    * print 'Token value:', token

Scenario: Post and delete a new article
    * def title = 'test-article-' + java.util.UUID.randomUUID()
    Given path '/articles'
    And header Authorization = 'Token ' + token
    And request { "article": { "title": "#(title)", "description": "test1", "body": "test1", "tagList": ["test1test"] } }
    When method POST
    Then status 201
    And match response.article.slug == '#string'
    And assert response.article.slug.contains(title.toLowerCase())
    * def articleId = response.article.slug
    * print 'Captured article slug:', articleId
    
    # Delete the created article    
    Given path '/articles/' + articleId
    And header Authorization = 'Token ' + token
    When method DELETE
    Then status 204
    * print 'Deleted article with slug:', articleId

    #verify deletion by trying to get the deleted article
    Given path '/articles/' + articleId
    When method GET
    Then status 404
    
