Feature: Actualizar nombre y estatus de la mascota

Scenario: Modificar mascota
  * def petUpdated = 
  """
  {
    "id": 123456,
    "name": "Max",
    "status": "sold"
  }
  """
  Given url 'https://petstore.swagger.io/v2/pet'
  And request petUpdated
  When method put
  Then status 200
  And match response.name == "Max"
  And match response.status == "sold"
