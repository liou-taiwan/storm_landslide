clear
clc
close all
% plot RP of disasters
load disasterRP S T
   %save AMS and parm
%    T{i,10}=LL;
%    M=T{i,8};%max rain intensity of typhoon event
%    T{i,11}=parm;
%    T{i,12}=RP;

%% check RP isreal?
n=0;
for  i=1:length(T)
    if ~isreal(T{i,12})
       n=n+1;
       id(n,1)=i;
    end
end
%% add max RP for S
for i=1:length(S)
   if S(i).typhoon
       [M,I] = max(T{i,12});
      S(i).maxRP=M;
      S(i).m_duration=I;
      S(i).RP_1=T{i,12}(1);
      S(i).RP_3=T{i,12}(3);
      S(i).RP_6=T{i,12}(6);
      S(i).RP_12=T{i,12}(12);
      S(i).RP_24=T{i,12}(24);
      S(i).RP_48=T{i,12}(48);
      S(i).RP_72=T{i,12}(72);
      clear M I
   else
      S(i).maxRP=-999;
      S(i).m_duration=-999;    
      S(i).RP_1=-999;
      S(i).RP_3=-999;
      S(i).RP_6=-999;
      S(i).RP_12=-999;
      S(i).RP_24=-999;
      S(i).RP_48=-999;
      S(i).RP_72=-999;
   end
end

for i=1:length(S)
   if isnan(S(i).id) 
      S(i).id = -999;
   end
end
S = rmfield(S,'Tstart');
S = rmfield(S,'Tend');
shapewrite(S,'RP_TReAD')