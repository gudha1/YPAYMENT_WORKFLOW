@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'VENDOR_PAY_FI_MSME_SUM'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity YVENFI_MSUMM_NEW
 as select from YVENDOR_PAY_FI_MSME_NEW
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
    defines,
    PostingDat 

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
defines,
PostingDat 

