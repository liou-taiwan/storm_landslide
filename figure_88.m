clear
clc
close all
% plot figures (I1, I24, I72 VS total typhoon rainfall)
%               RPmax VS total rainfall
%               RPmax VS slope volumn
%               RPmax VS slope frequency
load disasterRP S T
% S as slope disasters
% T as rainfall characteristics
   %save AMS and parm
%    T{i,10}=LL;
%    M=T{i,8};%max rain intensity of typhoon event
%    T{i,11}=parm;
%    T{i,12}=RP;

%% calculate average of May-October, July-October, typhoon rainfall
m1=5;
m2=10;
y1=1980;
y2=2021;
for j=y1:y2
    j
for i=m1:m2
%     i
% extract rainfall time series
if i>=10
filename2=cat(2,num2str(j),'-',num2str(i),'.nc');
else
filename2=cat(2,num2str(j),'-0',num2str(i),'.nc');    
end
if i==m1
r=ncread(cat(2,'./hr_pr/',filename2),'RAINNC');
else
r=cat(3,r,ncread(cat(2,'./hr_pr/',filename2),'RAINNC'));    
end
filename2
clear filename2
end
rain6(:,:,j-y1+1)=sum(r,3);
clear r
end
m1=7;
m2=10;
y1=1980;
y2=2021;
for j=y1:y2
    j
for i=m1:m2
%     i
% extract rainfall time series
if i>=10
filename2=cat(2,num2str(j),'-',num2str(i),'.nc');
else
filename2=cat(2,num2str(j),'-0',num2str(i),'.nc');    
end
if i==m1
r=ncread(cat(2,'./hr_pr/',filename2),'RAINNC');
else
r=cat(3,r,ncread(cat(2,'./hr_pr/',filename2),'RAINNC'));    
end
clear filename2
end
rain4(:,:,j-y1+1)=sum(r,3);
clear r
end
save results8 rain4 rain6
%% to be continued : plot GIS map of warm season rain and I1hr, with spatial resolution=.25 by typhoon-event based (goto figure_1111.m)