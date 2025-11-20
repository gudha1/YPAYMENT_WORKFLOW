@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'New Logic after save'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zsupplier_sum2_FOR_MSME_new 
 as select from ZSUPPLIER_SUM1_FOR_MSME_new as a 
 left outer join zvendor_table as b on ( b.companycode = a.CompanyCode and b.supplier = a.Supplier )

{
key a.CompanyCode,
key a.Supplier,
a.TransactionCurrency,
@Semantics.amount.currencyCode : 'transactioncurrency'
cast(b.amount as abap.curr( 23, 2 )) as amounts,

//case when b.amount != '' then b.amount else a.AmountInTransaction end as AmountInTransactionCurrency,
a.SupplierName,
@Semantics.amount.currencyCode : 'transactioncurrency'
a.AmountInTransaction,
@Semantics.amount.currencyCode : 'transactioncurrency'
cast(b.amountmention as abap.curr( 23, 2 )) as amountmention,
a.Due_date,
b.variant,
a.PostingDat,
a.ProfitCenter,
a.BusinessPlace




} 
