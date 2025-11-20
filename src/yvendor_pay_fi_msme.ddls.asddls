//@AbapCatalog.sqlViewName: 'YVENFI_MSME'
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vendor pAYMENT fi msme'
define view entity YVENDOR_PAY_FI_MSME 
//with parameters
//    begda : ydatum,
//    endda : ydatum
    as select distinct from YVENDOR_PAY_FI_FOR_MSME as a
    inner join zsupplier_sum1_for_MSME as b on ( b.CompanyCode = a.CompanyCode and b.Supplier = a.Supplier  )
//                      and  b.Due_date  = a.Due_date and b.BusinessPlace = a.BusinessPlace)
    
//    ( begda: $parameters.begda, endda: $parameters.endda )
{
    key a.CompanyCode,
    key a.FiscalYear,
    key a.PostingDate, 
    a.ProfitCenter,
    a.Supplier,
//    '' as amt,
    b.AmountInTransaction as sumAmt,
case 
    when a.Status = 'X' or a.Status = 'Y'
    then coalesce(cast(a.amtcur as abap.dec(23, 2)), 0) - coalesce(a.Partialpayment, 0)
    else cast(a.AmountInTransactionCurrency as abap.dec(23, 2))
end as AmountInTransactionCurrency,
    a.TransactionCurrency,
    a.PurchaseOrderType,
    a.PaymentTerms,
    a.SupplierName,
    a.defines,
    a.dats,
    a.Due_date,
    a.DocumentReferenceID as InvoiceReference,
    a.AccountingDocumentType,
    a.AccountingDocument,
    a.DocumentDate,
    a.tot_days,
    a.BusinessPartnerGrouping,
    a.BusinessPartnerGroupingText,
    a.Status as STATUS,
    
    a.BusinessPlace,
    a.DueCalculationBaseDate,
    a.CustomerPaymentTermsName,
    a.paymentmethod,
    a.paymentstatus  
}

