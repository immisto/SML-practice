val three = 3;
three;

val five = 3+2;
five;

three + five;

fun double(x) = 2*x;
double;

fun max(x:int,y:int,z:int) =
    if ((x>y) andalso (x>z)) then x
        else (if (y>z) then y else z);
max(3,2,2);

fun factorial(x) = if x=0 then 1
    else x*factorial(x-1);
factorial(5);
factorial(10);

fun gcd(m,n):int = if m=n then n
                   else if m>n then gcd(m-n,n)
                   else gcd(m,n-m);

gcd(12,30);
gcd(1,20);
gcd(126,2357);
gcd(125,56345);

fun concat(x,y) = if x=[] then y
        else hd(x)::concat(tl(x),y);

fun length(L) = 
    if (L=nil) then 0
    else 1+length(tl(L));

fun reverse(L)=
    if L=nil then nil
    else reverse(tl(L)) @ [hd(L)];

(* doubleall *)
fun doubleall(L) =
    if L=[] then []
    else (2*hd(L))::doubleall(tl(L));

(* filter_even - function that keeps only the even numbers in a list *)
fun filter_even(L) =
    if L=[] then []
    else if hd(L) mod 2=0 then hd(L)::filter_even(tl(L))
    else filter_even(tl(L));

(* sum_list - function that sums the elemtns of a list *)
fun sum_list(L) =
    if L= [] then 0
    else hd(L) + sum_list(tl(L));

fun fact(0) = 1
  | fact(n) = n*fact(n-1);

fun length(nil) = 0
  | length(h::t) = 1 + length(t);

fun concat([],L) = L
  | concat(h::t,L) = h :: concat(t,L);

open Math;