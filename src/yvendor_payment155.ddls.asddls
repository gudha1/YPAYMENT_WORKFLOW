//@AbapCatalog.sqlViewName: 'YVENDOR_PAY'
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor Payment Workflow'
@Metadata.ignorePropagatedAnnotations: true
define view entity YVENDOR_PAYMENT155
  with parameters
    begda : abap.dats,
    endda : abap.dats
 
   as select from    YVENDOR_PAYMENT ( begda: $parameters.begda, endda: $parameters.endda)  as A
                                                    
                                              
{ 
  key $session.client as MANDT1 ,
  key A.CompanyCode,
  key A.FiscalYear,
  key A .Plant,
  key A.PurchaseOrder,
      A.PostingDate,
      A.PurchaseOrderType,
      A.Supplier,
      A.AccountingDocument,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      A.AmountInTransactionCurrency,
      A.TransactionCurrency,
      A.DueCalculationBaseDate,
      A.dats ,
      A.PaymentTerms,      
      A.SupplierName,
      A.CustomerPaymentTermsName,
      A.defines,
      A.AccountAssignmentCategory,
      A.InvoiceReference


}




union
   
 
  select from YVENDOR_PAYMENT  ( begda: $parameters.begda, endda: $parameters.endda) as G
  
  left outer join I_OperationalAcctgDocItem as H on (H.InvoiceReference is not initial and
                                                     H.CompanyCode  =  G.CompanyCode and H.Supplier = G.Supplier  )


                                                    
  {
  key G.MANDT1,
  key G.CompanyCode,
  key G.FiscalYear,
  key G.Plant,
  key G.PurchaseOrder, 
      G.PostingDate,
      G.PurchaseOrderType,
      G.Supplier,
      G.AccountingDocument,
      H.AmountInTransactionCurrency ,
      G.TransactionCurrency,
      G.DueCalculationBaseDate,
      G.dats,
      G.PaymentTerms,      
      G.SupplierName,
      G.CustomerPaymentTermsName,
      G.defines,
      G.AccountAssignmentCategory ,
      H.InvoiceReference 
  
  }   
//  group by                                                 
  

  

  
