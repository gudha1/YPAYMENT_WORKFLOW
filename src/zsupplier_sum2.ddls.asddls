@EndUserText.label: 'LOGIC AFTER SAVE'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define view entity zsupplier_sum2 
with parameters
    begda : ydatum,
    endda : ydatum
    
 as select from zsupplier_sum1 ( begda: $parameters.begda, endda: $parameters.endda ) as a 
 left outer join zvendor_table as b on ( b.companycode = a.CompanyCode and b.supplier = a.Supplier   )

{
key a.CompanyCode,
key a.Supplier,
//a.FiscalYear,
a.TransactionCurrency,
@Semantics.amount.currencyCode : 'transactioncurrency'
cast(b.amount as abap.curr( 23, 2 )) as amounts,
a.SupplierName,
a.AmountInTransaction,
@Semantics.amount.currencyCode : 'transactioncurrency'
cast(b.amountmention as abap.curr( 23, 2 )) as amountmention,
a.Due_date,
b.variant



} 

