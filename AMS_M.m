function ams=AMS_M(r,du)
%r= lon, lat, rain
ss=size(r);
for i=1:length(du)
%calculate total rainfall series of specific duration    
ar=movsum(r,du(i),3);
%      for L=1:du(i)
%          if L==1
%              ar=r;
%          else
%              ar1=cat(3,r,zeros(ss(1),ss(2),L-1));
%              ar1(:,:,1:L-1)=[];
%          ar=ar+ar1;
%          clear ar1
%          end
%      end
    if i==1 
    ams=max(ar,[],3);
    else
    ams=cat(3,ams,max(ar,[],3)); 
    end
    clear ar
end


