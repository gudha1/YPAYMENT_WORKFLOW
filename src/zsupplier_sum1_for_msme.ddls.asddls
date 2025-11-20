@EndUserText.label: '1ST SUM FOR MSME'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define view entity zsupplier_sum1_for_MSME 
// as select from YVENDOR_PAY_FI_FOR_MSME
 as select from I_OperationalAcctgDocItem 
 
{
key CompanyCode,
key Supplier,
TransactionCurrency,
@Semantics.amount.currencyCode : 'transactioncurrency'
sum(AmountInTransactionCurrency) as AmountInTransaction,
'' as SupplierName

} 
where
    ( AccountingDocumentType = 'KR' or 
      AccountingDocumentType = 'RE' or 
      AccountingDocumentType = 'AB' or
      AccountingDocumentType = 'KZ' or 
      AccountingDocumentType = 'SA' or
      AccountingDocumentType = 'UE' or
      AccountingDocumentType = 'KG') 
    and Supplier != ''
    and ClearingJournalEntry = ''
    and FinancialAccountType = 'K'
  
group by
CompanyCode,
Supplier,
TransactionCurrency


