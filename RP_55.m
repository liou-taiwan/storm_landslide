clear
clc
close all
%spatial: finding nearest TReAD grid
%time:    finding rainfall time series during typhoon events (not by disaster triggered time +-72hrs)
%determine return period by specific duration(1-48hr)
load results6 S jj


disp('loading LM-PT3 of TReAD grids ...')
tic
% load results5 LAT LON LM leo    for AMS 21years  1980~2000
load results4 LAT LON LM leo%for AMS 42years 1980~2021
toc
id11=find(~LM);

%extract rainfall time series of specific slope disaster for maximum rainfall-Intensity
ss=size(LON);
for i=1:length(S)
    i
if S(i).typhoon
X=S(i).X;
Y=S(i).Y;
%finding nearest TReAD grid
d=((LON-X).^2+(LAT-Y).^2).^.5;
% set ~LM=10
d(id11)=10;
%
[M,I] = min(d(:));
y=mod(I,ss(1));if y==0 y=ss(1); end
x=floor(I/ss(1));

T{i,1}=x;
T{i,2}=y;
Tstart=S(i).Tstart;
y1=Tstart(1);m1=Tstart(2);
Tend=S(i).Tend;
m2=Tend(2);
T{i,3}=cat(1,Tstart,Tend);
% extract rainfall time series
if m1>=10
filename2=cat(2,num2str(y1),'-',num2str(m1),'.nc');
else
filename2=cat(2,num2str(y1),'-0',num2str(m1),'.nc');    
end
r=ncread(cat(2,'./hr_pr/',filename2),'RAINNC');
if m1~=m2
    clear filename2
    LL=size(r);
if m2>=10
filename2=cat(2,num2str(y1),'-',num2str(m2),'.nc');
else
filename2=cat(2,num2str(y1),'-0',num2str(m2),'.nc');    
end
r=cat(3,r,ncread(cat(2,'./hr_pr/',filename2),'RAINNC'));
end
%determine Return Period by LM PT3 method  :   to be continued
parm=leo{y,x};
ss2=size(r);
r0=reshape(r(y,x,:),ss2(3),1);
T{i,4}=r0;
if m1==m2
T{i,5}=r0((Tstart(3)-1)*24+Tstart(4):(Tend(3)-1)*24+Tend(4));
else
T{i,5}=r0((Tstart(3)-1)*24+Tstart(4):LL(3)+(Tend(3)-1)*24+Tend(4));    
end
T{i,6}=parm;
T{i,7}=M;
clear d x y M I r filename2 y1 m1 m2 r ss2 parm



%% demo
% plot(X,Y,'dr')
% hold on
% id11=find(LM);
% plot(LON(id11),LAT(id11),'+')
% axis equal
end



end

save results7 S T