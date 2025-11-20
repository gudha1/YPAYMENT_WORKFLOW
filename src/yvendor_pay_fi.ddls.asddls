//@AbapCatalog.sqlViewName: 'YVEN_PAY_FI'
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@Metadata.ignorePropagatedAnnotations: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Finance Vendor payment'
define view entity YVENDOR_PAY_FI
  with parameters
    begda : ydatum,
    endda : ydatum

  as select from    I_OperationalAcctgDocItem  as a
    left outer join I_OperationalAcctgDocItem  as c  on  c.CompanyCode          = a.CompanyCode
                                                     and c.AccountingDocument   = a.AccountingDocument
                                                     and c.FinancialAccountType = 'K'
                                                     and c.ClearingJournalEntry = ''
                                                     and c.Supplier             = a.Supplier
                                                     and c.FiscalYear           = a.FiscalYear

    left outer join yterms_tmg                 as G  on G.paymentterms = c.PaymentTerms
    inner join      I_Supplier                 as d  on d.Supplier = c.Supplier
    left outer join I_CustomerPaymentTermsText as e  on  e.CustomerPaymentTerms = c.PaymentTerms
                                                     and e.Language             = 'E'
    inner join      I_SupplierCompany          as f  on  f.Supplier    = c.Supplier
                                                     and f.CompanyCode = a.CompanyCode
    left outer join I_JournalEntry             as k  on  k.CompanyCode        = a.CompanyCode
                                                     and k.AccountingDocument = a.AccountingDocument
                                                     and k.FiscalYear         = a.FiscalYear

    left outer join I_OperationalAcctgDocItem  as a1 on  a1.AccountingDocument     =  a.AccountingDocument
                                                     and a1.CompanyCode            =  a.CompanyCode
                                                     and a1.AccountingDocumentType =  'RE'
                                                     and a1.PurchasingDocument     <> ''

    left outer join I_PurchaseOrderAPI01       as b  on  b.CompanyCode   = a1.CompanyCode
                                                     and b.PurchaseOrder = a1.PurchasingDocument


    inner join      YPROFITCENTER              as t  on  t.CompanyCode        = a.CompanyCode
                                                     and t.AccountingDocument = a.AccountingDocument
                                                     and t.FiscalYear         = a.FiscalYear

    left outer join I_BusinessPartner          as t3 on t3.BusinessPartner = a.Supplier


{
  key c.CompanyCode,
  key c.FiscalYear,
  key c.PostingDate,
      c.DocumentDate,
      //    c.ProfitCenter,
      c.Supplier,
      c.AccountingDocument,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      c.AmountInTransactionCurrency,
      c.TransactionCurrency,
      c.DueCalculationBaseDate,
      dats_days_between( c.DueCalculationBaseDate, $session.system_date ) - G.tot_days as dats,
      dats_add_days( c.DueCalculationBaseDate, G.tot_days,'INITIAL')                   as Due_date,
      c.PaymentTerms,
      d.SupplierName,
      e.CustomerPaymentTermsName,
      f.MinorityGroup                                                                  as defines,
      a.PaymentTerms                                                                   as PaymentTerm,
      a.InvoiceReference,
      k.DocumentReferenceID,
      c.ClearingJournalEntry,
      c.AccountingDocumentType,
      b.PurchaseOrderType,
      c.ClearingIsReversed,
      t.ProfitCenter,
      G.tot_days,
      t3.BusinessPartnerType

}
where

       a.PostingDate            >= $parameters.begda
  and  a.PostingDate            <= $parameters.endda
  and  f.MinorityGroup          is initial

  and  a.GLAccount              != '0040503170'

  and(
       c.AccountingDocumentType =  'KR'
    or c.AccountingDocumentType =  'KG'
    or c.AccountingDocumentType =  'RE'
    or c.AccountingDocumentType =  'AA'
    //    or c.AccountingDocumentType =  'SA'
    or c.AccountingDocumentType =  'JV'
    or c.AccountingDocumentType =  'SK'
    or c.AccountingDocumentType =  'UE'
  )



union

select from       I_OperationalAcctgDocItem  as a

  left outer join I_OperationalAcctgDocItem  as c  on  c.CompanyCode          = a.CompanyCode
                                                   and c.AccountingDocument   = a.AccountingDocument
                                                   and c.FinancialAccountType = 'K'
                                                   and c.ClearingJournalEntry = ''
                                                   and c.InvoiceReference     = a.InvoiceReference
                                                   and c.Supplier             = a.Supplier
                                                   and c.FiscalYear           = a.FiscalYear

  left outer join yterms_tmg                 as G  on G.paymentterms = c.PaymentTerms
  inner join      I_Supplier                 as d  on d.Supplier = c.Supplier
  left outer join I_CustomerPaymentTermsText as e  on  e.CustomerPaymentTerms = c.PaymentTerms
                                                   and e.Language             = 'E'
  inner join      I_SupplierCompany          as f  on  f.Supplier    = c.Supplier
                                                   and f.CompanyCode = a.CompanyCode
  left outer join I_JournalEntry             as k  on  k.CompanyCode        = a.CompanyCode
                                                   and k.AccountingDocument = a.AccountingDocument
                                                   and k.FiscalYear         = a.FiscalYear

  left outer join I_OperationalAcctgDocItem  as a1 on  a1.AccountingDocument     =  a.AccountingDocument
                                                   and a1.CompanyCode            =  a.CompanyCode
                                                   and a1.AccountingDocumentType =  'RE'
                                                   and a1.PurchasingDocument     <> ''

  left outer join I_PurchaseOrderAPI01       as b  on  b.CompanyCode   = a1.CompanyCode
                                                   and b.PurchaseOrder = a1.PurchasingDocument


  inner join      I_OperationalAcctgDocItem  as t  on  t.CompanyCode        = c.CompanyCode
                                                   and t.AccountingDocument = c.AccountingDocument
                                                   and t.FiscalYear         = c.FiscalYear
                                                   and t.FinancialAccountType = 'K'
                                                   and t.ClearingJournalEntry = ''
                                                   and t.InvoiceReference     = c.InvoiceReference
                                                   and t.Supplier             = c.Supplier

  left outer join I_BusinessPartner          as t3 on t3.BusinessPartner = a.Supplier

{
  key c.CompanyCode,
  key c.FiscalYear,
  key c.PostingDate,
      c.DocumentDate,
      //    c.ProfitCenter,
      c.Supplier,
      c.AccountingDocument,
      //             @Semantics.amount.currencyCode: 'TransactionCurrency'
      c.AmountInTransactionCurrency,
      c.TransactionCurrency,

      c.DueCalculationBaseDate,
      dats_days_between( c.DueCalculationBaseDate, $session.system_date ) - G.tot_days as dats,
      dats_add_days(c.DueCalculationBaseDate, G.tot_days,'INITIAL')                    as Due_date,
      c.PaymentTerms,
      d.SupplierName,
      e.CustomerPaymentTermsName,
      f.MinorityGroup                                                                  as defines,
      c.PaymentTerms                                                                   as PaymentTerm,
      c.InvoiceReference,
      k.DocumentReferenceID,
      c.ClearingJournalEntry,
      c.AccountingDocumentType,
      b.PurchaseOrderType,
      c.ClearingIsReversed,
      t.ProfitCenter,
      G.tot_days,
      t3.BusinessPartnerType


}
where

       a.PostingDate            >= $parameters.begda
  and  a.PostingDate            <= $parameters.endda
  and  f.MinorityGroup          is initial
  and(
       c.AccountingDocumentType =  'KZ'
    or c.AccountingDocumentType =  'AB'
  )
  and  c.GLAccount              != '0040503170'
//  and c.DebitCreditCode = 'H'


union

select from       I_OperationalAcctgDocItem  as a
  left outer join I_OperationalAcctgDocItem  as c  on  c.CompanyCode          = a.CompanyCode
                                                   and c.AccountingDocument   = a.AccountingDocument
                                                   and c.FinancialAccountType = 'K'
                                                   and c.ClearingJournalEntry = ''
                                                   and c.Supplier             = a.Supplier
                                                   and c.FiscalYear           = a.FiscalYear

  left outer join yterms_tmg                 as G  on G.paymentterms = c.PaymentTerms
  inner join      I_Supplier                 as d  on d.Supplier = c.Supplier
  left outer join I_CustomerPaymentTermsText as e  on  e.CustomerPaymentTerms = c.PaymentTerms
                                                   and e.Language             = 'E'
  inner join      I_SupplierCompany          as f  on  f.Supplier    = c.Supplier
                                                   and f.CompanyCode = a.CompanyCode
  left outer join I_JournalEntry             as k  on  k.CompanyCode        = a.CompanyCode
                                                   and k.AccountingDocument = a.AccountingDocument
                                                   and k.FiscalYear         = a.FiscalYear

  left outer join I_OperationalAcctgDocItem  as a1 on  a1.AccountingDocument     =  a.AccountingDocument
                                                   and a1.CompanyCode            =  a.CompanyCode
                                                   and a1.AccountingDocumentType =  'RE'
                                                   and a1.PurchasingDocument     <> ''

  left outer join I_PurchaseOrderAPI01       as b  on  b.CompanyCode   = a1.CompanyCode
                                                   and b.PurchaseOrder = a1.PurchasingDocument


  inner join      I_OperationalAcctgDocItem  as t  on  t.CompanyCode          = c.CompanyCode
                                                   and t.AccountingDocument   = c.AccountingDocument
                                                   and t.FiscalYear           = c.FiscalYear
                                                   and t.FinancialAccountType = 'K'
                                                   and t.ClearingJournalEntry = ''
                                                   and t.Supplier             = c.Supplier

  left outer join I_BusinessPartner          as t3 on t3.BusinessPartner = a.Supplier


{
  key c.CompanyCode,
  key c.FiscalYear,
  key c.PostingDate,
      c.DocumentDate,
      //      c.ProfitCenter,
      c.Supplier,
      c.AccountingDocument,
      //      @Semantics.amount.currencyCode: 'TransactionCurrency'
      c.AmountInTransactionCurrency,
      c.TransactionCurrency,
      c.DueCalculationBaseDate,
      dats_days_between( c.DueCalculationBaseDate, $session.system_date ) - G.tot_days as dats,
      c.DueCalculationBaseDate               as Due_date,
      c.PaymentTerms,
      d.SupplierName,
      e.CustomerPaymentTermsName,
      f.MinorityGroup                                                                  as defines,
      a.PaymentTerms                                                                   as PaymentTerm,
      a.InvoiceReference,
      k.DocumentReferenceID,
      c.ClearingJournalEntry,
      c.AccountingDocumentType,
      b.PurchaseOrderType,
      c.ClearingIsReversed,
      t.ProfitCenter,
      G.tot_days,
      t3.BusinessPartnerType

}
where

      a.PostingDate            >= $parameters.begda
  and a.PostingDate            <= $parameters.endda
  and f.MinorityGroup          is initial

  and a.GLAccount              != '0040503170'

  and(
      c.AccountingDocumentType =  'SA'
  )

  
