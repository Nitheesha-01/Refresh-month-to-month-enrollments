@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface entity for Address'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZUJJ_ADDR_I
  as select from zujj_addr
  association to parent ZUJJ_CONT_I as _Contract on $projection.ContractUuid = _Contract.ContractUuid
  association[1] to ZUJJ_BP_I as _BP on $projection.BpUuid = _BP.BpUuid 
{
  key addr_uuid             as AddrUuid,
      bp_uuid               as BpUuid,
      contract_uuid         as ContractUuid,
      addr_id               as AddrId,
      street1               as Street1,
      street2               as Street2,
      city                  as City,
      state                 as State,
      country               as Country,
      zipcode               as Zipcode,
      local_last_changed_at as LocalLastChangedAt,

      _Contract, 
      _BP
}
