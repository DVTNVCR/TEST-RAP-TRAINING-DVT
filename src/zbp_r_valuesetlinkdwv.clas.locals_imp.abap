CLASS lhc_zr_valuesetlinkdwv DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS setCharacteristicCode FOR DETERMINE ON MODIFY
      IMPORTING keys FOR ValueSetLink~setCharacteristicCode.

ENDCLASS.

CLASS lhc_zr_valuesetlinkdwv IMPLEMENTATION.

  METHOD setCharacteristicCode.
    READ ENTITIES OF ZR_CharacteristicDwv IN LOCAL MODE
      ENTITY ValueSetLink
        FIELDS ( CharacteristicUuid CharacteristicCode )
        WITH CORRESPONDING #( keys )
      RESULT DATA(links).


    READ ENTITIES OF ZR_CharacteristicDwv IN LOCAL MODE
     ENTITY ValueSetLink BY \_Characteristic
       FIELDS ( CharacteristicCode )
       WITH CORRESPONDING #( keys )
     RESULT DATA(chars).

    DATA links_to_update TYPE TABLE FOR UPDATE ZR_CharacteristicDwv\\ValueSetLink.

    LOOP AT links ASSIGNING FIELD-SYMBOL(<link>).
      DATA(char_code) = VALUE #( chars[ CharacteristicUUID = <link>-CharacteristicUuid
                                        %is_draft = <link>-%is_draft
                                      ]-CharacteristicCode OPTIONAL ).

      IF <link>-CharacteristicCode = char_code.
        CONTINUE.
      ENDIF.

      APPEND VALUE #( %tky = <link>-%tky
                      CharacteristicCode = char_code
                      %control-CharacteristicCode = if_abap_behv=>mk-on
                    ) TO links_to_update.

    ENDLOOP.

    IF links_to_update IS INITIAL.
      RETURN.
    ENDIF.

    MODIFY ENTITIES OF ZR_CharacteristicDwv IN LOCAL MODE
      ENTITY ValueSetLink
        UPDATE FIELDS ( CharacteristicCode )
        WITH links_to_update
      REPORTED DATA(update_reported).
  ENDMETHOD.

ENDCLASS.
