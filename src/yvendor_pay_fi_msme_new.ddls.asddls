@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'VENDOR_PAY_FI_MSME_NEW'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity YVENDOR_PAY_FI_MSME_NEW 
    as select from YVENDOR_PAY_FI_FOR_MSME_new
{
    key CompanyCode,
    key FiscalYear,
    key PostingDate,
    ProfitCenter,
    Supplier,
    @Semantics.amount.currencyCode: 'TransactionCurrency'
    AmountInTransactionCurrency,
    TransactionCurrency,
    dats,
    Due_date,
    SupplierName,
    defines,
    PaymentTerms,
    InvoiceReference,
    PurchaseOrderType,
    AccountingDocumentType,
    AccountingDocument,
    DocumentDate,
    tot_days,
    BusinessPartnerType,
    PostingDat 

}
