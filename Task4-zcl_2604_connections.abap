CLASS zcl_2604_connections DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS get_connections
        IMPORTING
            i_departure TYPE /dmo/airport_from_id
        RETURNING VALUE(r_connections) TYPE zcert_connections.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_2604_connections IMPLEMENTATION.

    METHOD get_connections.

       SELECT
            carrier_id ,
            airport_from_id,
            airport_to_id
            FROM /dmo/connection
            WHERE airport_to_id = @i_departure
            INTO CORRESPONDING FIELDS OF TABLE @r_connections.

       LOOP AT r_connections ASSIGNING FIELD-SYMBOL(<connection>).
            <connection>-airport_via_id = '-'.
       ENDLOOP.

       SELECT
        c1~carrier_id ,
        c1~airport_from_id,
        c2~airport_to_id,
        c1~airport_to_id AS airport_via_id
        FROM /dmo/connection AS c1
        INNER JOIN /dmo/connection AS c2
            ON c2~carrier_id = c1~carrier_id
            AND c2~airport_from_id = c1~airport_to_id
        WHERE c1~airport_from_id =  @i_departure
            AND c2~airport_to_id <> @i_departure
        APPENDING CORRESPONDING FIELDS OF TABLE @r_connections.

    ENDMETHOD.

ENDCLASS.