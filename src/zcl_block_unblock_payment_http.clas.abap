class ZCL_BLOCK_UNBLOCK_PAYMENT_HTTP definition
  public
  create public .

public section.
     TYPES : BEGIN OF ty_payl,
              companycode                  TYPE i_operationalacctgdocitem-companycode,
              FiscalYear                   TYPE i_operationalacctgdocitem-fiscalyear,
              AccountingDocument           TYPE i_operationalacctgdocitem-AccountingDocument,
              ProfitCenter                 TYPE i_operationalacctgdocitem-profitcenter,
              postingdate(10)              TYPE c,
              supplier                     TYPE i_supplier-supplier,
              AmountInTransactionCurrency  TYPE i_operationalacctgdocitem-amountintransactioncurrency,
              PartialPayment               TYPE i_operationalacctgdocitem-amountintransactioncurrency,
              TransactionCurrency          TYPE i_operationalacctgdocitem-TransactionCurrency,
              InvoiceReference             TYPE XBLNR,
              AccountingDocumentType       TYPE i_journalentrytp-accountingdocumenttype,
              businessplace                TYPE i_operationalacctgdocitem-businessplace,
              gl_account                   TYPE i_operationalacctgdocitem-GLAccount,
              currencyrole                 TYPE i_operationalacctgdocitem-amountintransactioncurrency,
              AcountDocumentHeaderText     TYPE i_journalentrytp-accountingdocumentheadertext,
              taxsection                   TYPE I_OperationalAcctgDocItem-TaxSection,
              status(1)                    type c,
              paymentstatus                type string,
              paymentmethod                type string,
            END OF ty_payl.

    CLASS-DATA: lv_cid     TYPE abp_behv_cid,
                it_pay     TYPE TABLE OF ty_payl,
                wa_pay     TYPE ty_payl,
                i_responce TYPE TABLE OF string.

   CLASS-DATA: lt_supplier_entries TYPE TABLE OF ty_payl,
               lv_current_supplier TYPE i_supplier-supplier.

   CLASS-DATA: BEGIN OF w_head,
                LineItem LIKE  it_pay ,
               END OF w_head.

         DATA action TYPE string .


  interfaces IF_HTTP_SERVICE_EXTENSION .

protected section.
CLASS-DATA FLF TYPE C.
private section.
CLASS-DATA FLG TYPE C.

ENDCLASS.



CLASS ZCL_BLOCK_UNBLOCK_PAYMENT_HTTP IMPLEMENTATION.


  method IF_HTTP_SERVICE_EXTENSION~HANDLE_REQUEST.

    DATA(req) = request->get_form_fields(  ).
    response->set_header_field( i_name = 'Access-Control-Allow-Origin' i_value = '*' ).
    response->set_header_field( i_name = 'Access-Control-Allow-Credentials' i_value = 'true' ).
    action = VALUE #( req[ name = 'save' ]-value OPTIONAL ) .

    DATA(body)  = request->get_text(  )  .
    xco_cp_json=>data->from_string( body )->write_to( REF #(  w_head ) ).

 IF ACTION = 'Block'.

     DATA : IT_SAVE TYPE TABLE OF ztb_acc_save,
            WA_SAVE TYPE ztb_acc_save.

   LOOP AT W_HEAD-LINEITEM INTO DATA(LV).

                                        WA_SAVE-companycode                 = LV-companycode   .
                                        WA_SAVE-FiscalYear                  = LV-FiscalYear   .
                                        WA_SAVE-AccountingDocument          = |{ LV-AccountingDocument ALPHA = IN }|.
                                        WA_SAVE-ProfitCenter                = LV-ProfitCenter   .
                                        WA_SAVE-postingdate                 = LV-postingdate   .
                                        WA_SAVE-supplier                    = |{ LV-supplier ALPHA = IN }| .
                                        WA_SAVE-PartialPayment              = LV-PartialPayment   .
                                        WA_SAVE-AmountInTransactionCurrency = LV-amountintransactioncurrency   .
                                        WA_SAVE-InvoiceReference            = LV-InvoiceReference   .
                                        WA_SAVE-businessplace               = LV-businessplace   .
                                        WA_SAVE-gl_account                  = LV-gl_account   .
                                        WA_SAVE-currencyrole                = LV-currencyrole   .
                                        WA_SAVE-AcountDocumentHeaderText    = LV-AcountDocumentHeaderText   .
                                        WA_SAVE-status                      = ''   .    "LV-status   .
                                        WA_SAVE-paymentstatus               = 'Block'   .
                                        WA_SAVE-paymentmethod               = LV-paymentmethod    .

       APPEND WA_SAVE TO IT_SAVE.
       CLEAR: LV.
  ENDLOOP.
       modify ztb_acc_save FROM TABLE  @IT_SAVE.
       response->set_text( 'Payment Blocked' ).

 ELSEIF ACTION = 'Unblock'.

   LOOP AT W_HEAD-LINEITEM INTO DATA(LV1).

                                        WA_SAVE-companycode                 = LV1-companycode  .
                                        WA_SAVE-FiscalYear                  = LV1-FiscalYear  .
                                        WA_SAVE-AccountingDocument          = |{ LV1-AccountingDocument ALPHA = IN }| .
                                        WA_SAVE-ProfitCenter                = LV1-ProfitCenter  .
                                        WA_SAVE-postingdate                 = LV1-postingdate  .
                                        WA_SAVE-supplier                    = |{ LV1-supplier ALPHA = IN }| .
                                        WA_SAVE-PartialPayment              = LV1-PartialPayment  .
                                        WA_SAVE-AmountInTransactionCurrency = LV1-amountintransactioncurrency  .
                                        WA_SAVE-InvoiceReference            = LV1-InvoiceReference  .
                                        WA_SAVE-businessplace               = LV1-businessplace  .
                                        WA_SAVE-gl_account                  = LV1-gl_account  .
                                        WA_SAVE-currencyrole                = LV1-currencyrole  .
                                        WA_SAVE-AcountDocumentHeaderText    = LV1-AcountDocumentHeaderText  .
                                        WA_SAVE-status                      = ''  .    " LV1-status  .
                                        WA_SAVE-paymentstatus               = 'Unblock'  .
                                        WA_SAVE-paymentmethod               = LV1-paymentmethod .
       APPEND WA_SAVE TO IT_SAVE.
       CLEAR: LV1.

  ENDLOOP.
       modify ztb_acc_save FROM TABLE  @IT_SAVE.
       response->set_text( 'Payment Unblocked' ).
 ENDIF.
  endmethod.
ENDCLASS.
