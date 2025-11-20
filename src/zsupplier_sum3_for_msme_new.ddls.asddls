@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Final Sum on screen'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zsupplier_sum3_FOR_MSME_new 
as select from zsupplier_sum2_FOR_MSME_new     
{key CompanyCode,
 key Supplier,
 TransactionCurrency,
   @Semantics.amount.currencyCode : 'transactioncurrency'
   case when amounts is null then AmountInTransaction
    else 
   ( amounts + amountmention  ) 
   end as AmountInTransactionCurrency,
Due_date,
 max(variant) as variant ,
  SupplierName,
  PostingDat,
  ProfitCenter,
  BusinessPlace


}
group by
CompanyCode,
Supplier,
SupplierName,
amounts,
AmountInTransaction,
TransactionCurrency,
amountmention,
Due_date,
PostingDat,
    ProfitCenter,
    BusinessPlace 


