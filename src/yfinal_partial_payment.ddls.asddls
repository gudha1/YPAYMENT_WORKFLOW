//@AbapCatalog.sqlViewName: ''
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Partial Payment'
define view entity YFINAL_PARTIAL_PAYMENT 
//  with parameters//    begda : abap.dats,
//    endda : abap.dats
   as select from
   YPARTIAL_PAYMENT as a 
   left outer join YPARTIAL_PAYMENT2 as b on (b.InvoiceReference = a.AccountingDocument and 
                                          b.InvoiceReferenceFiscalYear = a.FiscalYear )
   left outer join I_Supplier as C on ( a.Supplier = C.Supplier )                                       
   left outer join I_Supplier as D on ( b.Supplier = D.Supplier )  
   left outer join I_PurchaseOrderAPI01 as E on ( E.PurchaseOrder = a.PurchasingDocument )
   left outer join I_PurchaseOrderAPI01 as F on ( F.PurchaseOrder = a.PurchasingDocument )  
   left outer join I_CustomerPaymentTermsText as g on ( g.CustomerPaymentTerms = F.PaymentTerms and g.Language = 'E' ) 
   left outer join yterms_tmg as h on h.paymentterms = a.PaymentTerms
   left outer join   I_SupplierCompany  as j on  j.Supplier    = a.Supplier
                                          and j.CompanyCode = a.CompanyCode
   left outer join I_PurchaseOrderItemAPI01 as k on k.PurchaseOrder = F.PurchaseOrder                                      
{

     key a.CompanyCode,
     key a.FiscalYear,
         a.PostingDate,
         a.Plant,
         a.AccountingDocument as miro_doc,
         a.InvoiceReference as vendor_ref_doc,
         a.AccountingDocumentType as vendor_ref_doctype,
         a.AmountInTransactionCurrency as invoice_amount,  
         a.AccountingDocumentItem as vendor_ref_lineitem,
         a.InvoiceReferenceFiscalYear as vendor_invoice_year,
         a.Supplier as MIRO_VENDOR,
         C.SupplierFullName as VEN_NAME,
         a.PurchasingDocument as VEN_PO,
         E.PurchaseOrderType as VEN_PO_TYPE,
         b.AmountInTransactionCurrency as payment_amount,
         @Semantics.amount.currencyCode: 'TransactionCurrency'
         ( a.AmountInTransactionCurrency - b.AmountInTransactionCurrency ) as pending_amount,
         b.TransactionCurrency,
         b.AccountingDocument as payment_doc,
         b.InvoiceReference as payment_ref_doc,
         b.AccountingDocumentType as payment_ref_doctype,
         b.AccountingDocumentItem as payment_ref_lineitem,
         b.InvoiceReferenceFiscalYear as pa_invoice_year,
         b.Supplier as PAY_VENDOR,
         b.PurchasingDocument as PAY_PO,
         F.PurchaseOrderType as PAY_PO_TYPE,
         D.SupplierFullName as PAY_VEN_NAME,
         g.CustomerPaymentTermsName,
         a.DueCalculationBaseDate,
      dats_days_between( a.DueCalculationBaseDate, $session.system_date ) - h.tot_days as dats,
         a.PaymentTerms,
         k.AccountAssignmentCategory,
         j.MinorityGroup as defines
}
 where b.DebitCreditCode = 'S'
