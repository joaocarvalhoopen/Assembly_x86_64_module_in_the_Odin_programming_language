package main

import "core:fmt"
import "core:math"

import x86_64 "./assembly_x86_64_module"

LENGTH_SLICE :: 5

main :: proc ( ) {

	a        : [ ]f64 = { 0, 1, 2, 3, 4 }
	b        : [ ]f64 = { 0, 1, 2, 3, 4 }
	c        : [ LENGTH_SLICE ]f64
	lenght   : int = LENGTH_SLICE
	response : cstring

	fmt.printfln( "Start call to assembly x86_64:" )

	fmt.printfln( "a : %v", a )

	fmt.printfln( "b : %v", b )

	res : cstring = x86_64.assembly_sum(
		                   	a,
							b,
							c[ : ],
							lenght,
							& response )

	fmt.printfln( "c[ i ] = a[ i ] + b[ i ]" )

	fmt.printfln( "c : %v", c[ : ] )

	fmt.printfln( "response : [ %s ]", response )

	fmt.printfln( "res : [ %s ]", res )

	fmt.printfln( "...the end!" )
}
