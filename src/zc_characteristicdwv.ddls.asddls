@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Compostion view for DWV Chars'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_CharacteristicDwv
  provider contract transactional_query
  as projection on ZR_CharacteristicDwv
{
  key CharacteristicUUID,
      CharacteristicCode,
      Description,
      LongDescription,
      MultipleIterations,
      ModeCode,
      IsTemporary,      
      CreatedBy,      
      CreatedAt,      
      LastChangedAt,      
      LastChangedBy,
      LocalLastChanged,
      /* Associations */
      _ValueSetLink: redirected to composition child ZC_ValueSetLinkDwv
}
