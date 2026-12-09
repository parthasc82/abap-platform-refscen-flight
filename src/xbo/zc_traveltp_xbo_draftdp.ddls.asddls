@AccessControl.authorizationCheck: #MANDATORY

@EndUserText.label: 'Travel Proj. View Draft Scope RefScen'

@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true

@ObjectModel.semanticKey: [ 'TravelId' ]

@Search.searchable: true

define root view entity ZC_TRAVELTP_XBO_DRAFTDP
  provider contract transactional_query
  as projection on ZR_TRAVELTP_XBO
{
  key TravelUuid,
 
      @Search.defaultSearchElement: true 
      TravelId,
      
      AgencyUuid,
      
      BeginDate,
      EndDate,
      
      @Semantics.amount.currencyCode: 'CurrencyCode'
      TotalPrice,
      
      @Consumption.valueHelpDefinition: [ { entity: { name: 'I_CurrencyStdVH', element: 'Currency' },
                                            useForValidation: true } ]
      CurrencyCode,
      
      Description,
      
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      LocalLastChangedAt,
      
      /* Associations */
      _Agency: redirected to ZC_AGENCYTP_XBO
}
