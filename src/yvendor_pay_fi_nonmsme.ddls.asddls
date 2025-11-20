//@AbapCatalog.sqlViewName: 'YVENFI_MSME'
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor pAYMENT fi msme'
define view entity YVENDOR_PAY_FI_NONMSME with parameters
    begda : ydatum,
    endda : ydatum
    as select from YVENDOR_PAY_FI( begda: $parameters.begda, endda: $parameters.endda )
{
    key CompanyCode,
    key FiscalYear,
    key PostingDate,
    ProfitCenter,
    Supplier,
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
    BusinessPartnerType
}
//where dats > 0
//and defines is initial
