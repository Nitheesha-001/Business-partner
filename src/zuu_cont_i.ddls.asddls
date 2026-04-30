@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface Entity for Contract'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZUU_CONT_I
  as select from zuu_cont
  composition [0..*] of ZUU_ADDR_I as _Addr
  association to parent ZUU_BP_I   as _BP on $projection.BpUuid = _BP.BpUuid
{
  key cont_uuid             as ContUuid,
      bp_uuid               as BpUuid,
      bpnumber              as Bpnumber,
      model                 as Model,
      serial                as Serial,
      country               as Country,
      enrolledon            as Enrolledon,
      cancelledon           as Cancelledon,
      status                as Status,
      suspend_start         as SuspendStart,
      suspend_end           as SuspendEnd,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,

      _BP,
      _Addr
}
