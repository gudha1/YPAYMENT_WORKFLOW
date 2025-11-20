@AbapCatalog.sqlViewName: 'YVENFI_MSUM'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor pAYMENT fi msme Summ'
define view YVENFI_MSUMM 
//with parameters
//    begda : ydatum,
//    endda : ydatum
 as select from YVENDOR_PAY_FI_MSME
// ( begda: $parameters.begda, endda: $parameters.endda )
{
    key CompanyCode,
    key FiscalYear,
    key PostingDate,
    ProfitCenter,
    Supplier,
    @Semantics.amount.currencyCode: 'TransactionCurrency'
    sum(AmountInTransactionCurrency) as AmountInTransactionCurrency,
    TransactionCurrency,
    dats,
    Due_date,
    PaymentTerms,
    SupplierName,
    defines
}
group by CompanyCode,
FiscalYear,
PostingDate,
ProfitCenter,
Supplier,
TransactionCurrency,
dats,
Due_date,
PaymentTerms,
SupplierName,
defines
