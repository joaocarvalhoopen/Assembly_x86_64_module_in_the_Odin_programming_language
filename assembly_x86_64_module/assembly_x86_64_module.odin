package assembly_x86_64_module

import "core:fmt"
import "core:math"
import lc "core:c"

// when ODIN_OS == .Linux   do foreign import foo "./assembly_x86_64_module/sum_b.o"
when ODIN_OS == .Linux   do foreign import foo "sum_b.o"

foreign foo {

    // char * sum ( double * a, double * b, double * c, int len, char ** response )
    sum_b :: proc "c" ( a        : [ ^ ]f64,
                        b        : [ ^ ]f64,
                        c        : [ ^ ]f64,
                        length   : lc.int,
                        response : ^cstring ) ->
                        cstring ---
}

assembly_sum :: #force_inline proc (
	                   a        : [ ]f64,
                       b        : [ ]f64,
                       c        : [ ]f64,
                       length   : int,
                       response : ^cstring ) ->
                       cstring {

    res : cstring = sum_b( raw_data( a ),
         				   raw_data( b ),
              			   raw_data( c ),
                  		   i32( length ),
                     	   response )

    return res
}
