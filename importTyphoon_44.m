clear
clc
close all

%import typhoon data
filename='颱風期間';
[num,txt,raw] = xlsread(filename);

for i=1:(length(raw)-1)/2%no of typhoon
   n=2+(i-1)*2;
   jj{i,1}=raw{n,3};
   jj{i,2}=raw{n,4};
   jj{i,3}=raw{n+1,4};
   jj{i,4}=raw{n,6};
   jj{i,5}=YMDH(raw{n,6});%YMDH
   jj{i,6}=raw{n+1,6};
   jj{i,7}=YMDH(raw{n+1,6});%YMDH
end

%from 坡災 to check typhoon events
filename1='E:\111年\110IDF小童論文\disaster資料庫(100-107年)';
[num1,txt1,raw1] = xlsread(filename1,'A2:AN1027');
filename2='E:\111年\110IDF小童論文\座標轉換\disasterEN';
S = shaperead(filename2);

n=0;
for i=1:length(S)
   y=S(i).YY;
   m=S(i).M;
   d=S(i).D;
   S(i).typhoon=0;
   S(i).Tstart=0;
   S(i).Tend=0;
   S(i).TYname=' ';
   %check if typhoon event
   id=find(floor(cell2mat(jj(:,1))/100)==y);
   if ~isempty(id)
       for j=1:length(id)
           Y1=jj{id(j),5}(1);
           M1=jj{id(j),5}(2);
           D1=jj{id(j),5}(3);
           Y2=jj{id(j),7}(1);
           M2=jj{id(j),7}(2);
           D2=jj{id(j),7}(3);
           DN1 = datenum(Y1,M1,D1);
           DN2 = datenum(Y2,M2,D2);
           if datenum(y,m,d)>=DN1 & datenum(y,m,d)<=DN2
   S(i).typhoon=1;
   S(i).Tstart=jj{id(j),5};
   S(i).Tend=jj{id(j),7};       
   S(i).TYname=jj{id(j),2};
           end
       end
   end
       clear id
end
save results6 S jj