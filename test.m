clear
clc
close all
C = load('coastlines');
na = 'SWOT_IPR_2PfP005_400_20231026_224128_20231026_233255.nc' ; % nc file name
[ lo1,la1,sa1 ] = nadir(na);
sw = 'SWOT_L3_LR_SSH_Basic_005_400_20231026T224128_20231026T233255_v0.3.nc' ; % nc file name
[ lo2,la2,sa2 ] = pix( sw );
figure;
scatter(lo1, la1, 5, sa1,'r')
hold on
hSurf = surf(lo2,la2,sa2,'EdgeColor','none','LineStyle','none','FaceLighting','phong');
view(2)
grid on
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