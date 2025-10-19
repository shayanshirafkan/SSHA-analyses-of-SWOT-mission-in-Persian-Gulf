function [ output_args ] = bounswot( sw,ncfile2);
lat = 23:31;
lon = 47:66;
[ lon_PG,lat_PG ] = prgf( lat,lon );
time1 = ncread(ncfile2 , 'time');
lat1 = ncread(ncfile2 , 'latitude');
lon1 = ncread(ncfile2 , 'longitude');
sst=ncread(ncfile2 , 'sst');
h = datetime(1900,1,1) + hours(time1)
time1= datenum(h);
[ lon,lat,ssh ] = swotp( sw,'ssha');
[ lo,la,sa ] = showswot(lon,lat,ssh,lon_PG,lat_PG,0 );
[m1,m2]=siez(lon1);
[m3,m4]=size(lat1);
s1=min(min(lo));
s2=max(max(lo));
s3=min(min(la));
s4=max(max(la));
b=[];
for i=1:m1;
if s1 <lon1(i,1) && lon1(i,1)<s2;
b=[b;i];
end
end

f=[];
for i=1:m3;
if s3 <lat1(i,1) && lat1(i,1)<s4;
f=[f;i];
end
end
sst1=[];
lon11=[];
lat11=[];
for i=1:length(b);
for j=1:length(f);
    sst1=[sst1;sst(b(i,1),f(j,1))];
    lon11=[lon11;lon1(b(i,1))];
    lat11=[lat11;lat1(f(i,1))];
end
end
x=[sst1,lon11,lat11];
end

