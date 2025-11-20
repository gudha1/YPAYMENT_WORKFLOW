@EndUserText.label: 'LOGIC AFTER SAVE'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define view entity zsupplier_sum2_FOR_MSME 
//with parameters
//    begda : ydatum,
//    endda : ydatum
 as select from zsupplier_sum1_for_MSME  as a 
// ( begda: $parameters.begda, endda: $parameters.endda )
 left outer join zvendor_table as b on ( b.companycode = a.CompanyCode and b.supplier = a.Supplier )

{
key a.CompanyCode,
key a.Supplier,
a.TransactionCurrency,
@Semantics.amount.currencyCode : 'transactioncurrency'
cast(b.amount as abap.curr( 23, 2 )) as amounts,

//case when b.amount != '' then b.amount else a.AmountInTransaction end as AmountInTransactionCurrency,
a.SupplierName,
a.AmountInTransaction,
@Semantics.amount.currencyCode : 'transactioncurrency'
cast(b.amountmention as abap.curr( 23, 2 )) as amountmention,
//a.Due_date,
b.variant




} 
