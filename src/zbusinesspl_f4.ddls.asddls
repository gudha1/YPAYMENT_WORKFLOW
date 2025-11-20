@AbapCatalog.sqlViewName: 'ZBUSINESSPLF4'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Business Place F4'
@Metadata.ignorePropagatedAnnotations: true
define view zbusinesspl_f4 as select distinct from YVENDOR_PAY_FI_MSME
{
    key BusinessPlace
}
