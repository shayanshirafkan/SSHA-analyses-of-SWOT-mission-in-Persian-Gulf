clear
clc
close all
%% The Persian Gulf
lat = 23:31;
lon = 47:66;
[ lon_PG,lat_PG ] = prgf( lat,lon );
hold on
%% loop
dirlist2 = dir('F:\PhD thesis\SWOT\„ ·»\vis SWOT\file\pix');
length(dirlist2);

v='ssha';

for i = 3:3;
hold on
y2=dirlist2(i);
sw= y2.name ;
[ lon,lat,ssh ] = swotp( sw,v );
[ lo,la,sa ] = showswot(lon,lat,ssh,lon_PG,lat_PG,0 );
s=5*ones(length(lo(:)),1);
scatter(lo,la,s,sa,'filled')
hold on
view(2)
grid on
colorbar
end