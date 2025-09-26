clear
clc
close all

%calculate parm of LM PT3
tic
load results3 jj
toc
% source='E:\111年\110IDF小童論文\TReAD全台_秉毅提供0917\geo_em.d02.2015.nc';
source='D:\麒文小童論文\110IDF小童論文\TReAD全台_秉毅提供0917\geo_em.d02.2015.nc';
% source='tread_LANDMASK.nc'
finfo = ncinfo(source)
LM=ncread(source,'LANDMASK');
LON=ncread(source,'XLONG_M');
LAT=ncread(source,'XLAT_M');

%demo lon lat
disp('demo TReAD grids ...')
tic
figure
plot(LON(:),LAT(:),'d')
axis equal
hold on
filename='D:\TaiwanAR6頻率分析_俊寓版LMoment\COUNTY_MOI_1090820.shp';
S = shaperead(filename);
mapshow(S,'Facecolor','none')
axis([118 124 20.5 26.5])
legend('TReAD grids')%,'Counties')
toc

%% main

%collecting AMS of 42 years
ss=size(LON);ss3=21;%ss3=length(jj);
for i=1:72%duration
   r=zeros(ss(1),ss(2),ss3); 
   for j=1:ss3
   r(:,:,j)=jj{j,2}(:,:,i);    
   end
   ams{i,1}=r;
   clear r   
end

%calculate parameters of PT3 by Lmoment method for Land
disp('calculating parameters of PT3 by Lmoment method for Land and no zero rainfall series')
tic
%check y1=0
ZLM=zeros(ss(1),ss(2));

   for i=1:ss(1) 
    for j=1:ss(2)
        if LM(i,j)
            PP=zeros(72,6);%duration  X   6parms
        for k=1:72%duration
            y1=reshape(ams{k,1}(i,j,:),ss3,1);%to be continued    y1= 00  0 0 0  0 0 0 0 0 0 0
            if sum(y1)==0
                ZLM(i,j)=1;
                break
            else
            parm=parm_LM_PT3(y1);
          PP(k,:)=parm;
          clear parm
            end
          clear y1
        end
        leo{i,j}=PP;
        clear PP
        end
    end
   end
toc
clear jj
disp('saving results ...')
tic
save results5
toc