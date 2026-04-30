@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface entity for BP'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZUU_BP_I
  as select from zuu_bp
  composition [0..*] of ZUU_CONT_I as _Cont
{
  key bp_uuid               as BpUuid,
      firstname             as Firstname,
      lastname              as Lastname,
      email                 as Email,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,

      _Cont // Make association public
}
