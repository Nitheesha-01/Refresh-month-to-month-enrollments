@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface entity for Contract'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZUJJ_CONT_I
  as select from zujj_cont as C

  composition [0..*] of ZUJJ_ADDR_I    as _Address
  association to parent ZUJJ_BP_I as _BP on $projection.BpUuid = _BP.BpUuid

  //  " Status value help (ACT / CAN / SUS)
  association [0..1] to ZUJJ_STATUS_VH as _StatusVH on $projection.Status = _StatusVH.Status

{
  key C.contract_uuid         as ContractUuid,
      C.bp_uuid               as BpUuid,
      C.contract_id           as ContractId,
      C.model                 as Model,
      C.serial                as Serial,
      @Consumption.valueHelpDefinition: [{
        entity: { name: 'ZUJJ_STATUS_VH', element: 'Status' }
      }]
      @ObjectModel.text.element: ['StatusText']
      C.status                as Status,

      _StatusVH.StatusText    as StatusText,

      case C.status
        when 'ACT' then 3
        when 'CAN' then 1
        when 'SUS' then 2
        else            0
      end                     as StatusCriticality,

      C.enrolledon            as Enrolledon,
      C.cancelledon           as Cancelledon,
      C.suspendstart          as Suspendstart,
      C.suspendend            as Suspendend,
      C.local_last_changed_at as LocalLastChangedAt,

      _Address,
      _BP,
      _StatusVH
}
