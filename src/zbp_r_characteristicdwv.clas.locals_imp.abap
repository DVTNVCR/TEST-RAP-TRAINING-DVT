CLASS lhc_ZR_CharacteristicDwv DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Characteristic RESULT result.
    METHODS precheck_create FOR PRECHECK
      IMPORTING entities FOR CREATE Characteristic.

    METHODS precheck_update FOR PRECHECK
      IMPORTING entities FOR UPDATE Characteristic.

    METHODS syncCodeToValueSetLinks FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Characteristic~syncCodeToValueSetLinks.

    METHODS validateCharacteristicCode FOR VALIDATE ON SAVE
      IMPORTING keys FOR Characteristic~validateCharacteristicCode.

    METHODS Characteristic_Code_exist
      IMPORTING
                characteristic_code TYPE zzt_rap_char-characteristic_code
                characteristic_uuid TYPE zzt_rap_char-characteristic_uuid OPTIONAL
      RETURNING VALUE(result)       TYPE abap_boolean.

ENDCLASS.

CLASS lhc_ZR_CharacteristicDwv IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD precheck_create.
    LOOP AT entities ASSIGNING FIELD-SYMBOL(<entity>).
      IF <entity>-%control-CharacteristicCode <> if_abap_behv=>mk-on.
        CONTINUE.
      ENDIF.

      IF characteristic_code_exist( characteristic_code = <entity>-CharacteristicCode ) = abap_false.
        CONTINUE.
      ENDIF.

      APPEND VALUE #( %cid = <entity>-%cid ) TO failed-characteristic.

      APPEND VALUE #( %cid = <entity>-%cid
                      %element-CharacteristicCode = if_abap_behv=>mk-on
                      %msg = new_message( id = 'ZRAP_MSG_DWV'
                                          number = '001'
                                          severity = if_abap_behv_message=>severity-error
                                          v1 = <entity>-CharacteristicCode
                                         )
                    ) TO reported-characteristic.


    ENDLOOP.
  ENDMETHOD.

  METHOD precheck_update.
    LOOP AT entities ASSIGNING FIELD-SYMBOL(<entity>).
      IF <entity>-%control-CharacteristicCode <> if_abap_behv=>mk-on.
        CONTINUE.
      ENDIF.

      IF characteristic_code_exist( characteristic_code = <entity>-CharacteristicCode
                                    characteristic_uuid = <entity>-CharacteristicUUID
                                  ) = abap_false.
        CONTINUE.
      ENDIF.

      APPEND VALUE #( %tky = <entity>-%tky ) TO failed-characteristic.

      APPEND VALUE #( %tky = <entity>-%tky
                      %element-CharacteristicCode = if_abap_behv=>mk-on
                      %msg = new_message( id = 'ZRAP_MSG_DWV'
                                          number = '001'
                                          severity = if_abap_behv_message=>severity-error
                                          v1 = <entity>-CharacteristicCode
                                         )
                    ) TO reported-characteristic.


    ENDLOOP.
  ENDMETHOD.

  METHOD syncCodeToValueSetLinks.
    READ ENTITIES OF ZR_CharacteristicDwv IN LOCAL MODE
      ENTITY Characteristic
        FIELDS ( CharacteristicCode )
        WITH CORRESPONDING #( keys )
      RESULT DATA(chars).

    READ ENTITIES OF ZR_CharacteristicDwv IN LOCAL MODE
      ENTITY Characteristic BY \_ValueSetLink
        FIELDS ( CharacteristicUuid CharacteristicCode )
        WITH CORRESPONDING #( keys )
      RESULT DATA(links).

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

  METHOD validateCharacteristicCode.
    READ ENTITIES OF ZR_CharacteristicDwv IN LOCAL MODE
      ENTITY Characteristic
        FIELDS ( CharacteristicCode )
        WITH CORRESPONDING #( keys )
      RESULT DATA(chars).

    LOOP AT chars ASSIGNING FIELD-SYMBOL(<char>).
      APPEND VALUE #( %tky = <char>-%tky
                      %state_area = 'VALIDATE_CODE'
                    ) TO reported-characteristic.

      IF <char>-CharacteristicCode IS INITIAL.
        APPEND VALUE #( %tky = <char>-%tky ) TO failed-characteristic.

        APPEND VALUE #( %tky = <char>-%tky
                        %state_area = 'VALIDATE_CODE'
                        %element-CharacteristicCode = if_abap_behv=>mk-on
                        %msg = new_message( id = 'ZRAP_MSG_DWV'
                                            number = '002'
                                            severity = if_abap_behv_message=>severity-error
                                          )
                      ) TO reported-characteristic.

        CONTINUE.
      ENDIF.

      DATA(occurences) = REDUCE i( INIT n = 0
                                   FOR other IN chars
                                   WHERE ( CharacteristicCode = <char>-CharacteristicCode )
                                   NEXT n = n + 1 ).

      IF occurences <= 1 AND Characteristic_Code_exist( characteristic_code = <char>-CharacteristicCode
                                                        characteristic_uuid = <char>-CharacteristicUUID ) = abap_false.


        CONTINUE.
      ENDIF.

      APPEND VALUE #( %tky = <char>-%tky ) TO failed-characteristic.

      APPEND VALUE #( %tky = <char>-%tky
                      %state_area = 'VALIDATE_CODE'
                      %element-CharacteristicCode = if_abap_behv=>mk-on
                      %msg = new_message( id = 'ZRAP_MSG_DWV'
                                          number = '001'
                                          severity = if_abap_behv_message=>severity-error
                                          v1 = <char>-CharacteristicCode
                                        )
                      ) TO reported-characteristic.

    ENDLOOP.

  ENDMETHOD.

  METHOD characteristic_code_exist.
    result = abap_false.

    IF characteristic_code IS INITIAL.
      RETURN.
    ENDIF.

    SELECT SINGLE FROM ZR_CharacteristicDwv
     FIELDS CharacteristicUUID
     WHERE CharacteristicCode = @characteristic_code
       AND CharacteristicUUID <> @characteristic_uuid
     INTO @DATA(uuid_exist).

    Result = xsdbool( uuid_exist IS NOT INITIAL ).
  ENDMETHOD.

ENDCLASS.
