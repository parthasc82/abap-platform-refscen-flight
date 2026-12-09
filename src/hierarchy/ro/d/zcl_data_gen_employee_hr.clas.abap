CLASS zcl_data_gen_employee_hr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_badi_interface .
    INTERFACES zif_data_generation_badi .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_data_gen_employee_hr IMPLEMENTATION.


  METHOD zif_data_generation_badi~data_generation.
    NEW lcl_employee_generator( )->create( out ).
  ENDMETHOD.
ENDCLASS.
