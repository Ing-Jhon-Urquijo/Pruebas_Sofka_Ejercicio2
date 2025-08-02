Feature: Consultar mascota por estatus

Scenario: Obtener mascotas con estatus "sold"
  Given url 'https://petstore.swagger.io/v2/pet/findByStatus'
  And param status = 'sold'
  When method get
  Then status 200
  And match each response[*].status contains 'sold'
