//@AbapCatalog.sqlViewName: 'YVENDOR_PAY'
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor Payment Workflow'
define view entity YVENDOR_PAYMENT
  with parameters
    begda : abap.dats,
    endda : abap.dats
 
  as select from    I_OperationalAcctgDocItem  as a
    inner join      I_PurchaseOrderAPI01       as b on  b.CompanyCode   = a.CompanyCode
                                                    and b.PurchaseOrder = a.PurchasingDocument
    inner join      I_OperationalAcctgDocItem  as c on  c.CompanyCode            = a.CompanyCode
                                                    and c.AccountingDocument     = a.AccountingDocument
                                                    and c.FiscalYear             = a.FiscalYear
                                                    and c.FinancialAccountType   = 'K'
                                                    and ( c.AccountingDocumentType = 'RE' or c.AccountingDocumentType = 'KR' )
    left outer join I_PurchaseOrderItemAPI01 as h on h.PurchaseOrder = b.PurchaseOrder
    left outer join yterms_tmg as G on G.paymentterms = c.PaymentTerms
    inner join      I_Supplier                 as d on d.Supplier = c.Supplier
    left outer join I_CustomerPaymentTermsText as e on  e.CustomerPaymentTerms = c.PaymentTerms
                                                    and e.Language             = 'E'
    inner join      I_SupplierCompany          as f on  f.Supplier    = c.Supplier
                                                    and f.CompanyCode = a.CompanyCode
                                                    
                                              
{ 
 key $session.client as MANDT1 ,
  key a.CompanyCode,
  key a.FiscalYear,
  key a .Plant,
  key b.PurchaseOrder,
      a.PostingDate,
      b.PurchaseOrderType,
      c.Supplier,
      max(c.AccountingDocument) as AccountingDocument,
      c.AmountInTransactionCurrency,
      c.TransactionCurrency,
      c.DueCalculationBaseDate,
      dats_days_between( c.DueCalculationBaseDate, $session.system_date ) - G.tot_days as dats,
      c.PaymentTerms,      
      d.SupplierName,
      e.CustomerPaymentTermsName,
      f.MinorityGroup as defines,
      h.AccountAssignmentCategory,
      a.InvoiceReference


}
where
  (
       b.PurchaseOrderType = 'ZDOM'
    or b.PurchaseOrderType = 'ZIMP'
  )
//  and a.c
  and  a.PostingDate       >= $parameters.begda
  and  a.PostingDate       <= $parameters.endda
  and  f.MinorityGroup is not null
group by
  a.CompanyCode,
  a.FiscalYear,
  a.Plant,
  a.PostingDate,
  b.PurchaseOrder,
  b.PurchaseOrderType,
  c.Supplier,
 c.AmountInTransactionCurrency,
  c.TransactionCurrency,
  c.DueCalculationBaseDate,
  c.PaymentTerms,
  d.SupplierName,
  e.CustomerPaymentTermsName,
  f.MinorityGroup,
  G.tot_days,
  h.AccountAssignmentCategory,
  a.InvoiceReference

