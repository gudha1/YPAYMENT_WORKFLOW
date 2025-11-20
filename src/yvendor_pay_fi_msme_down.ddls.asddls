@EndUserText.label: 'Vendor Down Payment Request'
@Metadata.ignorePropagatedAnnotations: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
define view entity YVENDOR_PAY_FI_MSME_DOWN 
as select distinct from I_OperationalAcctgDocItem as A
    inner join      I_Supplier                 as B  on B.Supplier = A.Supplier
    left outer join ZTB_ACC_SV_DOWN_CDS             as m  on  m.Companycode        = A.CompanyCode
                                                     and m.Accountingdocument = A.AccountingDocument
                                                     and m.Fiscalyear         = A.FiscalYear
    
{
    key A.CompanyCode,
    key A.AccountingDocument,
    key A.AccountingDocumentItem,
    A.FiscalYear,
    A.ProfitCenter,
    A.BusinessPlace,
    A.TaxSection,
    A.ChartOfAccounts,
    A.AccountingDocumentType,
    A.SpecialGLCode,
    A.Supplier,
    B.SupplierName,
    A.PostingDate,
    @Semantics.amount.currencyCode: 'TransactionCurrency'
    A.AmountInTransactionCurrency,
    A.TransactionCurrency
}
where 
  A.SpecialGLCode = 'F' 
  and A.ClearingJournalEntry = ''
  and A.AccountingDocumentType = 'KZ'
  and (m.Status is null or m.Status <> 'K')
  and A.PostingDate > '20250102'
  
 