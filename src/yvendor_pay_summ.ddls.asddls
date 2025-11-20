//@AbapCatalog.sqlViewName: 'YVENP_S'
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor Payment Summary Workflow'
define view entity YVENDOR_PAY_SUMM
  with parameters
    begda : ydatum,
    endda : ydatum
  as select from YVENDOR_PAYMENT_N( begda: $parameters.begda, endda: $parameters.endda)

{
  key CompanyCode,
  key FiscalYear,
  key PLANT,
      PurchaseOrderType,
      Supplier,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(AmountInTransactionCurrency) as AmountInTransactionCurrency,
      TransactionCurrency,
      SupplierName,
      CustomerPaymentTermsName,
      DEFINES,
      AccountAssignmentCategory
//           @Semantics.amount.currencyCode: 'TransactionCurrency'
//      ( partial_amt + AmountInTransactionCurrency_01  ) as AmountInTransactionCurrency

}
group by
  CompanyCode,
  FiscalYear,
  PLANT,
  PurchaseOrderType,
  Supplier,
  TransactionCurrency,
  SupplierName,
  CustomerPaymentTermsName,
  DEFINES,
  AccountAssignmentCategory,
  AmountInTransactionCurrency
