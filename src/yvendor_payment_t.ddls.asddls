@AbapCatalog.sqlViewName: 'YVENDOR_PAY_V'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor Payment Table'
define view YVENDOR_PAYMENT_T
  as select from yvendor_paym
{
  key companycode,
  key fiscalyear,
  key supplier,
  key defines,
  key numrange,
      amountintransactioncurrency,
      plant,
      postingdate,
      purchaseordertype,
      suppliername,
      transactioncurrency,
      duecalculationbasedate,
      paymentterms,
      date_mention,
      date_change,
      remarks,
      approve,
      profitcenter,
      amountmention,
      xupdate,
      variant 
}
