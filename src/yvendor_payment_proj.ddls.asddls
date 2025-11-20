@EndUserText.label: 'projction  view for YCONSIGNEDATA'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define root view entity Yvendor_payment_proj  provider contract transactional_query
  as projection on  yVendorPyemntroot
  {
    key Companycode,
    key Fiscalyear,
    key Supplier,
    key Defines,
    key Numrange,
    Amountintransactioncurrency,
    Plant,
    Postingdate,
    Purchaseordertype,
    Suppliername,
    Transactioncurrency,
    Duecalculationbasedate,
    Paymentterms,
    DateMention,
    DateChange,
    Remarks,
    Approve,
    Amountmention,
    Xupdate
}
