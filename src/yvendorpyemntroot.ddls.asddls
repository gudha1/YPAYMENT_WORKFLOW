@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor Payment Proj Root'
define root view entity yVendorPyemntroot as select from yvendor_paym
{
  key companycode                 as Companycode,
  key fiscalyear                  as Fiscalyear,
  key supplier                    as Supplier,
  key defines                     as Defines,
  key numrange                    as Numrange,
      amountintransactioncurrency as Amountintransactioncurrency,
      plant                       as Plant,
      postingdate                 as Postingdate,
      purchaseordertype           as Purchaseordertype,
      suppliername                as Suppliername,
      transactioncurrency         as Transactioncurrency,
      duecalculationbasedate      as Duecalculationbasedate,
      paymentterms                as Paymentterms,
      date_mention                as DateMention,
      date_change                 as DateChange,
      remarks                     as Remarks,
      approve                     as Approve,
      profitcenter                as ProfitCenter,
      amountmention               as Amountmention,
      xupdate                     as Xupdate,
      variant                     as Variant 
}
