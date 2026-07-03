@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption entity for Address'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZUJJ_ADDR_C
  as projection on ZUJJ_ADDR_I
{
  key AddrUuid,
      BpUuid,
      ContractUuid,
      AddrId,
      Street1,
      Street2,
      City,
      State,
      Country,
      Zipcode,
      LocalLastChangedAt,
      /* Associations */
      _Contract : redirected to parent ZUJJ_CONT_C,
      _BP: redirected to ZUJJ_BP_C 
}
