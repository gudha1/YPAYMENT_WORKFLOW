@AbapCatalog.sqlViewName: 'YVENDOR_APPROVED'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Approved data saved'
define view yvendor_approve_table 
as select from yvendor_approve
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
      amountmention
}
