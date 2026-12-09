@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Hierarchy: Read Only: Employee'

define view entity ZI_Employee_HR
  as select from zemployee_hr
  association of many to one ZI_Employee_HR as _Manager on $projection.Manager = _Manager.Employee
{
  key employee        as Employee,
      first_name      as FirstName,
      last_name       as LastName,
      
      @Semantics.amount.currencyCode: 'SalaryCurrency'
      salary          as Salary,
      salary_currency as SalaryCurrency,
      
      @EndUserText.label: 'Manager'
      manager         as Manager,

      _Manager
}
