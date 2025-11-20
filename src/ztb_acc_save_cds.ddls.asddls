@AbapCatalog.sqlViewName: 'ZTSAVECDS'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'account save cds'
@Metadata.ignorePropagatedAnnotations: true
define view ztb_acc_save_cds as select from ztb_acc_save
{
    key companycode as Companycode,
    key fiscalyear as Fiscalyear,
    key accountingdocument as Accountingdocument,
    supplier as Supplier,
    profitcenter as Profitcenter,
    postingdate as Postingdate,
    amountintransactioncurrency as Amountintransactioncurrency,
    sum(partialpayment) as Partialpayment,
    invoicereference as Invoicereference,
    businessplace as Businessplace,
    gl_account as GlAccount,
    currencyrole as Currencyrole,
    acountdocumentheadertext as Acountdocumentheadertext,
    status as Status,
    paymentmethod,
    paymentstatus
 
    
}
group by
    accountingdocument,
    companycode,
    fiscalyear,
    supplier,
    profitcenter,
    postingdate,
    amountintransactioncurrency,
    invoicereference,
    businessplace,
    gl_account,
    currencyrole,
    acountdocumentheadertext,
    status,
    paymentmethod,
    paymentstatus
