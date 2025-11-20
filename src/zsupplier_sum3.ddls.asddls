@EndUserText.label: 'Last View for payment'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define view entity zsupplier_sum3 
with parameters
    begda : ydatum,
    endda : ydatum
as select from zsupplier_sum2 ( begda: $parameters.begda, endda: $parameters.endda )    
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
  SupplierName
}

group by
CompanyCode,
Supplier,
SupplierName,
amounts,
AmountInTransaction,
TransactionCurrency,
amountmention,
Due_date





