@AbapCatalog.sqlViewName: 'YVENDOR_APP_TA'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'APPROVE PAYMENT TABLE'
define view YVENDOR_APPROVE_T as select from yvendor_approve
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
      transactioncurrency,
      duecalculationbasedate,
      paymentterms,
      date_mention,
      date_change,
      remarks,
      approve,
      profitcenter,
      amountmention,
      suppliername,
      user_id    
}
