@EndUserText.label: 'Payment terms TMG'
@AccessControl.authorizationCheck: #CHECK
@Metadata.allowExtensions: true
define view entity YI_PaymentTermsTmg
  as select from YTERMS_TMG
  association to parent YI_PaymentTermsTmg_S as _PaymentTermsTmgAll on $projection.SingletonID = _PaymentTermsTmgAll.SingletonID
{
  key PAYMENTTERMS as Paymentterms,
  TOT_DAYS as TotDays,
  CREATED_BY as CreatedBy,
  CREATED_AT as CreatedAt,
  LAST_CHANGED_BY as LastChangedBy,
  LAST_CHANGED_AT as LastChangedAt,
  @Consumption.hidden: true
  1 as SingletonID,
  _PaymentTermsTmgAll
  
}
