@EndUserText.label: 'Dialog box to create characteristic'
define abstract entity ZA_CharacteristicCreateInput
{
  @EndUserText.label: 'Characteristic'
  CharacteristicCode : abap.char(4);
  @EndUserText.label : 'Description'
  Description        : abap.char(50);
  @EndUserText.label : 'Long Description'
  LongDescription    : abap.char(255);
  @EndUserText.label : 'Multiple Iterations'
  MultipleIterations : abap_boolean;
  ModeCode           : abap.char(1);
  @EndUserText.label: 'Temporary MRC?'
  IsTemporary        : abap_boolean;

}
