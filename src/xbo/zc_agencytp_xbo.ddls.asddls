@AccessControl.authorizationCheck: #MANDATORY

@EndUserText.label: 'Agency Proj. View Draft Scope RefScen'

@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true

@ObjectModel.semanticKey: [ 'AgencyId' ]

@Search.searchable: true

define root view entity ZC_AGENCYTP_XBO
  provider contract transactional_query
  as projection on ZR_AGENCYTP_XBO
{
  key AgencyUuid,
  
      @Search.defaultSearchElement: true 
      AgencyId,
      
      Name,
      
      City,
      CountryCode,
      
      WebAddress,
      
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      LocalLastChangedAt,
      
      /* Associations */
      _Travel: redirected to ZC_TRAVELTP_XBO_DRAFTDP
}
