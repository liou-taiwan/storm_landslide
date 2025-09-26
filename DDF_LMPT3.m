function DDF=DDF_LMPT3(parm,T)
ga=parm(6);
if ga>0
DDF=gammaincinv((1-1./T),parm(1))*parm(2)+parm(3);
elseif ga<0
DDF=-gammaincinv((1./T),parm(1))*parm(2)+parm(3);
else
disp('ga=0, PT3=normal distribution')
end
