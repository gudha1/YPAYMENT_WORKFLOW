@AbapCatalog.sqlViewName: 'YVENDOR_MSME'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor Payment MSME Workflow'
define view YVENDOR_PAYMENT_MSME as select from yvendor_paym
{
    key companycode,
    key fiscalyear,
    key plant,
        purchaseordertype,
        supplier,
        suppliername,
        amountintransactioncurrency,
        date_mention,
        date_change,
        remarks
}
where defines = 'X'
and approve = ''
