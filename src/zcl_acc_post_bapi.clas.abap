CLASS zcl_acc_post_bapi DEFINITION
  PUBLIC
  CREATE PUBLIC .

  PUBLIC SECTION.

    DATA:lt_je_deep TYPE TABLE FOR ACTION IMPORT i_journalentrytp~post,
         wa_je_deep LIKE LINE OF lt_je_deep,
         w2         LIKE LINE OF wa_je_deep-%param-_withholdingtaxitems,
         w3         LIKE LINE OF w2-_currencyamount,
         lt_reverse_deep TYPE TABLE FOR ACTION IMPORT i_journalentrytp~reverse,
         wa_reverse_deep LIKE LINE OF lt_reverse_deep.

    TYPES : BEGIN OF ty_payl,
*             srno                         TYPE i,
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

*              customer                     TYPE i_customer-customer,
*              costcenter                   TYPE i_operationalacctgdocitem-costcenter,
*              debitcreditindicator         TYPE i_operationalacctgdocitem-debitcreditcode,
*              documentdate(10)             TYPE c,
*              specialgl(1)                 TYPE c,
*              taxcode                      LIKE w2-withholdingtaxcode,
*              taxtype                      LIKE w2-withholdingtaxtype,
*              TDSAmount                    LIKE w3-taxamount,
*              tdsbase                      LIKE w3-taxbaseamount,
*              housebank                    TYPE hbkid,
*              housebankaccount             TYPE hbkid,
*              WBSelement(15)               TYPE C,
*              DocumentItemText             TYPE i_operationalacctgdocitem-DocumentItemText,
*              AssignmentReference          TYPE i_operationalacctgdocitem-AssignmentReference,

            END OF ty_payl.

    CLASS-DATA:
      lv_cid     TYPE abp_behv_cid,
      it_pay     TYPE TABLE OF ty_payl,
      wa_pay     TYPE ty_payl,
      i_responce TYPE TABLE OF string.

  class-DATA: lt_supplier_entries TYPE TABLE OF ty_payl,
          lv_current_supplier TYPE i_supplier-supplier.

    CLASS-DATA:BEGIN OF w_head,
               LineItem LIKE  it_pay ,
               END OF w_head.

    METHODS MODIFY_REJECT IMPORTING VALUE(WA_REJECT) TYPE ty_payl .
    CLASS-METHODS MODIFY_REJECT1 IMPORTING VALUE(WA_REJECT1) TYPE ty_payl .

   CLASS-METHODS Create_ad IMPORTING value(wa_create) LIKE w_head
                            RETURNING VALUE(Resp1) TYPE string .
   CLASS-METHODS Create_ad1 IMPORTING value(wa_create1) LIKE w_head
                            RETURNING VALUE(Resp1) TYPE string .

    INTERFACES if_http_service_extension .
    iNTERFACES if_oo_adt_classrun  .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_ACC_POST_BAPI IMPLEMENTATION.


METHOD create_ad .

data(tab) = w_head .
DATA:lt_je_deep TYPE TABLE FOR ACTION IMPORT i_journalentrytp~post,
         wa_je_deep LIKE LINE OF lt_je_deep,
         w2         LIKE LINE OF wa_je_deep-%param-_withholdingtaxitems,
         w3         LIKE LINE OF w2-_currencyamount.


TRY.
        lv_cid = to_upper( cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ) ).
      CATCH cx_uuid_error.
        ASSERT 1 = 0.
    ENDTRY.

    DATA:doc      TYPE string,
         error    TYPE string,
         responce TYPE string,
        AMT1 TYPE P DECIMALS 2,
        AMT2 TYPE P DECIMALS 2.
    CLEAR: doc , error , responce.

    LOOP AT w_head-lineitem INTO DATA(wa_head).

    IF wa_head-partialpayment < 0.
        AMT1 = wa_head-partialpayment * -1.
        AMT2 = wa_head-partialpayment.
         ELSE.
            AMT1 = wa_head-partialpayment .
            AMT2 = wa_head-partialpayment * -1.
              ENDIF.
*    IF wa_head-AmountInTransactionCurrency < 0.
*        DATA(AMT1) = wa_head-AmountInTransactionCurrency * -1.
*        DATA(AMT2) = wa_head-AmountInTransactionCurrency.
*         ELSE.
*            AMT1 = wa_head-AmountInTransactionCurrency .
*            AMT2 = wa_head-AmountInTransactionCurrency * -1.
*              ENDIF.


      DATA(posting_dt)  = wa_head-postingdate+0(4)  && wa_head-postingdate+5(2)  && wa_head-postingdate+8(2).

      wa_je_deep-%cid   = lv_cid.
      wa_je_deep-%param = VALUE #( companycode                  = wa_head-companycode
                                   documentreferenceid          = wa_head-InvoiceReference
                                   createdbyuser                = sy-uname
                                   businesstransactiontype      = 'RFBU'
                                   accountingdocumenttype       = 'KZ'
                                   postingdate                  = sy-datum
                                   DocumentDate                 = sy-datum
                                   accountingdocumentheadertext = wa_head-AcountDocumentHeaderText

                                   _apitems = VALUE #( ( supplier      = wa_head-supplier
                                                         profitcenter  = wa_head-profitcenter
                                                         businessplace = wa_head-businessplace
*                                                         HouseBank    = 'HD11'
*                                                         HouseBankAccount = 'HD11'
                                                         SpecialGLCode = 'A'
                                          _currencyamount = VALUE #( ( currencyrole = '00'
                                                                        journalentryitemamount = amt1
                                                                        currency = wa_head-transactioncurrency ) ) ) )").

                                   _glitems = VALUE #( ( glaccount =  '0012500112' "'0012500150'
                                                         profitcenter  = '1001'
                                                         HouseBank    = 'HD11'
                                                         HouseBankAccount = 'HD11'
                                          _currencyamount = VALUE #( ( currencyrole = '00'
                                                                        journalentryitemamount = amt2
                                                                        currency = wa_head-transactioncurrency ) ) ) ) ).
      APPEND wa_je_deep TO lt_je_deep.
      CLEAR:wa_je_deep.


      MODIFY ENTITIES OF i_journalentrytp
      ENTITY journalentry
      EXECUTE post FROM lt_je_deep
      FAILED DATA(ls_failed_deep)
      REPORTED DATA(ls_reported_deep)
      MAPPED DATA(ls_mapped_deep).

      IF ls_failed_deep IS NOT INITIAL.
        LOOP AT ls_reported_deep-journalentry ASSIGNING FIELD-SYMBOL(<ls_reported_deep>).
          IF sy-tabix <> 1.
            IF <ls_reported_deep>-%msg->if_t100_dyn_msg~msgty = 'E'.
              DATA(lv_result) = <ls_reported_deep>-%msg->if_message~get_longtext( ).
              CONCATENATE '$$$$ Error :-' lv_result INTO responce .
              APPEND responce TO i_responce.
              CLEAR responce.
            ENDIF.
          ENDIF.
        ENDLOOP.
      ELSE.
        COMMIT ENTITIES BEGIN
        RESPONSE OF i_journalentrytp
        FAILED DATA(lt_commit_failed)
        REPORTED DATA(lt_commit_reported).
        ...
        COMMIT ENTITIES END.
        LOOP AT lt_commit_reported-journalentry INTO DATA(w).
          IF w-%msg->if_t100_dyn_msg~msgty = 'S'.
            responce  = |$$$$ Document :-{ w-%msg->if_t100_dyn_msg~msgv2+0(10) } Generated|.
            APPEND responce TO i_responce.
            CLEAR responce.
          ENDIF.
        ENDLOOP.
      ENDIF.

      CLEAR:wa_je_deep.

    ENDLOOP.

    data(ad1) = create_ad1( wa_create1 = w_head ) .

    DATA:json TYPE REF TO if_xco_cp_json_data.
    CLEAR:responce.

    xco_cp_json=>data->from_abap(
      EXPORTING
        ia_abap      = i_responce
      RECEIVING
        ro_json_data = json   ).
    json->to_string(
      RECEIVING
        rv_string =  responce ).

Resp1 = responce .

    LOOP AT w_head-lineitem INTO DATA(REJECT) WHERE STATUS = 'K' ." OR STATUS = 'Y'.
    data(reject_chk) = 'K' .
    MODIFY_REJECT1( WA_REJECT1 = REJECT ).
    ENDLOOP.




ENDMETHOD.


METHOD create_ad1.

  DATA(tab) = w_head.
  DATA: lt_reverse_deep TYPE TABLE FOR ACTION IMPORT i_journalentrytp~reverse,
         wa_reverse_deep LIKE LINE OF lt_reverse_deep.

  DATA: doc      TYPE string,
        error    TYPE string,
        responce TYPE string.
  CLEAR: doc, error, responce.

  LOOP AT w_head-lineitem INTO DATA(wa_head1).
    DATA(posting_dt)  = wa_head1-postingdate+0(4)  && wa_head1-postingdate+5(2)  && wa_head1-postingdate+8(2).

    wa_reverse_deep-companycode = wa_head1-companycode.
      wa_reverse_deep-fiscalyear = wa_head1-fiscalyear.
      wa_reverse_deep-accountingdocument = wa_head1-accountingdocument.
      wa_reverse_deep-%param = VALUE #(
                            postingdate = posting_dt
                            reversalreason = '01'
                            createdbyuser = sy-uname
                            ).

      APPEND wa_reverse_deep TO lt_reverse_deep.

    CLEAR: wa_reverse_deep.

    MODIFY ENTITIES OF i_journalentrytp
      ENTITY journalentry
      EXECUTE reverse FROM lt_reverse_deep
      FAILED DATA(ls_failed)
      REPORTED DATA(ls_reported)
      MAPPED DATA(ls_mapped).

    LOOP AT ls_reported-journalentry ASSIGNING FIELD-SYMBOL(<ls_reported1>).
        DATA(lv_result) = <ls_reported1>-%msg->if_message~get_text( ).
      ENDLOOP.

    COMMIT ENTITIES BEGIN
        RESPONSE OF i_journalentrytp
        FAILED DATA(lt_commit_failed)
        REPORTED DATA(lt_commit_reported).

        LOOP AT ls_mapped-journalentry ASSIGNING FIELD-SYMBOL(<ls_mapped>).

          CONVERT KEY OF i_journalentrytp FROM <ls_mapped>-%pid TO DATA(lv_key).
          <ls_mapped>-companycode = lv_key-companycode.
          <ls_mapped>-fiscalyear = lv_key-fiscalyear.
          <ls_mapped>-accountingdocument = lv_key-accountingdocument.
          EXIT.
        ENDLOOP.

        COMMIT ENTITIES END.

*    IF ls_failed IS NOT INITIAL.
*      LOOP AT ls_reported-journalentry ASSIGNING FIELD-SYMBOL(<ls_reported>).
*        IF <ls_reported>-%msg->if_t100_dyn_msg~msgty = 'E'.
*          DATA(lv_result) = <ls_reported>-%msg->if_message~get_longtext( ).
*          CONCATENATE '$$$$ Error :-' lv_result INTO responce.
*          APPEND responce TO i_responce.
*          CLEAR responce.
*        ENDIF.
*      ENDLOOP.
*    ELSE.
*
*        LOOP AT lt_commit_reported-journalentry INTO DATA(w).
*          IF w-%msg->if_t100_dyn_msg~msgty = 'S'.
*            responce  = |$$$$ Document :-{ w-%msg->if_t100_dyn_msg~msgv2+0(10) } Generated|.
*            APPEND responce TO i_responce.
*            CLEAR responce.
*          ENDIF.
*        ENDLOOP.
*      ENDIF.

      CLEAR:wa_reverse_deep.

  ENDLOOP.

  " JSON Response Conversion
  DATA: json TYPE REF TO if_xco_cp_json_data.
  xco_cp_json=>data->from_abap(
    EXPORTING
      ia_abap      = i_responce
    RECEIVING
      ro_json_data = json ).
  json->to_string(
    RECEIVING
      rv_string = responce ).

  Resp1 = responce.

ENDMETHOD.


  METHOD if_http_service_extension~handle_request.



    DATA(req) = request->get_form_fields(  ).
    response->set_header_field( i_name = 'Access-Control-Allow-Origin' i_value = '*' ).
    response->set_header_field( i_name = 'Access-Control-Allow-Credentials' i_value = 'true' ).

    DATA(body)  = request->get_text(  )  .
    xco_cp_json=>data->from_string( body )->write_to( REF #(  w_head ) ).

READ  TABLE w_head-lineitem INTO data(wa1) WITH KEY paymentstatus = 'Block'.
IF wa1-paymentstatus NE 'Block'.

READ  TABLE w_head-lineitem INTO data(wa) WITH KEY status = 'K' .
IF SY-subrc = 0 .
data(ad1) = create_ad( wa_create = w_head ) .
response->set_text( ad1 ) .

ELSE .

    TRY.
        lv_cid = to_upper( cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ) ).
      CATCH cx_uuid_error.
        ASSERT 1 = 0.
    ENDTRY.

    DATA:doc      TYPE string,
         error    TYPE string,
         responce TYPE string.

    CLEAR: doc , error , responce.

    data : amt1 tyPE string ,
       amt2 tyPE string ,
       amt tyPE string .

   LOOP AT w_head-lineitem INTO DATA(wa_head).
       if wa_head-partialpayment < 0.
            wa_head-partialpayment = wa_head-partialpayment * -1.
       endif.
       amt = wa_head-partialpayment + amt.
    ENDLOOP.

       IF amt < 0.
        amt1 = amt * -1.
         amt2 = amt.
         ELSE.
            AMT1 = amt .
            AMT2 = amt * -1.
              ENDIF.

 READ TABLE w_head-lineitem  INTO data(d1) index 1 .
*  IF D1-paymentstatus NE 'Block'.
    APPEND INITIAL LINE TO lt_je_deep ASSIGNING FIELD-SYMBOL(<je_deep>).
      DATA(posting_dt)  = wa_head-postingdate+0(4)  && wa_head-postingdate+5(2)  && wa_head-postingdate+8(2).

      <je_deep>-%cid   = lv_cid.
      <je_deep>-%param = VALUE #(
                                   companycode                  = d1-companycode
                                   documentreferenceid          = d1-InvoiceReference
                                   createdbyuser                = sy-uname
                                   businesstransactiontype      = 'RFBU'
                                   accountingdocumenttype       = 'KZ'
                                   postingdate                  = sy-datum
                                   DocumentDate                 = sy-datum
                                   accountingdocumentheadertext = d1-AcountDocumentHeaderText
                                   _apitems = VALUE #(
                                        ( supplier      = d1-supplier
                                          profitcenter  = d1-profitcenter
                                          businessplace = d1-businessplace
*                                          HouseBank    = 'HD11'
*                                          HouseBankAccount = 'HD11'
                                          _currencyamount = VALUE #( ( currencyrole = '00'
                                                                      journalentryitemamount = amt1
                                                                      currency = d1-transactioncurrency ) ) ) )
                                    _glitems = VALUE #( ( glaccount = '0012500112' "'0012500150'
                                                          ProfitCenter = '1001'
                                                          HouseBank    = 'HD11'
                                                          HouseBankAccount = 'HD11'
                                                          _currencyamount = VALUE #( ( currencyrole = '00'
                                                          journalentryitemamount = amt2
                                                        currency = d1-transactioncurrency ) ) ) ) ).

      MODIFY ENTITIES OF i_journalentrytp
      ENTITY journalentry
      EXECUTE post FROM lt_je_deep
      FAILED DATA(ls_failed_deep)
      REPORTED DATA(ls_reported_deep)
      MAPPED DATA(ls_mapped_deep).

      IF ls_failed_deep IS NOT INITIAL.
        LOOP AT ls_reported_deep-journalentry ASSIGNING FIELD-SYMBOL(<ls_reported_deep>).
          IF sy-tabix <> 1.
            IF <ls_reported_deep>-%msg->if_t100_dyn_msg~msgty = 'E'.
              DATA(lv_result) = <ls_reported_deep>-%msg->if_message~get_longtext( ).
              CONCATENATE '$$$$ Error :-' lv_result INTO responce .
              APPEND responce TO i_responce.
              CLEAR responce.
            ENDIF.
          ENDIF.
        ENDLOOP.
      ELSE.
        COMMIT ENTITIES BEGIN
        RESPONSE OF i_journalentrytp
        FAILED DATA(lt_commit_failed)
        REPORTED DATA(lt_commit_reported).
        ...
        COMMIT ENTITIES END.
        LOOP AT lt_commit_reported-journalentry INTO DATA(w).
          IF w-%msg->if_t100_dyn_msg~msgty = 'S'.
            responce  = |$$$$ Document :-{ w-%msg->if_t100_dyn_msg~msgv2+0(10) } Generated|.
            APPEND responce TO i_responce.
            CLEAR responce.
          ENDIF.
        ENDLOOP.
      ENDIF.

      CLEAR:wa_je_deep.



    DATA:json TYPE REF TO if_xco_cp_json_data.
    CLEAR:responce.

    xco_cp_json=>data->from_abap(
      EXPORTING
        ia_abap      = i_responce
      RECEIVING
        ro_json_data = json   ).
    json->to_string(
      RECEIVING
        rv_string =  responce ).

    response->set_text( responce ).

*    ELSE.
*     response->set_text( 'Payment Blocked' ).
*      ENDIF.

ENDIF.

*    LOOP AT w_head-lineitem INTO DATA(REJECT) WHERE STATUS = 'X' .
*    data(reject_chk) = 'X'.
*    MODIFY_REJECT( WA_REJECT = REJECT ).
*    ENDLOOP.
*  ENDMETHOD.

    LOOP AT w_head-lineitem INTO DATA(REJECT) WHERE STATUS = 'X'  OR STATUS = 'Y'.
    data(reject_chk) = 'X' .
    MODIFY_REJECT( WA_REJECT = REJECT ).
    ENDLOOP.

     ELSE.
     response->set_text( 'Can not Post because Payment is Blocked' ).
      ENDIF.

  ENDMETHOD.


  METHOD  MODIFY_REJECT.

 DATA : IT_REJECT TYPE TABLE OF ztb_acc_save.

    IT_REJECT = VALUE #(  (     client = SY-MANDT
                                        Accountingdocument          = wa_reject-accountingdocument
                                        Companycode                 = wa_reject-companycode
                                        Fiscalyear                  = wa_reject-fiscalyear
                                        Supplier                    = wa_reject-supplier
                                        Profitcenter                = wa_reject-profitcenter
                                        Postingdate                 = wa_reject-postingdate
                                        Amountintransactioncurrency = wa_reject-amountintransactioncurrency
                                        partialpayment              = wa_reject-partialpayment
                                        Businessplace               = wa_reject-businessplace
                                        Gl_Account                  = wa_reject-gl_account
                                        Currencyrole                = '00'
                                        Acountdocumentheadertext    = wa_reject-acountdocumentheadertext
                                        status                      = wa_reject-status
                                        paymentmethod               = wa_reject-paymentmethod
                                        paymentstatus               = wa_reject-paymentstatus   )   )   .

   modify ztb_acc_save FROM TABLE @it_REJECT.

 ENDMETHOD.


METHOD  MODIFY_REJECT1.

 DATA : IT_REJECT TYPE TABLE OF ztb_acc_sv_down.

    IT_REJECT = VALUE #(  (     client = SY-MANDT
                                        Accountingdocument          = wa_reject1-accountingdocument
                                        Companycode                 = wa_reject1-companycode
                                        Fiscalyear                  = wa_reject1-fiscalyear
                                        Supplier                    = wa_reject1-supplier
                                        Profitcenter                = wa_reject1-profitcenter
                                        Postingdate                 = wa_reject1-postingdate
                                        Amountintransactioncurrency = wa_reject1-amountintransactioncurrency
                                        partialpayment              = wa_reject1-partialpayment
                                        Businessplace               = wa_reject1-businessplace
                                        Gl_Account                  = wa_reject1-gl_account
                                        Currencyrole                = '00'
                                        Acountdocumentheadertext    = wa_reject1-acountdocumentheadertext
                                        status                      = wa_reject1-status
                                        paymentmethod               = wa_reject1-paymentmethod
                                        paymentstatus               = wa_reject1-paymentstatus     )   )   .

   modify ztb_acc_sv_down FROM TABLE @it_REJECT.

 ENDMETHOD.
ENDCLASS.
