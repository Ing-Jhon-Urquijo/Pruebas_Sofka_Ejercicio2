Feature: Añadir una mascota a la tienda

Scenario: Crear nueva mascota
  * def pet = 
  """
  {
    "id": 123456,
    "name": "Firulais",
    "status": "available"
  }
  """
  Given url 'https://petstore.swagger.io/v2/pet'
  And request pet
  When method post
  Then status 200
  And match response.name == "Firulais"
