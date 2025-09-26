clear
clc
close all
%spatial: finding nearest TReAD grid
%time:    finding rainfall time series during typhoon events (not by disaster triggered time +-72hrs)
%determine return period by specific duration(1-48hr)
load results7 S T

% T{i,1}=x;
% T{i,2}=y;
% T{i,3}=cat(1,Tstart,Tend);
% T{i,5}=r0((Tstart(3)-1)*24+Tstart(4):(Tend(3)-1)*24+Tend(4));
% T{i,6}=parm;
du=1:72;
% extract maximum rainfall of time series
n=0;
for i=1:length(S) 
%     i
    if S(i).typhoon
    r=T{i,5};
    parm=T{i,6};

    for j=1:length(du)
    M(j,1) = max(movsum(r,du(j)));    
    end
    T{i,8}=M;

    %     %check M isempty
%     if isempty(M)
%         disp('M is empty, and pause')
%        pause 
%     end
    if ~isempty(parm)
    for j=1:length(du)
    P=P_LM_PT3(parm(du(j),:),M(j));
    
    %check P isreal
    if ~isreal(P)
    disp('P is not real, and PAUSE')
        pause
    end
    RP(j,1)=1/(1-P);
    clear  P
    end

    T{i,9}=RP;
    clear M RP r
    else
        n=n+1;
        jj(n)=i;
        xx(n)=S(i).X;
        yy(n)=S(i).Y;
x(n)=T{i,1};
y(n)=T{i,2};
    end
    end
end

%demo parm is empty
load results5 LAT LON LM 
plot(xx,yy,'dr')
hold on
id11=find(LM);
plot(LON(id11),LAT(id11),'+b')
axis equal


%% check AMS withou PARM     to be continued
disp('double check RP of each disaster')
% add T{i,10}=RP; using AMS + LMPT3
load results3 jj
for i=1:length(T)
%     i
    if ~isempty(T{i,2})
   %AMS for 42 years
   for j=1:length(jj)
       LL(j,:)=reshape(jj{j,2}(T{i,2},T{i,1},:),1,72);
%                    parm=parm_LM_PT3(y1);
   end
   %save AMS and parm
   T{i,10}=LL;
   M=T{i,8};%max rain intensity of typhoon event
   for j=1:length(LL)
       y1=LL(:,j);
   parm(j,:)=parm_LM_PT3(y1);
   P=P_LM_PT3(parm(j,:),M(j));
   RP(j,1)=1/(1-P);
   clear y1 P
   end
   T{i,11}=parm;
   T{i,12}=RP;
   clear LL RP parm M
    end
end

%% demo DDF map using parm
load demoDDFresults LM1 TID X Y
RP1=50;
du1=1;
figure
subplot(1,2,1)
%demo IDF
disp('demo IDF ...')
tic
n=0;
for i=1:length(T)
    if ~isempty(T{i,6})
        n=n+1;
parm=T{i,6}(du1,:);
v(n,1)=DDF_LMPT3(parm,RP1);
XX(n,1)=S(i).X;
YY(n,1)=S(i).Y;
clear parm
    end
end
F = scatteredInterpolant(XX,YY,v);
clear id
F.Method = 'nearest';
id=find(TID==0);
Z= F(X,Y);
Z(id)=nan;
% figure
s=surface(X,Y,Z);
s.EdgeColor = 'none';
colorbar
axis equal
title(cat(2,'DDF under return period=',num2str(RP1),', duration=',num2str(du1)))
% if cc
% cmin=350;
% cmax=1700;
cmin=40;
cmax=185;
caxis([cmin cmax])
% end
% toc

subplot(1,2,2)
%demo IDF
disp('demo IDF ...')
tic
n=0;
for i=1:length(T)
    if ~isempty(T{i,11})%<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
        n=n+1;
parm=T{i,11}(du1,:);%<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
v(n,1)=DDF_LMPT3(parm,RP1);
XX(n,1)=S(i).X;
YY(n,1)=S(i).Y;
clear parm
    end
end
F = scatteredInterpolant(XX,YY,v);
clear id
F.Method = 'nearest';
id=find(TID==0);
Z= F(X,Y);
Z(id)=nan;
% figure
s=surface(X,Y,Z);
s.EdgeColor = 'none';
colorbar
axis equal
title(cat(2,'DDF under return period=',num2str(RP1),', duration=',num2str(du1)))
% if cc
% cmin=350;
% cmax=1700;
cmin=40;
cmax=185;
caxis([cmin cmax])
% end
% toc

%% write out
save disasterRP S T