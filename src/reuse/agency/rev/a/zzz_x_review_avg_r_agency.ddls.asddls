extend view entity ZR_AgencyTP with
association [0..1] to ZZZ_P_Agency_Review_Avg as ZZZ_ReviewAvgZAG on ZZZ_ReviewAvgZAG.AgencyId = Agency.AgencyID
{
  ZZZ_ReviewAvgZAG
}
