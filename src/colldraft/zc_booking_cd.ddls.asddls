@AccessControl.authorizationCheck: #MANDATORY
@EndUserText.label: 'Booking Projection View with CollDraft'

@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true

define view entity ZC_Booking_CD as select from za_book_cd
//  as projection on ZR_Booking_CD
{
key booking_uuid as BookingUuid
}
