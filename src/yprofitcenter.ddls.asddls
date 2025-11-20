@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'FOR PROFIT CENTER'
@Metadata.ignorePropagatedAnnotations: true

define view entity YPROFITCENTER
  as select distinct from I_OperationalAcctgDocItem
{
  key CompanyCode,
  key FiscalYear,
  key AccountingDocument,
      min(ProfitCenter) as ProfitCenter,
      BusinessPlace,
      min(AccountingDocumentItem) as ITEM
}
where
  ProfitCenter != '' 
group by
  CompanyCode,
  FiscalYear,
  AccountingDocument,
  BusinessPlace

  
  
