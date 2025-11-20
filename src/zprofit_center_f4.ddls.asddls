@AbapCatalog.sqlViewName: 'ZPROFITCEF4'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Profit Center F4'
@Metadata.ignorePropagatedAnnotations: true
define view ZProfit_center_f4 as select distinct from YVENDOR_PAY_FI_MSME
{
    key ProfitCenter
    
}
