Feature:
To test home page
Scenario:To verify article object structure
Given url 'https://conduit-api.bondaracademy.com/api/articles?limit=10&offset=0'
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
        favoritesCount: '#number'
      }
      """
