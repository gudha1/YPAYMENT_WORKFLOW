@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'For msme get detail data'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity YVENDOR_PAY_FI_FOR_MSME_new 
  as select distinct from    I_OperationalAcctgDocItem  as a

     left outer join  I_OperationalAcctgDocItem  as a1 on  a1.AccountingDocument     = a.AccountingDocument
                                                     and a1.CompanyCode            = a.CompanyCode
                                                     and a1.AccountingDocumentType = 'RE'
                                                     and a1.FiscalYear             = a.FiscalYear
  
    left outer join      I_PurchaseOrderAPI01       as b  on  b.CompanyCode   = a1.CompanyCode
                                                     and b.PurchaseOrder = a1.PurchasingDocument

    inner join      I_OperationalAcctgDocItem  as c  on  c.CompanyCode          = a.CompanyCode
                                                     and c.AccountingDocument   = a.AccountingDocument
                                                     and c.FiscalYear           = a.FiscalYear
                                                     and c.FinancialAccountType = 'K'
                                                     and c.ClearingJournalEntry = ''
                                                     and c.Supplier             = a.Supplier

//    left outer join yterms_tmg                 as G  on G.paymentterms = c.PaymentTerms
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
//      dats_days_between( c.DueCalculationBaseDate, $session.system_date ) - G.tot_days as dats,
//      dats_add_days(c.DueCalculationBaseDate, G.tot_days,'INITIAL')                    as Due_date,
      c.DueCalculationBaseDate as dats,
      c.DueCalculationBaseDate as Due_date,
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
//       G.tot_days,
       '25' as tot_days,
     t3.BusinessPartnerType,
      a.PostingDate as PostingDat 


}
where

      b.PurchaseOrderType <> ''
 
//    f.MinorityGroup          is not initial
//  and  a.GLAccount              <> '0040503170'
  //  and a.TransactionTypeDetermination <> 'DIF'
  and(
       c.AccountingDocumentType =  'KR'
//    or c.AccountingDocumentType =  'KG'
    or c.AccountingDocumentType =  'RE'
//    or c.AccountingDocumentType =  'AA'
//    or c.AccountingDocumentType =  'SA'
//    or c.AccountingDocumentType =  'UE'
//    or c.AccountingDocumentType =  'SK'
  )
//
//union
//
// select from       I_OperationalAcctgDocItem  as a
//
//  inner join      I_OperationalAcctgDocItem  as c  on  c.CompanyCode          = a.CompanyCode
//                                                   and c.AccountingDocument   = a.AccountingDocument
//                                                   and c.FinancialAccountType = 'K'
//                                                   and c.ClearingJournalEntry = ''
//                                                   and c.InvoiceReference     = a.InvoiceReference
//                                                   and c.Supplier             = a.Supplier
//                                                   and c.FiscalYear           = a.FiscalYear 
//
//  left outer join yterms_tmg                 as G  on G.paymentterms = c.PaymentTerms
//  inner join      I_Supplier                 as d  on d.Supplier = c.Supplier
//  left outer join I_CustomerPaymentTermsText as e  on  e.CustomerPaymentTerms = c.PaymentTerms
//                                                   and e.Language             = 'E'
//  inner join      I_SupplierCompany          as f  on  f.Supplier    = c.Supplier
//                                                   and f.CompanyCode = a.CompanyCode
//  left outer join I_JournalEntry             as k  on  k.CompanyCode        = a.CompanyCode
//                                                   and k.AccountingDocument = a.AccountingDocument
//                                                   and k.FiscalYear         = a.FiscalYear
//
//  left outer join I_OperationalAcctgDocItem  as a1 on  a1.AccountingDocument     =  a.AccountingDocument
//                                                   and a1.CompanyCode            =  a.CompanyCode
//                                                   and a1.AccountingDocumentType =  'RE'
////                                                   and a1.PurchasingDocument     <> ''
//
//  left outer join I_PurchaseOrderAPI01       as b  on  b.CompanyCode   = a1.CompanyCode
//                                                   and b.PurchaseOrder = a1.PurchasingDocument
//
//
//  inner join    I_OperationalAcctgDocItem    as t  on  t.CompanyCode        = c.CompanyCode
//                                                   and t.AccountingDocument = c.AccountingDocument
//                                                   and t.FiscalYear         = c.FiscalYear
//                                                   and t.FinancialAccountType = 'K'
//                                                   and t.ClearingJournalEntry = ''
//                                                   and t.InvoiceReference     = c.InvoiceReference
//                                                   and t.Supplier             = c.Supplier
//
//  left outer join I_BusinessPartner as t3 on t3.BusinessPartner = c.Supplier
//{
//  key c.CompanyCode,
//  key c.FiscalYear,
//  key c.PostingDate,
//      c.DocumentDate, 
//      //      c.ProfitCenter,
//      c.Supplier,
//      c.AccountingDocument,
//      //       @Semantics.amount.currencyCode: 'TransactionCurrency'
//      c.AmountInTransactionCurrency,
//      c.TransactionCurrency,
//      c.DueCalculationBaseDate,
//      dats_days_between( c.DueCalculationBaseDate, $session.system_date ) - G.tot_days as dats,
//      dats_add_days(c.DueCalculationBaseDate, G.tot_days,'INITIAL')                    as Due_date,
//      c.PaymentTerms,
//      d.SupplierName,
//      e.CustomerPaymentTermsName,
//      f.MinorityGroup                                                                  as defines,
//      c.PaymentTerms                                                                   as PaymentTerm,
//      c.InvoiceReference,
//      k.DocumentReferenceID,
//      c.ClearingJournalEntry,
//      c.AccountingDocumentType,
//      c.FollowOnDocumentType,
//      b.PurchaseOrderType,
//      t.ProfitCenter,
//       G.tot_days,
//      t3.BusinessPartnerType,
//     a.PostingDate as PostingDat 
//     
//}
//where
//  b.PurchaseOrderType <> ''  and 
////       a.PostingDate            >= $parameters.begda
////  and  a.PostingDate            <= $parameters.endda
//    f.MinorityGroup          is not initial
//  and(
//       c.AccountingDocumentType =  'KZ'
//    or c.AccountingDocumentType =  'AB'
//  )
////  and  c.GLAccount              != '0040503170'
//  
//  union
//  
//    select from    I_OperationalAcctgDocItem  as a
//
//     left outer join  I_OperationalAcctgDocItem  as a1 on  a1.AccountingDocument     = a.AccountingDocument
//                                                     and a1.CompanyCode            = a.CompanyCode
//                                                     and a1.AccountingDocumentType = 'RE'
//                                                     and a1.FiscalYear             = a.FiscalYear
//  
//    left outer join      I_PurchaseOrderAPI01       as b  on  b.CompanyCode   = a1.CompanyCode
//                                                     and b.PurchaseOrder = a1.PurchasingDocument
//
//    inner join      I_OperationalAcctgDocItem  as c  on  c.CompanyCode          = a.CompanyCode
//                                                     and c.AccountingDocument   = a.AccountingDocument
//                                                     and c.FiscalYear           = a.FiscalYear
//                                                     and c.FinancialAccountType = 'K'
//                                                     and c.ClearingJournalEntry = ''
//                                                     and c.Supplier             = a.Supplier
//
//    left outer join yterms_tmg                 as G  on G.paymentterms = c.PaymentTerms
//    inner join      I_Supplier                 as d  on d.Supplier = c.Supplier
//    left outer join I_CustomerPaymentTermsText as e  on  e.CustomerPaymentTerms = c.PaymentTerms
//                                                     and e.Language             = 'E'
//    inner join      I_SupplierCompany          as f  on  f.Supplier    = c.Supplier
//                                                     and f.CompanyCode = a.CompanyCode
//    left outer join I_JournalEntry             as k  on  k.CompanyCode        = a.CompanyCode
//                                                     and k.AccountingDocument = a.AccountingDocument
//                                                     and k.FiscalYear         = a.FiscalYear
//
//    inner join   I_OperationalAcctgDocItem     as t  on  t.CompanyCode        = c.CompanyCode
//                                                     and t.AccountingDocument = c.AccountingDocument
//                                                     and t.FiscalYear         = c.FiscalYear
//                                                     and t.FinancialAccountType = 'K'
//                                                     and t.ClearingJournalEntry = ''
//                                                     and t.Supplier             = c.Supplier
//
//   left outer join I_BusinessPartner as t3 on t3.BusinessPartner = c.Supplier
// 
//{
//  key a.CompanyCode,
//  key a.FiscalYear,
//  key c.PostingDate,
//      c.DocumentDate, 
////            a.ProfitCenter,
//      c.Supplier,
//      c.AccountingDocument,
//      c.AmountInTransactionCurrency,
//      c.TransactionCurrency,
//      c.DueCalculationBaseDate,
//      dats_days_between( c.DueCalculationBaseDate, $session.system_date ) - G.tot_days as dats,
//      c.DueCalculationBaseDate                   as Due_date,
//      c.PaymentTerms,
//      d.SupplierName,
//      e.CustomerPaymentTermsName,
//      f.MinorityGroup                                                                  as defines,
//      a.PaymentTerms                                                                   as PaymentTerm,
//      a.InvoiceReference,
//      k.DocumentReferenceID,
//      c.ClearingJournalEntry,
//      c.AccountingDocumentType,
//      c.FollowOnDocumentType,
//      b.PurchaseOrderType,
//      t.ProfitCenter,
//       G.tot_days,
//     t3.BusinessPartnerType,
//      a.PostingDate as PostingDat 
//
//
//}
//where
//
////      b.PurchaseOrderType <> ''  and 
//    f.MinorityGroup          is not initial
////  and  a.GLAccount              <> '0040503170'
//  //  and a.TransactionTypeDetermination <> 'DIF'
//  and
//  (
//
//    c.AccountingDocumentType =  'SA'
//
//  )

