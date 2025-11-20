@AbapCatalog.sqlViewName: 'ZSUPGROUPF4'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Supplier Group F4'
@Metadata.ignorePropagatedAnnotations: true
define view zsupplier_group_f4 as select distinct from YVENDOR_PAY_FI_MSME
{
    key BusinessPartnerGrouping,
    key BusinessPartnerGroupingText
}
