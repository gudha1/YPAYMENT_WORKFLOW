@EndUserText.label: 'Cds View For Payment WorkFlow'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define root view entity YVENDORPYEMNTROOT_proj as projection on yVendorPyemntroot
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
    ProfitCenter,
    Amountmention,
    Xupdate,
    Variant 
}
