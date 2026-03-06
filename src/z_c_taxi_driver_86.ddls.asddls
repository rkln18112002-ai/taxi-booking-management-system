@EndUserText.label: 'Taxi Driver View'
@AccessControl.authorizationCheck: #NOT_REQUIRED

define view entity Z_C_TAXI_DRIVER_86
  as select from ztaxi_driver_86
{
  key driver_id,
      driver_name,
      phone_number,
      vehicle_number,
      availability_status
}
