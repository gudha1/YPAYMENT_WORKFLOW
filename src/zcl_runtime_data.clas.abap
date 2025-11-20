CLASS zcl_runtime_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  INTERFACES if_oo_adt_classrun .

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_RUNTIME_DATA IMPLEMENTATION.


METHOD if_oo_adt_classrun~main.

DATA : it_tab TYPE STANDARD TABLE OF yterms_tmg.

it_tab = VALUE #(
           ( paymentterms   = '0003' tot_days = '14')
           ( paymentterms   = '0004' tot_days = '0')
           ( paymentterms   = '0005' tot_days = '0')
           ( paymentterms   = '0006' tot_days = '0')
           ( paymentterms   = '0007' tot_days = '15')
           ( paymentterms   = '0008' tot_days = '15')
           ( paymentterms   = 'NT00' tot_days = '0')
           ( paymentterms   = 'NT08' tot_days = '8')
           ( paymentterms   = 'NT30' tot_days = '30')
           ( paymentterms   = 'NT45' tot_days = '45')
           ( paymentterms   = 'NT60' tot_days = '65')
           ( paymentterms   = 'Z107' tot_days = '7')
           ( paymentterms   = 'Z207' tot_days = '7')
           ( paymentterms   = 'Z307' tot_days = '7')
           ( paymentterms   = 'Z407' tot_days = '7')
           ( paymentterms   = 'Z001' tot_days = '1')
           ( paymentterms   = 'Z010' tot_days = '10')
           ( paymentterms   = 'Z015' tot_days = '15')
           ( paymentterms   = 'Z020' tot_days = '20')
           ( paymentterms   = 'Z025' tot_days = '25')
           ( paymentterms   = 'Z030' tot_days = '30')
           ( paymentterms   = 'Z045' tot_days = '45')
           ( paymentterms   = 'Z060' tot_days = '60')
           ( paymentterms   = 'Z090' tot_days = '90')
           ( paymentterms   = 'Z107' tot_days = '7')
           ( paymentterms   = 'Z207' tot_days = '7')
           ( paymentterms   = 'Z307' tot_days = '7')
           ( paymentterms   = 'Z407' tot_days = '7')
           ( paymentterms   = 'ZAPO' tot_days = '0')

 ) .

MODIFY  yterms_tmg  FROM TABLE  @it_tab.

  IF  sy-subrc = 0 .
    out->write( 'successfully Inserted' ).
  ELSE .
    out->write( 'Not sucessfully inserted' ) .
  ENDIF.

ENDMETHOD.
ENDCLASS.
