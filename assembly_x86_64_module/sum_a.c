#include <stdlib.h>
#include <string.h>

char * sum_A ( double * a,
               double * b,
               double * c,
               int len,
               char ** response ) {

    for( int i = 0; i < len; i++ ) {

        c[i] = a[i] + b[i];
    }

    *response = "Hellope!";

    char * res = ( char* ) malloc( sizeof( "Hello" ) );
    if ( res == NULL ) {

        return NULL;
    }

    char* my_ptr = res;

    *my_ptr = 'H';
    my_ptr ++;
    *my_ptr = 'e';
    my_ptr ++;
    *my_ptr = 'l';
    my_ptr ++;
    *my_ptr = 'l';
    my_ptr ++;
    *my_ptr = 'o';
    my_ptr ++;
    *my_ptr = '\0';

    return res;
}
