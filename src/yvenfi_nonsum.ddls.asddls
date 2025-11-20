@AbapCatalog.sqlViewName: 'YVENFI_NONS'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor pAYMENT fi msme Summ'
define view YVENFI_NONSUM with parameters
    begda : ydatum,
    endda : ydatum
 as select from YVENDOR_PAY_FI_NONMSME( begda: $parameters.begda, endda: $parameters.endda )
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
group by CompanyCode,
FiscalYear,
PostingDate,
ProfitCenter,
Supplier,
TransactionCurrency,
Due_date,
dats,
PaymentTerms,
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

