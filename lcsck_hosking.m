function LCSCK=lcsck_hosking(s)
%LCSCK_HOSKING the sample LCS and LCK values from sample S,
%    where the dimension of S is N*1, and N is the length of sample S.
%    Probability weighted estimator was proposed by Hosking(1993), also
%    named plotting-position estimator.
%    Reference is as following: 
%    Hosking, J.R.M., Wallis, J.R., 1993. Some Statistics Useful in Regional Frequency Analysis. Water Resources Research, Vol. 29, No. 2, pp. 271-81.
%    Output includes 2 values- LCS and LCK of sample S- stored as LCSCK (1*2).

Y=sort(s);
for r=1:4
for i=1:length(s)
   bb(i)=Y(i)*((i-0.35)/length(s))^(r-1);
end
b(r)=sum(bb)/length(s);
end
L(1)=b(1);L(2)=2*b(2)-b(1);L(3)=6*b(3)-6*b(2)+b(1);L(4)=20*b(4)-30*b(3)+12*b(2)-b(1);
LCV=L(2)/L(1);LCS=L(3)/L(2);LCK=L(4)/L(2);LCSCK=[LCS LCK L(1) L(2)];