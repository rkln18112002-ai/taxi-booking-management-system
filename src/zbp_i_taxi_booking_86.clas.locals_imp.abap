CLASS lhc_z_i_taxi_booking_86 DEFINITION
  INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR z_i_taxi_booking_86 RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR z_i_taxi_booking_86 RESULT result.

    METHODS setdefaultstatus FOR DETERMINE ON MODIFY
      IMPORTING keys FOR z_i_taxi_booking_86~setdefaultstatus.

    METHODS assigndriver FOR MODIFY
      IMPORTING keys FOR ACTION z_i_taxi_booking_86~AssignDriver.

    METHODS starttrip FOR MODIFY
      IMPORTING keys FOR ACTION z_i_taxi_booking_86~StartTrip.

    METHODS completetrip FOR MODIFY
      IMPORTING keys FOR ACTION z_i_taxi_booking_86~CompleteTrip.

ENDCLASS.



CLASS lhc_z_i_taxi_booking_86 IMPLEMENTATION.

  METHOD get_global_authorizations.

    IF requested_authorizations-%create = if_abap_behv=>mk-on.
      result-%create = if_abap_behv=>auth-allowed.
    ENDIF.

  ENDMETHOD.



  METHOD get_instance_authorizations.

    result = VALUE #( FOR key IN keys (
      %tky = key-%tky
      %update = if_abap_behv=>auth-allowed
      %delete = if_abap_behv=>auth-allowed
      %action-AssignDriver = if_abap_behv=>auth-allowed
      %action-StartTrip = if_abap_behv=>auth-allowed
      %action-CompleteTrip = if_abap_behv=>auth-allowed
    ) ).

  ENDMETHOD.



  METHOD setdefaultstatus.

    MODIFY ENTITIES OF z_i_taxi_booking_86 IN LOCAL MODE
      ENTITY z_i_taxi_booking_86
      UPDATE
      SET FIELDS WITH VALUE #(
        FOR key IN keys
        ( %tky = key-%tky status = 'Booked' )
      ).

  ENDMETHOD.



  METHOD assigndriver.

    MODIFY ENTITIES OF z_i_taxi_booking_86 IN LOCAL MODE
      ENTITY z_i_taxi_booking_86
      UPDATE
      SET FIELDS WITH VALUE #(
        FOR key IN keys
        ( %tky = key-%tky status = 'Driver Assigned' driver_id = 'D1001' )
      ).

  ENDMETHOD.



  METHOD starttrip.

    MODIFY ENTITIES OF z_i_taxi_booking_86 IN LOCAL MODE
      ENTITY z_i_taxi_booking_86
      UPDATE
      SET FIELDS WITH VALUE #(
        FOR key IN keys
        ( %tky = key-%tky status = 'Trip Started' )
      ).

  ENDMETHOD.



  METHOD completetrip.

    MODIFY ENTITIES OF z_i_taxi_booking_86 IN LOCAL MODE
      ENTITY z_i_taxi_booking_86
      UPDATE
      SET FIELDS WITH VALUE #(
        FOR key IN keys
        ( %tky = key-%tky status = 'Completed' fare_amount = '450.00' )
      ).

  ENDMETHOD.

ENDCLASS.
