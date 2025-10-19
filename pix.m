function [ lo,la,sa ] = pix( ncfile )
% ncfile = 'SWOT_L3_LR_SSH_Basic_005_400_20231026T224128_20231026T233255_v0.3.nc' ; % nc file name
% ncinfo(ncfile)
% ncdisp(ncfile)
% ncfile=sw
lon= ncread(ncfile,'longitude');
lat=ncread(ncfile,'latitude');
ssh=ncread(ncfile,'ssha');
lo=zeros(69,9860);
la=lo;
sa=lo;
for i=1:69;
for j=1:9860;
if 47 <lon(i,j) &&  lon(i,j)<66  && 23 <lat(i,j) && lat(i,j)<31 ;
lo(i,j)=lon(i,j);
la(i,j)=lat(i,j);
sa(i,j)=ssh(i,j);
end
end
end
la(:,any(sa == 0))=[];
lo (:,any(sa == 0))=[];
sa(:,any(sa == 0))=[];
la(:,~any(~isnan(sa)))=[];
lo(:,~any(~isnan(sa)))=[];
sa(:,~any(~isnan(sa)))=[];
la(~any(~isnan(sa), 2),:)=[];
lo(~any(~isnan(sa), 2),:)=[];
sa(~any(~isnan(sa), 2),:)=[];
end

