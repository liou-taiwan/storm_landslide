clear
clc
close all
% given spatial resolution of Taiwan by typhoon-event based(new trial)
%settings
SR=.4;

TX=120:SR:122;
TY=22:SR:25.25;
[XT,YT] = meshgrid(TX,TY);
figure
disp('importing MASK.SHP ...')
tic
% load Taiwan_mask  <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
% ST=shaperead('MASK.shp');
% mapshow(ST);
% plot(ST.X,ST.Y,'-')<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
toc
hold on
plot(XT,YT,'o')
%% 1. warm season raifall
load results8 rain4 rain6
load results4 LAT LON% LM
load demoDDFresults LM1%ss LON LAT
ss=size(XT);
WSR=nan(ss(1),ss(2));
rain66=mean(rain6,3);
figure
% id=find(~LM1);
% rain66(id)=nan;clear id
s=surface(LON,LAT,rain66);
s.EdgeColor = 'none';
colorbar
title('average of warm season rainfall during 1980~2021')
for i=1:ss(1)
    for j=1:ss(2)
        xmin=XT(i,j)-SR*.5;
        xmax=XT(i,j)+SR*.5;
        ymin=YT(i,j)-SR*.5;
        ymax=YT(i,j)+SR*.5;
        id=find(LON>xmin & LON<=xmax & LAT>ymin & LAT<=ymax);
        if ~isempty(id)
            %updating WSR
            WSR(i,j)=mean(rain66(id));
        end
        clear id
    end
end
figure
s1=surface(XT,YT,WSR);
%write xls
A1{1,1}='lon';%lon
A1{1,2}='lat';%lat
A1{1,3}='warm_season_rainfall';
for i=1:prod(size(XT))
    A1{1+i,1}=XT(i);
    A1{1+i,2}=YT(i);
    A1{1+i,3}=WSR(i);
end
xlswrite('warm_season_rain.xls',A1)
%
s1.EdgeColor = 'none';
colorbar
title('warm season rainfall')
hold on
% plot(ST.X,ST.Y,'-')  <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
axis equal
% load disasterRP S T
% for i=1:length(S)
%    if S(i).typhoon
%    x=T{i,1};
%    y=T{i,2};
%    yy(n,5)=rain6(y,x);
%    end
% end
%% 2. calculate max I1, I24, I72


% plot figures (I1, I24, I72 VS total typhoon rainfall)
%               RPmax VS total rainfall
%               RPmax VS slope volumn
%               RPmax VS slope frequency
load disasterRP S T

% settings
jj=0;%using 地調所經驗公式推估崩塌體積

% S as slope disasters
% T as rainfall characteristics
   %save AMS and parm
%    T{i,10}=LL;
%    M=T{i,8};%max rain intensity of typhoon event
%    T{i,11}=parm;
%    T{i,12}=RP;

%% calculate average of May-October, July-October, typhoon rainfall
load results8 rain4 rain6
disp('importing xls file ...')
tic
% [num,txt,raw] =xlsread('D:\麒文小童論文\110IDF小童論文\disaster資料庫(100-107年)');
 [num,txt,raw] =xlsread('disaster資料庫(100-107年)');
 
 toc
raw{1,41}='I1';
raw{1,42}='I24';
raw{1,43}='I72';
raw{1,44}='Jul-Otc';
raw{1,45}='May-Otc';
raw{1,46}='Volumn';
raw{1,47}='Max-return-period';
   for leo=1:72
   raw{1,47+leo}=cat(2,'Return-Period-hr',num2str(leo));%return period
   end
   for leo=1:72
   raw{1,119+leo}=cat(2,'Max-Rain-hr',num2str(leo));%return period
   end
%% add max RP for S
n=0;
for i=1:length(S)
   if S(i).typhoon
   n=n+1;    
   M=T{i,8};%max rain intensity of typhoon event
   x=T{i,1};
   y=T{i,2};
% T{i,1}=x;
% T{i,2}=y;
   yy(n,1)=M(1);
   yy(n,2)=M(24);
   yy(n,3)=M(72);
   yy(n,4)=rain4(y,x);
   yy(n,5)=rain6(y,x);
   yy(n,7)=max(T{i,12});%max-return period
   yy(n,8)=S(i).X;%lon;
   yy(n,9)=S(i).Y;%lat;
   
   %add attributes
   raw{1+i,41}=M(1);
   raw{1+i,42}=M(24);
   raw{1+i,43}=M(72);
   raw{1+i,44}=rain4(y,x);
   raw{1+i,45}=rain6(y,x);
   raw{1+i,47}=max(T{i,12});%max-return period

   for leo=1:72
   raw{1+i,47+leo}=T{i,12}(leo);%return period hr
   end
   for leo=1:72
   raw{1+i,119+leo}=T{i,8}(leo);%Max Rain hr
   end

   clear M
%    if jj
   if ~isnan(raw{1+i,18}) & ~isnan(raw{1+i,19})
      raw{1+i,46}= raw{1+i,18}*raw{1+i,19};
   elseif ~isnan(raw{1+i,18}) & jj
       %to be continued
       if raw{1+i,18}<0.1
           raw{1+i,46}= raw{1+i,18}*1;
       elseif raw{1+i,18}<1
           raw{1+i,46}= raw{1+i,18}*2;
       elseif raw{1+i,18}<10
           raw{1+i,46}= raw{1+i,18}*5;
       else
           raw{1+i,46}= raw{1+i,18}*10;
       end       
   end
%    end
   if ~isempty(raw{1+i,46})
       yy(n,6)=raw{1+i,46};%landslide volumn
   else
       yy(n,6)=-999;
   end
   end

end
%% raw disaster points to spatial resolution(SR) 
ss=size(XT);
nXY=zeros(ss(1),ss(2));
for i=1:length(yy)
    x1=yy(i,8);
    y1=yy(i,9);
   d=((x1-XT).^2+(y1-YT).^2).^.5;
  [M I] = min(d,[],'all','linear');
  lon=ceil(I/ss(1));
  lat=mod(I,ss(1));if lat==0, lat=ss(1);,end
  if nXY(I)==0
    nXY(I)=1;
    LL{lat,lon}=yy(i,:);
  else
    nXY(I)=nXY(I)+1;  
    LL{lat,lon}=cat(1,LL{lat,lon},yy(i,:));
  end
  %double check x,y, lon, lat
  x1
  y1
  XT(lat,lon)
  YT(lat,lon)
    clear d x1 y1 M I lon lat
end

%% demo
%settings
minN=19;

n1=0;
for i=1:ss(1)
    for j=1:ss(2)
        nn=nXY(i,j);
        
        if nn>minN
           n1=n1+1;leo=mean(LL{i,j},1);%leo=median(LL{i,j},1);
           if n1==1
              y1=leo(1);%I1
              y2=leo(2);%I24
              y3=leo(3);%I72
%               y5=leo(5);%May-Otc
y5=WSR(i,j);%May-Otc
              y7=leo(7);%Return Period
              y_x=XT(i,j);
              y_y=YT(i,j);
           else
              y1=cat(1,y1,leo(1));
              y2=cat(1,y2,leo(2));
              y3=cat(1,y3,leo(3));
              y5=cat(1,y5,WSR(i,j));   
              y7=cat(1,y7,leo(7));
              y_x=cat(1,y_x,XT(i,j));
              y_y=cat(1,y_y,YT(i,j));
           end
           clear leo
        end
        clear nn
    end
end
n1
% figure
% subplot(3,1,1)
% plot(yy(:,4),yy(:,1),'ro')
% title('I1 VS July-October')
% subplot(3,1,2)
% plot(yy(:,4),yy(:,2),'ro')
% title('I24 VS July-October')
% subplot(3,1,3)
% plot(yy(:,4),yy(:,3),'ro')
% title('I72 VS July-October')

figure
subplot(1,3,1)
% plot(yy(:,5),yy(:,1),'ro')
% mdl = fitlm(yy(:,5),yy(:,1));
plot(y5,y1,'ro')
mdl = fitlm(y5,y1);

hold on
a=table2array(mdl.Coefficients(2,1));
b=table2array(mdl.Coefficients(1,1));
% plot([min(yy(:,5)) max(yy(:,5))],[a*min(yy(:,5))+b a*max(yy(:,5))+b] )
plot([min(y5) max(y5)],[a*min(y5)+b a*max(y5)+b] )
title(cat(2,'I1 VS May-October, y=',num2str(a),'*x+',num2str(b),', R^2=',num2str(mdl.Rsquared.Ordinary)))
xlabel('average of warm season rainfall')
ylabel('1-hr rainfall')
subplot(1,3,2)
% plot(yy(:,5),yy(:,2),'ro')
% mdl = fitlm(yy(:,5),yy(:,2));%<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
plot(y5,y2,'ro')
mdl = fitlm(y5,y2);%<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
hold on
a=table2array(mdl.Coefficients(2,1));
b=table2array(mdl.Coefficients(1,1));
% plot([min(yy(:,5)) max(yy(:,5))],[a*min(yy(:,5))+b a*max(yy(:,5))+b] )
plot([min(y5) max(y5)],[a*min(y5)+b a*max(y5)+b] )
title(cat(2,'I24 VS May-October, y=',num2str(a),'*x+',num2str(b),', R^2=',num2str(mdl.Rsquared.Ordinary)))%<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
xlabel('average of warm season rainfall')
ylabel('24-hr rainfall')%<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
subplot(1,3,3)
% plot(yy(:,5),yy(:,3),'ro')
% mdl = fitlm(yy(:,5),yy(:,3));%<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
plot(y5,y3,'ro')
mdl = fitlm(y5,y3);%<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
hold on
a=table2array(mdl.Coefficients(2,1));
b=table2array(mdl.Coefficients(1,1));
% plot([min(yy(:,5)) max(yy(:,5))],[a*min(yy(:,5))+b a*max(yy(:,5))+b] )
plot([min(y5) max(y5)],[a*min(y5)+b a*max(y5)+b] )
title(cat(2,'I72 VS May-October, y=',num2str(a),'*x+',num2str(b),', R^2=',num2str(mdl.Rsquared.Ordinary)))%<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
xlabel('average of warm season rainfall')
ylabel('72-hr rainfall')%<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
%% warm season rainfall VS max-RP
figure
semilogy(y5,y7,'o')
hold on
mdl = fitlm(y5,log10(y7));
a=table2array(mdl.Coefficients(2,1));
b=table2array(mdl.Coefficients(1,1));
semilogy([min(y5) max(y5)],10.^[a*min(y5)+b a*max(y5)+b] )
xlswrite('mean_MRP_WarmSeasonRain',num2cell(cat(2,y5,log10(y7))) )%<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
xlabel('average of warm season rainfall')
ylabel('max return period (yr) of each typhoon')
%% slope volumn
figure
id=find(yy(:,6)>0);
loglog(yy(id,6),yy(id,7),'o')
xlabel('landslide volumn')
ylabel('max return period (yr) of each typhoon')
%
xlswrite('results20250825',raw) %write out for volumn and max return period, and I1-72 and RP1-72<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
%
title(cat(2,'n=',num2str(length(id))))
V=log10(yy(id,6));minV=min(V)
maxV=max(V)
RP=log10(yy(id,7));step=.52;%<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
Vbin=minV:step:maxV;
nbin=zeros(1,length(Vbin));
for i=1:length(V)
xbin=ceil((V(i)-minV)/step);
if xbin==0
   xbin=1; 
end
nbin(xbin)=nbin(xbin)+1;
if nbin(xbin)==1
    RPbin=[V(i) RP(i)];
    JJ{1,xbin}=RPbin;
else
    RPbin=JJ{1,xbin};
    RPbin=cat(1,RPbin,[V(i) RP(i)]);
    JJ{1,xbin}=RPbin;
end
clear RPbin xbin
end
% plot
hold on
for i=1:length(JJ)
   VR(i,:)=median(JJ{1,i}); 
end
loglog(10.^VR(:,1),10.^(VR(:,2)),'rd')
for i=1:length(JJ)
%    VR(i,:)=mean(JJ{1,i}); 
   y = quantile(JJ{1,i}(:,2),[0.25 0.75])
   loglog(10.^[VR(i,1) VR(i,1)],10.^(y),'-b+')
end
mdl = fitlm(VR(2:7,1),VR(2:7,2));
hold on
a=table2array(mdl.Coefficients(2,1));
b=table2array(mdl.Coefficients(1,1));
loglog(10.^[1 7],10.^[a*1+b a*7+b],'k-' )
title(cat(2,'50th regression line, n=',num2str(length(id))))
legend('raw data','50th','25th to 75th')
% to be continued

%% slope frequency

%% save csv file
A{1,1}='lon';%lon
A{1,2}='lat';%lat
A{1,3}='I1';
A{1,4}='I24';
A{1,5}='I72';
A{1,6}='warm_season_rainfall';
A{1,7}='RP';
for i=1:length(y_x)
    A{1+i,1}=y_x(i);
    A{1+i,2}=y_y(i);
    A{1+i,3}=y1(i);
    A{1+i,4}=y2(i);
    A{1+i,5}=y3(i);
    A{1+i,6}=y5(i);
    A{1+i,7}=y7(i);
end

xlswrite('GISplotInfo.xls',A)