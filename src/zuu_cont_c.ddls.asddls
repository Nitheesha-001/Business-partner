@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption Entity for Contract'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZUU_CONT_C
  as projection on ZUU_CONT_I
{
  key ContUuid,
      BpUuid,
      Bpnumber,
      Model,
      Serial,
      Country,
      Enrolledon,
      Cancelledon,
      Status,
      SuspendStart,
      SuspendEnd,
      LastChangedAt,
      LocalLastChangedAt,
      /* Associations */
      _Addr : redirected to composition child ZUU_ADDR_C,
      _BP   : redirected to parent ZUU_BP_C
}
