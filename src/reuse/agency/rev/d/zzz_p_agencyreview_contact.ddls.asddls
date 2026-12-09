@EndUserText.label: 'Agency Extension: Derived Event'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define view entity ZZZ_P_AgencyReview_Contact
  as select from ZI_Agency
{
  key AgencyID,
      Name,
      PhoneNumber
}
