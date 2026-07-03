@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface entity for BP'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZUJJ_BP_I
  as select from zujj_bp as B

  composition [0..*] of ZUJJ_CONT_I as _Contract

  association [0..*] to ZUJ_CONT_I  as _ActiveContracts    on  $projection.BpUuid      = _ActiveContracts.BpUuid
                                                           and _ActiveContracts.Status = 'ACT'

  association [0..*] to ZUJ_CONT_I  as _CancelledContracts on  $projection.BpUuid         = _CancelledContracts.BpUuid
                                                           and _CancelledContracts.Status = 'CAN'

  association [0..*] to ZUJ_CONT_I  as _SuspendedContracts on  $projection.BpUuid         = _SuspendedContracts.BpUuid
                                                           and _SuspendedContracts.Status = 'SUS'

{
  key B.bp_uuid               as BpUuid,
      B.bpnumber              as Bpnumber,
      B.firstname             as Firstname,
      B.lastname              as Lastname,
      B.email                 as Email,
      B.local_created_by      as LocalCreatedBy,
      B.local_created_at      as LocalCreatedAt,
      B.local_last_changed_by as LocalLastChangedBy,
      B.local_last_changed_at as LocalLastChangedAt,
      B.last_changed_at       as LastChangedAt,

      _Contract,
      _ActiveContracts,
      _CancelledContracts,
      _SuspendedContracts // Make association public
}
