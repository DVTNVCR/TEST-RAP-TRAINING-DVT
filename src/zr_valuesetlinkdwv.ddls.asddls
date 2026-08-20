@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root view Char Assocation'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZR_ValueSetLinkDwv
  as select from zzt_rap_associat
  association to parent ZR_CharacteristicDwv as _Characteristic
    on $projection.CharacteristicUuid = _Characteristic.CharacteristicUUID
    
  association [0..1] to ZI_ValueSetDwv as _ValueSetLink
   on $projection.ValuesetUuid = _ValueSetLink.ValueSetUUID
{
  key association_uuid    as AssociationUuid,
      sequence            as Sequence,
      characteristic_uuid as CharacteristicUuid,
      valueset_uuid       as ValuesetUuid,
      characteristic_code as CharacteristicCode,
      valueset            as Valueset,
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
      
      _Characteristic,
      _ValueSetLink
}
