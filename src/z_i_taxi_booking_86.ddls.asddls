@EndUserText.label: 'Taxi Booking Root View'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true

define root view entity Z_I_TAXI_BOOKING_86
  as select from ztaxi_booking

association [0..1] to ztaxi_driver_86 as _Driver
on $projection.driver_id = _Driver.driver_id
{

  key booking_uuid,
      customer_name,
      pickup_location,
      drop_location,
      driver_id,
      vehicle_number,
      status,
      booking_date,
      fare_amount,

      _Driver

}
