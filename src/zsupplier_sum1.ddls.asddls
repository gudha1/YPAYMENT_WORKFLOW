//@AbapCatalog.sqlViewName: 'YVEN_PAY_FI'
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'toal sum'
define view entity zsupplier_sum1
 with parameters
    begda : ydatum,
    endda : ydatum

 as select from YVENDOR_PAY_FI( begda: $parameters.begda, endda: $parameters.endda ) 
 
{
key CompanyCode,
key Supplier,
//AccountingDocument,
//FiscalYear,
TransactionCurrency,
@Semantics.amount.currencyCode : 'transactioncurrency'
//sum(AmountInTransactionCurrency) as AmountInTransaction,
AmountInTransactionCurrency as AmountInTransaction,
SupplierName,
Due_date

} 
where
       PostingDate       >= $parameters.begda
  and  PostingDate       <= $parameters.endda

  and  defines is initial
  
//group by
//CompanyCode,
//Supplier,
////AccountingDocument,
////FiscalYear,
//TransactionCurrency,
//SupplierName,
//Due_date


