@EndUserText.label: 'FOR MSME'
@Metadata.ignorePropagatedAnnotations: true
@AccessControl.authorizationCheck: #NOT_REQUIRED


define view entity YVENDOR_PAY_FI_FOR_MSME
//  with parameters
//    begda : ydatum,
//    endda : ydatum
  as select distinct from    I_OperationalAcctgDocItem  as a

     left outer join  I_OperationalAcctgDocItem  as a1 on  a1.AccountingDocument     = a.AccountingDocument
                                                     and a1.CompanyCode            = a.CompanyCode
                                                     and  a1.AccountingDocumentType = 'RE'// or a1.AccountingDocumentType = 'KR' )
                                                     and a1.FiscalYear             = a.FiscalYear
  
    left outer join      I_PurchaseOrderAPI01       as b  on  b.CompanyCode   = a1.CompanyCode
                                                     and b.PurchaseOrder = a1.PurchasingDocument

    inner join      I_OperationalAcctgDocItem  as c  on  c.CompanyCode          = a.CompanyCode
                                                     and c.AccountingDocument   = a.AccountingDocument
                                                     and c.FiscalYear           = a.FiscalYear
                                                     and c.FinancialAccountType = 'K'
                                                     and c.ClearingJournalEntry = ''
                                                     and c.Supplier             = a.Supplier

    left outer join yterms_tmg                 as G  on G.paymentterms = c.PaymentTerms
    inner join      I_Supplier                 as d  on d.Supplier = c.Supplier
    left outer join I_CustomerPaymentTermsText as e  on  e.CustomerPaymentTerms = c.PaymentTerms
                                                     and e.Language             = 'E'
    inner join      I_SupplierCompany          as f  on  f.Supplier    = c.Supplier
                                                     and f.CompanyCode = a.CompanyCode
    left outer join I_JournalEntry             as k  on  k.CompanyCode        = a.CompanyCode
                                                     and k.AccountingDocument = a.AccountingDocument
                                                     and k.FiscalYear         = a.FiscalYear

    inner join      YPROFITCENTER              as t  on  t.CompanyCode        = a.CompanyCode
                                                     and t.AccountingDocument = a.AccountingDocument
                                                     and t.FiscalYear         = a.FiscalYear

   left outer join I_BusinessPartner as t3 on t3.BusinessPartner = c.Supplier
   left outer join I_BusinessPartnerGroupingText as t31 on t31.BusinessPartnerGrouping = t3.BusinessPartnerGrouping and t31.Language = 'E'
   
   left outer join ztb_acc_save_cds             as m  on  m.Companycode        = c.CompanyCode
                                                     and m.Accountingdocument = c.AccountingDocument
                                                     and m.Fiscalyear         = c.FiscalYear
                                                    
                                                    
 
{
  key a.CompanyCode,
  key a.FiscalYear,
  key c.PostingDate,
      c.DocumentDate, 
//            a.ProfitCenter,
      c.Supplier,
      c.AccountingDocument,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      c.AmountInTransactionCurrency,
      c.TransactionCurrency,
      c.DueCalculationBaseDate,
      dats_days_between( c.DueCalculationBaseDate, $session.system_date ) - G.tot_days as dats,
      dats_add_days(c.DueCalculationBaseDate, G.tot_days,'INITIAL')                    as Due_date,
      c.PaymentTerms,
      d.SupplierName,
      e.CustomerPaymentTermsName,
      f.MinorityGroup                                                                  as defines,
      a.PaymentTerms                                                                   as PaymentTerm,
      a.InvoiceReference,
      k.DocumentReferenceID,
      c.ClearingJournalEntry,
      c.AccountingDocumentType,
      c.FollowOnDocumentType,
      b.PurchaseOrderType,
      t.ProfitCenter,
      t.BusinessPlace,
       G.tot_days,
     t3.BusinessPartnerGrouping,
     t31.BusinessPartnerGroupingText,
     m.Status,
     m.Partialpayment,
     m.Amountintransactioncurrency as amtcur,
     m.paymentmethod,
     m.paymentstatus

}
where
    b.PurchaseOrderType <> ''
and (m.Status is null or m.Status <> 'X')
  and( c.AccountingDocumentType =  'RE' )
  
  union
  
   select distinct from    I_OperationalAcctgDocItem  as a

     left outer join  I_OperationalAcctgDocItem  as a1 on  a1.AccountingDocument     = a.AccountingDocument
                                                     and a1.CompanyCode            = a.CompanyCode
                                                     and  a1.AccountingDocumentType = 'KR'// or a1.AccountingDocumentType = 'KR' )
                                                     and a1.FiscalYear             = a.FiscalYear
  
    left outer join      I_PurchaseOrderAPI01       as b  on  b.CompanyCode   = a1.CompanyCode
                                                     and b.PurchaseOrder = a1.PurchasingDocument

    inner join      I_OperationalAcctgDocItem  as c  on  c.CompanyCode          = a.CompanyCode
                                                     and c.AccountingDocument   = a.AccountingDocument
                                                     and c.FiscalYear           = a.FiscalYear
                                                     and c.FinancialAccountType = 'K'
                                                     and c.ClearingJournalEntry = ''
                                                     and c.Supplier             = a.Supplier

    left outer join yterms_tmg                 as G  on G.paymentterms = c.PaymentTerms
    inner join      I_Supplier                 as d  on d.Supplier = c.Supplier
    left outer join I_CustomerPaymentTermsText as e  on  e.CustomerPaymentTerms = c.PaymentTerms
                                                     and e.Language             = 'E'
    inner join      I_SupplierCompany          as f  on  f.Supplier    = c.Supplier
                                                     and f.CompanyCode = a.CompanyCode
    left outer join I_JournalEntry             as k  on  k.CompanyCode        = a.CompanyCode
                                                     and k.AccountingDocument = a.AccountingDocument
                                                     and k.FiscalYear         = a.FiscalYear

    inner join      YPROFITCENTER              as t  on  t.CompanyCode        = a.CompanyCode
                                                     and t.AccountingDocument = a.AccountingDocument
                                                     and t.FiscalYear         = a.FiscalYear

   left outer join I_BusinessPartner as t3 on t3.BusinessPartner = c.Supplier
   left outer join I_BusinessPartnerGroupingText as t31 on t31.BusinessPartnerGrouping = t3.BusinessPartnerGrouping and t31.Language = 'E'
   
   left outer join ztb_acc_save_cds             as m  on  m.Companycode        = c.CompanyCode
                                                     and m.Accountingdocument = c.AccountingDocument
                                                     and m.Fiscalyear         = c.FiscalYear
                                                    
                                                    
 
{
  key a.CompanyCode,
  key a.FiscalYear,
  key c.PostingDate,
      c.DocumentDate, 
//            a.ProfitCenter,
      c.Supplier,
      c.AccountingDocument,
      c.AmountInTransactionCurrency,
      c.TransactionCurrency,
      c.DueCalculationBaseDate,
      dats_days_between( c.DueCalculationBaseDate, $session.system_date ) - G.tot_days as dats,
      dats_add_days(c.DueCalculationBaseDate, G.tot_days,'INITIAL')                    as Due_date,
      c.PaymentTerms,
      d.SupplierName,
      e.CustomerPaymentTermsName,
      f.MinorityGroup                                                                  as defines,
      a.PaymentTerms                                                                   as PaymentTerm,
      a.InvoiceReference,
      k.DocumentReferenceID,
      c.ClearingJournalEntry,
      c.AccountingDocumentType,
      c.FollowOnDocumentType,
      b.PurchaseOrderType,
      t.ProfitCenter,
      t.BusinessPlace,
       G.tot_days,
     t3.BusinessPartnerGrouping,
     t31.BusinessPartnerGroupingText,     
     m.Status,
     m.Partialpayment,
     m.Amountintransactioncurrency as amtcur,
     m.paymentmethod,
     m.paymentstatus 

}
where
    (m.Status is null or m.Status <> 'X')
  and( c.AccountingDocumentType =  'KR' )



union

 select from       I_OperationalAcctgDocItem  as a

  inner join      I_OperationalAcctgDocItem  as c  on  c.CompanyCode          = a.CompanyCode
                                                   and c.AccountingDocument   = a.AccountingDocument
                                                   and c.FinancialAccountType = 'K'
                                                   and c.ClearingJournalEntry = ''
//                                                   and c.InvoiceReference     = a.InvoiceReference
                                                   and c.Supplier             = a.Supplier
                                                   and c.FiscalYear           = a.FiscalYear 

//  left outer join yterms_tmg                 as G  on G.paymentterms = c.PaymentTerms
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
                                                  and  ( a1.AccountingDocumentType =  'KG'
                                                        or a1.AccountingDocumentType =  'UE'
                                                        or a1.AccountingDocumentType =  'SA'  )
//                                                   and a1.AccountingDocumentType =  'RE'
//                                                   and a1.PurchasingDocument     <> ''

  left outer join I_PurchaseOrderAPI01       as b  on  b.CompanyCode   = a1.CompanyCode
                                                   and b.PurchaseOrder = a1.PurchasingDocument


  inner join      YPROFITCENTER              as t  on  t.CompanyCode        = a.CompanyCode
                                                   and t.AccountingDocument = a.AccountingDocument
                                                   and t.FiscalYear         = a.FiscalYear

  left outer join I_BusinessPartner as t3 on t3.BusinessPartner = c.Supplier
  left outer join I_BusinessPartnerGroupingText as t31 on t31.BusinessPartnerGrouping = t3.BusinessPartnerGrouping and t31.Language = 'E'
  
  left outer join ztb_acc_save_cds             as m  on  m.Companycode        = c.CompanyCode
                                                     and m.Accountingdocument = c.AccountingDocument
                                                     and m.Fiscalyear         = c.FiscalYear
  
{
  key a.CompanyCode,
  key a.FiscalYear,
  key c.PostingDate,
      c.DocumentDate, 
      //      c.ProfitCenter,
      c.Supplier,
      a.AccountingDocument,
      //       @Semantics.amount.currencyCode: 'TransactionCurrency'
      c.AmountInTransactionCurrency,
      c.TransactionCurrency,
      c.DueCalculationBaseDate,
      dats_days_between( c.DueCalculationBaseDate, $session.system_date ) as dats,    // - G.tot_days as dats,
//      dats_add_days(c.DueCalculationBaseDate, G.tot_days,'INITIAL')                    as Due_date,
      dats_add_days(c.DueCalculationBaseDate, 0000000000,'INITIAL')                    as Due_date,
      c.PaymentTerms,
      d.SupplierName,
      e.CustomerPaymentTermsName,
      f.MinorityGroup                                                                  as defines,
      c.PaymentTerms                                                                   as PaymentTerm,
      c.InvoiceReference,
      k.DocumentReferenceID,
      c.ClearingJournalEntry,
      c.AccountingDocumentType,
      c.FollowOnDocumentType,
      b.PurchaseOrderType,
      t.ProfitCenter,
      t.BusinessPlace,
//       G.tot_days,
       0000000000 as tot_days,
//     t3.BusinessPartnerType
     t3.BusinessPartnerGrouping,
     t31.BusinessPartnerGroupingText,     
     m.Status,
     m.Partialpayment,
     m.Amountintransactioncurrency as amtcur,
     m.paymentmethod,
     m.paymentstatus 
     
}
where
//      b.PurchaseOrderType <> ''  
//  AND  a.PostingDate            >= $parameters.begda
//  and  a.PostingDate            <= $parameters.endda
//  and  f.MinorityGroup          is not initial
  (m.Status is null or m.Status <> 'X')
  and( c.AccountingDocumentType =  'KG'
       or c.AccountingDocumentType =  'UE'
        or c.AccountingDocumentType =  'SA'  )
  
