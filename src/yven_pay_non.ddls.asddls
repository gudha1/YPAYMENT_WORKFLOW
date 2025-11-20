@AbapCatalog.sqlViewName: 'YVEND_NON'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor Payment non MSME Workflow'
define view YVEN_PAY_NON with parameters
    begda : ydatum,
    endda : ydatum
     as select from YVENDOR_PAYMENT_NONMSME ( begda: $parameters.begda, endda: $parameters.endda)
{
    key CompanyCode,
    key FiscalYear,
    key Plant,
    key PurchaseOrder,
    PostingDate,
    PurchaseOrderType,
    Supplier,
    AccountingDocument,
    AmountInTransactionCurrency,
    TransactionCurrency,
    DueCalculationBaseDate,
    dats,
    PaymentTerms,
    SupplierName,
    CustomerPaymentTermsName,
    defines,
    AccountAssignmentCategory,
    InvoiceReference
}
where dats > 0
