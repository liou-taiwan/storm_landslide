function P=P_LMPT3(parm,x)
ga=parm(6);
if ga>0
if x<= parm(3)
    P=0.0000000000001;
else
P=gammainc((x-parm(3))/parm(2),parm(1));
end
elseif ga<0
P=1-gammainc((parm(3)-x)/parm(2),parm(1));
else
disp('ga=0, PT3=normal distribution')
end
