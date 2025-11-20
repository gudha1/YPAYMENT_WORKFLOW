@AbapCatalog.sqlViewName: 'YTERMS_T'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Payment Terms TMG'
define view YTERMS_TMG_T as select from yterms_tmg
{
   key paymentterms,
   tot_days
}
