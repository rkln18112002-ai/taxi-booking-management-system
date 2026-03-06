@EndUserText.label: 'Taxi Driver Root View'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true

define root view entity Z_I_TAXI_DRIVER_86
  as select from ztaxi_driver_86
{
  key driver_id,
      driver_name,
      phone_number,
      vehicle_number,
      availability_status
}
