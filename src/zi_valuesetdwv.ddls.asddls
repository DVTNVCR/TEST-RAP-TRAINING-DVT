@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Set Interface View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ValueSetDwv
  as select from zzt_rap_vset
{
  key valueset_uuid      as ValueSetUUID,
      valueset           as ValueSet,
      valueset_code_size as ValueSetCodeSize,
      isac               as IsacRelevant,
      description        as Description,
      is_temporary       as IsTemporary,
      created_by         as CreatedBy,
      created_at         as CreatedAt,
      last_changed_by    as LastChangedBy,
      last_changed_at    as LastChangedAt,
      local_last_changed as LocalLastChanged
}
