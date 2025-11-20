//@AbapCatalog.sqlViewName: 'YVENPN_S'
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor Payment Summary Workflow'
define view entity YVEN_pay_nonsum
  with parameters
    begda : ydatum,
    endda : ydatum
  as select from YVEN_PAY_NON( begda: $parameters.begda, endda: $parameters.endda)

{
  key CompanyCode,
  key FiscalYear,
  key Plant,
      PurchaseOrderType,
      Supplier,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      sum(AmountInTransactionCurrency) as AmountInTransactionCurrency,
      TransactionCurrency,
      SupplierName,
      CustomerPaymentTermsName,
      defines,
      AccountAssignmentCategory
}
group by
  CompanyCode,
  FiscalYear,
  Plant,
  PurchaseOrderType,
  Supplier,
  TransactionCurrency,
  SupplierName,
  CustomerPaymentTermsName,
  defines,
  AccountAssignmentCategory
