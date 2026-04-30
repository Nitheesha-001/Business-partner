@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption Entity for Address'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZUU_ADDR_C
  as projection on ZUU_ADDR_I
{
  key AddrUuid,
      BpUuid,
      ContUuid,
      Street1,
      Street2,
      City,
      State,
      Country,
      Zipcode,
      LastChangedAt,
      LocalLastChangedAt,
      /* Associations */
      _BP   : redirected to ZUU_BP_C,
      _Cont : redirected to parent ZUU_CONT_C
}
