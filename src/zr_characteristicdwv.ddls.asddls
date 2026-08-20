@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root view DWV Chars'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_CharacteristicDwv
  as select from zzt_rap_char as Characteristic
  composition [0..*] of ZR_ValueSetLinkDwv as _ValueSetLink

{
  key characteristic_uuid as CharacteristicUUID,
      characteristic_code as CharacteristicCode,
      description         as Description,
      long_description    as LongDescription,
      multiple_iterations as MultipleIterations,
      mode_code           as ModeCode,
      is_temporary        as IsTemporary,
      @Semantics.user.createdBy: true
      created_by          as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at          as CreatedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at     as LastChangedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by     as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed  as LocalLastChanged,
      
      _ValueSetLink
}
