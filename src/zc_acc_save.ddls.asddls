@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Account Save'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity zc_acc_save provider contract transactional_query
  as projection on zi_acc_save
{
    key Companycode,
    key Fiscalyear,
    Accountingdocument,
    Supplier,
    Profitcenter,
    Postingdate,
    Amountintransactioncurrency,
    partialpayment,
    Invoicereference,
    Businessplace,
    GlAccount,
    Currencyrole,
    Acountdocumentheadertext,
    status
}
