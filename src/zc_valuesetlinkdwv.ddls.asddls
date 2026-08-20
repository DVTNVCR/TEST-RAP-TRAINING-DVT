@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Compostion view for DWV Value Link'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_ValueSetLinkDwv
  as projection on ZR_ValueSetLinkDwv
{
  key AssociationUuid,
      Sequence,
      CharacteristicUuid,
      ValuesetUuid,
      CharacteristicCode,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZC_ValueSetVhDwv', element: 'ValueSet' },
       additionalBinding: [{ localElement: 'ValuesetUuid', element: 'ValueSetUUID', usage: #RESULT }]  }]
      Valueset,
      IsTemporary,
      CreatedBy,
      CreatedAt,
      LastChangedAt,
      LastChangedBy,
      LocalLastChanged,
      /* Associations */
      _Characteristic : redirected to parent ZC_CharacteristicDwv
}
