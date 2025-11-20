@AbapCatalog.sqlViewName: 'ZSUPLF4'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SUPPLIER F4'
@Metadata.ignorePropagatedAnnotations: true
define view ZSUPLLIER_F4 as select distinct from I_Supplier as A
    inner join I_OperationalAcctgDocItem as B on ( B.Supplier = A.Supplier )
    
{
    key A.Supplier,
    A.SupplierName 
}
where ( B.AccountingDocumentType =  'KR'
    or B.AccountingDocumentType =  'RE' )
