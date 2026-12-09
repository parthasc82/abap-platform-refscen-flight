CLASS zcl_data_gen_travel_cd DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_badi_interface .
    INTERFACES zif_data_generation_badi .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_data_gen_travel_cd IMPLEMENTATION.


  METHOD zif_data_generation_badi~data_generation.
    lcl_travel_gen_cd=>get_instance( )->create( out ).
    lcl_booking_gen_cd=>get_instance( )->create( out ).
  ENDMETHOD.
ENDCLASS.
