@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee Slab'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity zi_acc_save
  as select from ztb_acc_save
{
 key companycode as Companycode,
 key fiscalyear as Fiscalyear,
 accountingdocument as Accountingdocument,
 supplier as Supplier,
 profitcenter as Profitcenter,
 postingdate as Postingdate,
 amountintransactioncurrency as Amountintransactioncurrency,
 partialpayment,
 invoicereference as Invoicereference,
 businessplace as Businessplace,
 gl_account as GlAccount,
 currencyrole as Currencyrole,
 acountdocumentheadertext as Acountdocumentheadertext,
 status
}
