clear
clc
close all

%combine two jj as one
tic
load results1 jj
leo=jj;clear jj
load results2 jj
toc
for i=1:length(leo)
   jj{i,1}=leo{i,1};
   jj{i,2}=leo{i,2};
end
tic
save results3 jj
toc