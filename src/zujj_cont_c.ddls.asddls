@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption entity for Contract'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZUJJ_CONT_C
  as projection on ZUJJ_CONT_I
{
  key ContractUuid,
      BpUuid,
      ContractId,
      Model,
      Serial,
      @Consumption.valueHelpDefinition: [{
        entity: { name: 'ZUJJ_STATUS_VH', element: 'Status' }
      }]   
      Status,
      StatusText,
      StatusCriticality,
      Enrolledon,
      Cancelledon,
      Suspendstart,
      Suspendend,
      LocalLastChangedAt,
      /* Associations */
      _Address : redirected to composition child ZUJJ_ADDR_C,
      _BP      : redirected to parent ZUJJ_BP_C,
      _StatusVH
}
