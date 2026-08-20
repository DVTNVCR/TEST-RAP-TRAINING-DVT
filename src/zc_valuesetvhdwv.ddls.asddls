@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Set Value Help'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity ZC_ValueSetVhDwv
  as select from ZI_ValueSetDwv
{
  key ValueSetUUID,
      @Semantics.text: true
      @Search.defaultSearchElement: true
      ValueSet,
      @Search.defaultSearchElement: true
      Description,
      ValueSetCodeSize,
      IsacRelevant,
      IsTemporary
}
