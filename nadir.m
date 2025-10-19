function [ lo,la,sa ] = nadir(ncfile)
% ncfile = 'SWOT_IPR_2PfP005_400_20231026_224128_20231026_233255.nc' ; % nc file name
% ncinfo(ncfile)
% ncdisp(ncfile)
lat = ncread(ncfile , '/data_01/latitude');
lon= ncread(ncfile,'/data_01/longitude');
ssh=ncread(ncfile,'/data_01/ku/ssha');
[m1,m2]=size(lat);
lo=zeros(m1,1);
la=lo;
sa=lo;
%  && 25 <lat(i,1) && lat(i,1)<38 
for i=1:m1;
if 40 <lon(i,1) && lon(i,1)<67;
lo(i,1)=lon(i,1);
end
end
for i=1:m1;
if 23 <lat(i,1) && lat(i,1)<38;
la(i,1)=lat(i,1);
end
end

for i=1:m1;
if lo(i,1)~=0 && la(i,1)~=0;
sa(i,1)=ssh(i,1);
end
end

la(any(sa == 0,2),:)=[];
lo (any(sa == 0,2),:)=[];
sa(any(sa == 0,2),:)=[];
la(~any(~isnan(sa), 2),:)=[];
lo(~any(~isnan(sa), 2),:)=[];
sa(~any(~isnan(sa), 2),:)=[];
end

