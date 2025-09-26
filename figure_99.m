clear
clc
close all
% plot figures (I1, I24, I72 VS total typhoon rainfall)
%               RPmax VS total rainfall
%               RPmax VS slope volumn
%               RPmax VS slope frequency
load disasterRP S T
% settings
jj=1;%using 地調所經驗公式推估崩塌體積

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
[num,txt,raw] =xlsread('E:\111年\110IDF小童論文\disaster資料庫(100-107年)');

% [num,txt,raw] =xlsread('D:\麒文小童論文\110IDF小童論文\disaster資料庫(100-107年)');
toc
raw{1,41}='I1';
raw{1,42}='I24';
raw{1,43}='I72';
raw{1,44}='Jul-Otc';
raw{1,45}='May-Otc';
raw{1,46}='Volumn';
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

   %add attributes
   raw{1+i,41}=M(1);
   raw{1+i,42}=M(24);
   raw{1+i,43}=M(72);
   raw{1+i,44}=rain4(y,x);
   raw{1+i,45}=rain6(y,x);
   clear M
   if jj
   if ~isnan(raw{1+i,18}) & ~isnan(raw{1+i,19})
      raw{1+i,46}= raw{1+i,18}*raw{1+i,19};
   elseif ~isnan(raw{1+i,18}) 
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
   else
       raw{1+i,46}=nan;
   end
   end
      yy(n,6)=raw{1+i,46};
   end

end
figure
subplot(3,1,1)
plot(yy(:,4),yy(:,1),'ro')
title('I1 VS July-October')
subplot(3,1,2)
plot(yy(:,4),yy(:,2),'ro')
title('I24 VS July-October')
subplot(3,1,3)
plot(yy(:,4),yy(:,3),'ro')
title('I72 VS July-October')

figure
subplot(3,1,1)
plot(yy(:,5),yy(:,1),'ro')
title('I1 VS May-October')
subplot(3,1,2)
plot(yy(:,5),yy(:,2),'ro')
title('I24 VS May-October')
subplot(3,1,3)
plot(yy(:,5),yy(:,3),'ro')
title('I72 VS May-October')
%% slope volumn
figure


% to be continued

%% slope frequency