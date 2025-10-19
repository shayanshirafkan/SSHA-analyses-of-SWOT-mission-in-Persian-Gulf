function [ lon_PG,lat_PG ] = prgf( lat,lon,th )

C = load('coastlines');
temp_lon=find(C.coastlon>=47 & C.coastlon<=66);
lon_temp=C.coastlon(temp_lon);
lat_temp=C.coastlat(temp_lon);

temp_lat=find(lat_temp>=23 & lat_temp<=31);
lon_PG=lon_temp(temp_lat);
lat_PG=lat_temp(temp_lat);
x1=65.58;
x2=x1;
y1=23.08;
y2=25.33;
lon_PG=[lon_PG;x1;x2];
lat_PG=[lat_PG;y1;y2];
if th==1;
figure;
%plot(C.coastlon,C.coastlat,'k')
plot(lon_PG,lat_PG,'k')
xlim([47 66])
ylim([23 31])
xlabel('$\lambda^{\circ}$','interpreter','latex','Fontsize',12)
ylabel('$\varphi^{\circ}$','interpreter','latex','Fontsize',12)
set(gcf,'color','w')
set(gca,'Fontsize',9)
box on
grid on
pbaspect([2 1 1])
ax = gca; 
end
end

