Feature: Consultar la mascota ingresada por ID

Scenario: Obtener mascota por ID
  Given url 'https://petstore.swagger.io/v2/pet/123456'
  When method get
  Then status 200
  And match response.name == "Firulais"
