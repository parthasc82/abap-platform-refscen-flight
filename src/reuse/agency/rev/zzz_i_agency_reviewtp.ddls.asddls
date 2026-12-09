@Metadata.ignorePropagatedAnnotations: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Agency Review'
define view entity ZZZ_I_Agency_ReviewTP
  as projection on ZZZ_R_Agency_ReviewTP
{
  key AgencyId,
  key ReviewId,
      Rating,
      FreeTextComment,
      HelpfulCount,
      HelpfulTotal,
      @Semantics.user.createdBy: true
      Reviewer,
      @Semantics.systemDateTime.createdAt: true
      LocalCreatedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      LocalLastChangedAt,
      /* Associations */
      _Agency : redirected to parent ZI_AgencyTP
}
