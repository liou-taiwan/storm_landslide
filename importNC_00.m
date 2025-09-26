clear
clc
close all

%for AMS of TReAD hourly data 

%settings
du=[1:72];
dir1='hr_pr';
cd('hr_pr')
%import  nc
k=dir;
cd ..
for i=327:length(k)
   filename2=k(i).name
   if mod(i-2,12)==1
% finfo2 = ncinfo(filename2);% finfo2.Variables.Name
% ncdisp(filename2)
r=ncread(cat(2,dir1,'/',filename2),'RAINNC');
   else
r=cat(3,r,ncread(cat(2,dir1,'/',filename2),'RAINNC') ) ;      
   end
%    AMS
   if mod(i-2,12)==0
       disp('calculating AMS for')
       filename2
   j=(i-2)/12;
   jj{j,1}=filename2(1:4);
   tic
   ams=AMS_M(r,du);
   rr{j,1}=r;
   toc
   jj{j,2}=ams;
       clear r ams
       disp('finishing AMS calculation for')
       filename2
   end
   clear filename2
end
% cd ..
save results2 jj