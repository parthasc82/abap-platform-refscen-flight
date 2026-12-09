@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Hierarchy: Draft: Agency'

@Metadata.allowExtensions: true

define root view entity ZC_AgencyTP_HD
  provider contract transactional_query
  as projection on ZR_AgencyTP_HD

{

  key Agency,
      Name,
      Street,
      PostalCode,
      City,
      CountryCode,
      PhoneNumber,
      EMailAddress,
      WebAddress,
      LocalLastChangedAt,
      /* Associations */
      _Country,
      _Employee : redirected to composition child ZC_EmployeeTP_HD
}
