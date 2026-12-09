CLASS zcl_data_gen_util_factory DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES zif_data_gen_util_factory.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.



CLASS zcl_data_gen_util_factory IMPLEMENTATION.
  METHOD zif_data_gen_util_factory~create_adm_field_gen_instance.
    RETURN new zcl_admin_field_generator( reference_date ).
  ENDMETHOD.

  METHOD zif_data_gen_util_factory~create_date_gen_instance.
    RETURN zcl_date_generator=>zif_date_generator~get_instance( ).
  ENDMETHOD.

  METHOD zif_data_gen_util_factory~create_name_gen_instance.
    RETURN zcl_name_generator=>zif_name_generator~get_instance( ).
  ENDMETHOD.

  METHOD zif_data_gen_util_factory~create_text_output_instance.
    RETURN zcl_text_output_util=>zif_text_output_util~get_instance( out ).
  ENDMETHOD.

ENDCLASS.
