#!/bin/bash
grep 'weak_div(un)' *out > weakdiv
sed -e '1,$s/ Time =  //' weakdiv > tata
sed -e '1,$s/, ||weak_div(un)||_L2//' tata > toto
sed -e '1,$s/\/||un||_H1 =//' toto > weakdiv
rm -f tata toto
