clear
clc
close all
%%
ncfile = 'data_stream-oper_stepType-instant.nc' ;
ncinfo(ncfile)
ncdisp(ncfile)
lat = 23:31;
lon = 47:66;
[ lon_PG,lat_PG ] = prgf( lat,lon,1 );
hold on

%%

ncfile = 'SWOT_L2_LR_SSH_Basic_006_538_20231121T174614_20231121T183207_PIB0_01 (1).nc' ; % nc file name
ncinfo(ncfile)
ncdisp(ncfile)
sw=ncfile;
time = ncread(ncfile , 'time');
lat = ncread(ncfile , 'latitude');
lon = ncread(ncfile , 'longitude');
p=datetime(2000,1,1) + seconds(time(1))
time = datenum(p);