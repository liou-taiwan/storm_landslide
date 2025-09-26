function ams=AMS_r(r,du)
%r= lon, lat, rain
ss=size(r);
%pre-allocate ams
ams=zeros(ss(1),ss(2),length(du));
for j=1:ss(1)
for k=1:ss(2)
    rr=reshape(r(j,k,:),ss(3),1);
for i=1:length(du)
     for L=1:ss(3)-du(i)+1
         ar(L,1)=sum(L:L+du(i)-1);
     end
    ams(j,k,i)=max(ar);
    clear ar
end
clear rr
end
end
