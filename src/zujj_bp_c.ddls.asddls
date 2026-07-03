@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption entity for BP'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZUJJ_BP_C
  provider contract transactional_query
  as projection on ZUJJ_BP_I
{
  key BpUuid,
      Bpnumber,
      Firstname,
      Lastname,
      Email,
      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      /* Associations */
      _ActiveContracts,
      _CancelledContracts,
      _Contract : redirected to composition child ZUJJ_CONT_C,
      _SuspendedContracts
      
}
