@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption Entity for BP'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZUU_BP_C
  provider contract transactional_query
  as projection on ZUU_BP_I
{
  key BpUuid,
      Firstname,
      Lastname,
      Email,
      LastChangedAt,
      LocalLastChangedAt,
      /* Associations */
      _Cont : redirected to composition child ZUU_CONT_C
}
