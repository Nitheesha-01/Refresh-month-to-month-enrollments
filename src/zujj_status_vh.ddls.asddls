@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Data definition for status'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity ZUJJ_STATUS_VH
  as select from zuj_status_t

{
      @Search.defaultSearchElement: true
  key status      as Status,
      @Search.defaultSearchElement: true
      status_text as StatusText
}
