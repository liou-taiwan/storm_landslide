clear
clc
close all
%demo rainfall intensity of specific return period and duration
disp('importing data ...')
tic
load results4%for AMS 42years 1980~2021
% load results5%for AMS 21years  1980~2000
toc

%settings
RP=50;%years
du=48;%hr
cc=0;
if cc
cmin=140;%min of DDF
cmax=200;
end

%demo taiwan counties
disp('displaying Taiwan counties map ...')
tic
mapshow(S,'Facecolor','none')
axis([120 122 21.9 25.3])
toc
[X,Y] = meshgrid(120:.02:122,21.9:.02:25.3);
ss1=size(X);
TID=zeros(ss1(1),ss1(2));
disp('finding 0.02 grids in taiwan map ...')
tic
for i=1:length(S)
    xv=S(i).X;
    yv=S(i).Y;
   [in,on] = inpolygon(X(:),Y(:),xv,yv);
   %update TID
   TID(in)=1;
   clear in on xv yv
end
hold on
id=find(TID==1);
plot(X(id),Y(id),'d')
title('regrid')
clear id
toc

%check LM
figure
plot(LON(find(LM)),LAT(find(LM)),'o')
hold on
plot(LON(find(ZLM)),LAT(find(ZLM)),'+')
legend('landmark','zeros AMS')
title('TReAD unformated grids')
LM1=LM;LM1(find(ZLM))=0;
%demo IDF
disp('demo IDF ...')
tic
id=find(LM1);
v=zeros(ss(1),ss(2));
leo{220,1}=0;
for i=1:length(id)
parm=leo{id(i)}(du,:);
v(id(i))=DDF_LMPT3(parm,RP);
clear parm 
end
F = scatteredInterpolant(double(LON(id)),double(LAT(id)),v(id));
clear id
F.Method = 'nearest';
id=find(TID==0);
Z= F(X,Y);
Z(id)=nan;
figure
s=surface(X,Y,Z);
s.EdgeColor = 'none';
colorbar
axis equal
title(cat(2,'DDF under return period=',num2str(RP),', duration=',num2str(du)))
if cc
caxis([cmin cmax])
end
toc

save demoDDFresults ss LON LAT LM1 TID X Y id