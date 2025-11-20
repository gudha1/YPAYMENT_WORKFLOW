@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'New MSME Service'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZSUPPLIER_SUM1_FOR_MSME_new as 
 select from YVENDOR_PAY_FI_FOR_MSME_new
 
{
key CompanyCode,
key Supplier,
//   FiscalYear,
TransactionCurrency,
@Semantics.amount.currencyCode : 'transactioncurrency'
//sum(AmountInTransactionCurrency) as AmountInTransaction,
AmountInTransactionCurrency as AmountInTransaction,
SupplierName,
Due_date,
PostingDat,
ProfitCenter,
BusinessPlace

} 
//where
//       PostingDate       >= $parameters.begda
//  and  PostingDate       <= $parameters.endda
//  and  defines is initial
  
//group by
//CompanyCode,
//Supplier,
//TransactionCurrency,
//SupplierName,
//Due_date
////PostingDat 
