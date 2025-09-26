function parm=LM_PT3(y2)
s=y2;
LCSCK=lcsck_hosking(s);
LCS=LCSCK(1);
L1=LCSCK(3);
L2=LCSCK(4);
if abs(LCS)<1/3
z=3*pi()*LCS^2;
alpha=(1+0.2906*z)/(z+0.1882*z^2+0.0442*z^3);
elseif abs(LCS)<1
z=1-abs(LCS);
alpha=(0.36067*z-0.59567*z^2+0.25361*z^3)/(1-2.78861*z+2.56096*z^2-0.77045*z^3);
else
disp('warning: abs(LCS)>1? estimation might be not OK!')
y2
end
a=alpha;
mu=L1;
% sigma=L2*pi()^(0.5)*a^(0.5)*gamma(a)/gamma(a+0.5);
sigma=L2*pi()^(0.5)*a^(0.5)*beta(a,.5)/gamma(.5);

ga=2*a^(-.5)*sign(LCS);
parm=[4/ga^2 0.5*sigma*abs(ga) mu-2*sigma/ga mu sigma ga];