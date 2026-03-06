@EndUserText.label: 'Taxi Booking Projection View'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true

@UI.headerInfo: {
  typeName: 'Taxi Booking',
  typeNamePlural: 'Taxi Bookings',
  title: { type: #STANDARD, value: 'customer_name' }
}

define root view entity Z_C_TAXI_BOOKING_86
  as projection on Z_I_TAXI_BOOKING_86
{

  @UI.facet: [
    {
      id: 'BookingDetails',
      type: #FIELDGROUP_REFERENCE,
      label: 'Booking Details',
      targetQualifier: 'BookingDetails',
      position: 10
    }
  ]

  key booking_uuid,

  @UI.lineItem: [{ position: 10 }]
  @UI.fieldGroup: [{ qualifier: 'BookingDetails', position: 10 }]
  customer_name,

  @UI.lineItem: [{ position: 20 }]
  @UI.fieldGroup: [{ qualifier: 'BookingDetails', position: 20 }]
  pickup_location,

  @UI.lineItem: [{ position: 30 }]
  @UI.fieldGroup: [{ qualifier: 'BookingDetails', position: 30 }]
  drop_location,

  @UI.lineItem: [{ position: 40 }]
  @UI.fieldGroup: [{ qualifier: 'BookingDetails', position: 40 }]
  driver_id,

  @UI.lineItem: [{ position: 50 }]
  @UI.fieldGroup: [{ qualifier: 'BookingDetails', position: 50 }]
  vehicle_number,

  @UI.lineItem: [{ position: 60 }]
  @UI.fieldGroup: [{ qualifier: 'BookingDetails', position: 60 }]
  status,

  @UI.lineItem: [{ position: 70 }]
  @UI.fieldGroup: [{ qualifier: 'BookingDetails', position: 70 }]
  booking_date,

  @UI.lineItem: [{ position: 80 }]
  @UI.fieldGroup: [{ qualifier: 'BookingDetails', position: 80 }]
  fare_amount

}
