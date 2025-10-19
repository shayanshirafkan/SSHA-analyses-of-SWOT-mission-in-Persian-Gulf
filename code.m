clear
clc
close all
C = load('coastlines');
ncfile = 'SWOT_L3_LR_SSH_Basic_005_081_20231015T130951_20231015T140118_v0.3.nc' ; % nc file name
ncinfo(ncfile)
ncdisp(ncfile)
lon= ncread(ncfile,'longitude');
lat=ncread(ncfile,'latitude');
ssh=ncread(ncfile,'ssha');

% figure;
% s=5*ones(length(lon(:)),1);
% scatter(lon(:),lat(:),s,ssh(:),'filled')





lo=zeros(69,9860);
la=lo;
sa=lo;
for i=1:69;
for j=1:9860;
if 48 <lon(i,j) &&  lon(i,j)<67  && 25 <lat(i,j) && lat(i,j)<31 ;
lo(i,j)=lon(i,j);
la(i,j)=lat(i,j);
sa(i,j)=ssh(i,j);
end
end
end

sa(:,any(sa == 0))=[];
la(:,any(la == 0))=[];
lo (:,any(lo == 0))=[];

la(:,~any(~isnan(sa)))=[];
lo(:,~any(~isnan(sa)))=[];
sa(:,~any(~isnan(sa)))=[];

la(~any(~isnan(sa), 2),:)=[];
lo(~any(~isnan(sa), 2),:)=[];
sa(~any(~isnan(sa), 2),:)=[];

s=5*ones(length(lo(:)),1);
scatter(lo(:),la(:),s,sa(:),'filled')


% hSurf = surf(lo,la,sa,'EdgeColor','none','LineStyle','none','FaceLighting','phong');
% view(2)
colorbar
%% The Persian Gulf
lat = 23:31;
lon = 47:66;
temp_lon=find(C.coastlon>=47 & C.coastlon<=66);
lon_temp=C.coastlon(temp_lon);
lat_temp=C.coastlat(temp_lon);

temp_lat=find(lat_temp>=23 & lat_temp<=31);
lon_PG=lon_temp(temp_lat);
lat_PG=lat_temp(temp_lat);

hold on 
%plot(C.coastlon,C.coastlat,'k')
plot(lon_PG,lat_PG,'k')
xlim([47 66])
ylim([23 31])
xlabel('$\varphi^{\circ}$','interpreter','latex','Fontsize',12)
ylabel('$\lambda^{\circ}$','interpreter','latex','Fontsize',12)

set(gcf,'color','w')
set(gca,'Fontsize',9)
box on
grid on
pbaspect([2 1 1])

