"! @testing BDEF:ZI_TRAVEL_D
CLASS zzz_tc_agency_slogan DEFINITION
  PUBLIC
  FINAL
  FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PUBLIC SECTION.
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-DATA:
      cds_test_environment TYPE REF TO if_cds_test_environment.

    CLASS-METHODS:
      class_setup,
      class_teardown.

    METHODS:
      setup,
      teardown.

    METHODS:
      "! Checks if an update on ZZZ_SLOGAN works
      update_on_slogan       FOR TESTING RAISING cx_static_check.
ENDCLASS.



CLASS zzz_tc_agency_slogan IMPLEMENTATION.

  METHOD class_setup.
    cds_test_environment = cl_cds_test_environment=>create_for_multiple_cds(
                               VALUE #(
                                   i_select_base_dependencies = abap_true
                                   ( i_for_entity = 'ZI_AGENCYTP'            )
                                   ( i_for_entity = 'ZZZ_I_AGENCY_REVIEWTP'  )
                                 )
                               ).

  ENDMETHOD.


  METHOD class_teardown.
    cds_test_environment->destroy( ).
  ENDMETHOD.


  METHOD setup.
    cds_test_environment->clear_doubles( ).

    DATA: agencies TYPE STANDARD TABLE OF zagency.
    agencies = VALUE #( ##NO_TEXT
        (
          agency_id         = '42'
          zzzsloganzag = 'This company is good'
        )
      ).

    cds_test_environment->insert_test_data( agencies ).
  ENDMETHOD.


  METHOD teardown.
    ROLLBACK ENTITIES.                                 "#EC CI_ROLLBACK
  ENDMETHOD.

  METHOD update_on_slogan.
    CONSTANTS:
      test_slogan TYPE zzz_slogan VALUE 'Test Slogan' ##NO_TEXT.

    SELECT SINGLE
      FROM zi_agencytp
      FIELDS agencyid, zzzsloganzag
      INTO @DATA(agency)
      .

    cl_abap_unit_assert=>assert_subrc( ).

    MODIFY ENTITIES OF zi_agencytp
      ENTITY zagency
        UPDATE FIELDS ( zzzsloganzag )
          WITH VALUE #(
              (
                %tky = VALUE #(
                           %is_draft = if_abap_behv=>mk-off
                           agencyid  = agency-agencyid
                         )
                zzzsloganzag = test_slogan
              )
            )
          REPORTED DATA(reported_update)
          FAILED DATA(failed_update)
          .

    cl_abap_unit_assert=>assert_initial( reported_update ).
    cl_abap_unit_assert=>assert_initial( failed_update   ).

    COMMIT ENTITIES RESPONSE OF zi_agencytp
      REPORTED DATA(reported_commit)
      FAILED DATA(failed_commit).

    cl_abap_unit_assert=>assert_initial( reported_commit ).
    cl_abap_unit_assert=>assert_initial( failed_commit   ).

    cl_abap_unit_assert=>assert_subrc( ).


    SELECT SINGLE
      FROM zi_agencytp
      FIELDS agencyid, zzzsloganzag
      WHERE agencyid = @agency-agencyid
      INTO @DATA(agency_after)
      .
    cl_abap_unit_assert=>assert_subrc( ).

    cl_abap_unit_assert=>assert_equals(
      exp = test_slogan
      act = agency_after-zzzsloganzag
    ).

  ENDMETHOD.

ENDCLASS.
