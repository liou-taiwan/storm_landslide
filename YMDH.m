function [ymdh]=YMDH(J)
% J=raw{n,6};
id =strfind(J,'/');
id1=strfind(J,':');
id2=strfind(J,'¤U¤È');
y=str2num(J(1:id(1)-1));
m=str2num(J(id(1)+1:id(2)-1));
if length(J)>=id(2)+2
d=str2num(J(id(2)+1:id(2)+2));
else
d=str2num(J(id(2)+1:id(2)+1));    
end
if isempty(id1)
    h=0;
elseif isempty(id2)
    h=str2num(J(id1(1)-2:id1(1)-1));
else
    h=str2num(J(id1(1)-2:id1(1)-1))+12;
end
ymdh=[y m d h];