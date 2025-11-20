@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor pAYMENT fi msme'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity YVENDOR_PAY_FI_NONMSME_new 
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
    PaymentTerms,
    Due_date,
    SupplierName,
    defines,
    InvoiceReference,
    DocumentReferenceID,
    AccountingDocumentType,
    PurchaseOrderType,
    AccountingDocument,
    DocumentDate,
    tot_days,
    BusinessPartnerType,
    PostingDat
}
