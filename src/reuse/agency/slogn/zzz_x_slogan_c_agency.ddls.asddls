extend view entity ZC_AgencyTP with
{
  @UI: {
    lineItem:   [ { position: 25, importance: #HIGH } ],
    fieldGroup: [ { position: 25, qualifier: 'General_FG' } ],
    identification: [ { position: 20, type: #FOR_ACTION, dataAction: 'ZzzChangeAddress', label: 'Change Address' } ] 
  }
  @Search.defaultSearchElement: true
  @Search.fuzzinessThreshold: 0.8
  Agency.ZZZSloganZAG
}
