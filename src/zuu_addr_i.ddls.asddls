@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface entity for Address'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZUU_ADDR_I
  as select from zuu_addr
  association     to parent ZUU_CONT_I as _Cont on $projection.ContUuid = _Cont.ContUuid
  association [1] to ZUU_BP_I          as _BP   on $projection.BpUuid = _BP.BpUuid
{
  key addr_uuid             as AddrUuid,
      bp_uuid               as BpUuid,
      cont_uuid             as ContUuid,
      street1               as Street1,
      street2               as Street2,
      city                  as City,
      state                 as State,
      country               as Country,
      zipcode               as Zipcode,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,

      _Cont,
      _BP
}
