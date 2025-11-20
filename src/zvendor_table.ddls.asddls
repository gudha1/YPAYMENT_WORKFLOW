@AbapCatalog.sqlViewName: 'ZTABLE'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor Table  View'
define view zvendor_table
 as select from yvendor_paym
 
{
  key companycode,
//  key fiscalyear,
  key supplier,
//    sum(amountintransactioncurrency) as amount ,
      amountintransactioncurrency as amount ,
      suppliername,
      transactioncurrency,
//      sum(amountmention) as amountmention,
  amountmention as amountmention,
max(variant) as variant 
      
}

group by
companycode,
//fiscalyear,
amountintransactioncurrency,
supplier,
suppliername,
transactioncurrency,
amountmention

