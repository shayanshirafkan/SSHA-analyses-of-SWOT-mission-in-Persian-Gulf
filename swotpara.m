function [x,ui] = swotpara( ncfile,y1,q )
lat = 23:31;
lon = 47:66;
[ lon_PG,lat_PG ] = prgf( lat,lon,0 );
time1 = ncread(ncfile , 'time');
lat1 = ncread(ncfile , 'latitude');
lon1 = ncread(ncfile , 'longitude');
sst=ncread(ncfile , q);
h = datetime(1900,1,1) + hours(time1);
time1= datenum(h);
st= y1.name ;    
time = ncread(st , 'time');
p=datetime(2000,1,1) + seconds(time);
time = datenum(p);
% sw= y2.name ;
% v='ssha';
% [ lon,lat,ssh ] = swotp( sw,v );
% time = ncread(ncfile , 'time');
lat = ncread(st , 'latitude');
lon = ncread(st , 'longitude');
ssh = ncread(st , 'ssha_karin');
[ lo,la,sa ] = showswot(lon,lat,ssh,lon_PG,lat_PG,0 );
ui=[ lo,la,sa ];
time2=time;
time3=time1;
time2(~any(~isnan(time2), 2),:)=[];
time3(~any(~isnan(time3), 2),:)=[];
th=time2(1);
po=[];
tl=abs(th-time3);
for k=1:length(time1);
if abs(th-time3(k))<=0.03;
    po=[po;k];
end
end
s1=min(min(lo));
s2=max(max(lo));
s3=min(min(la));
s4=max(max(la));
b=[];
for i=1:length(lon1);
if s1 <lon1(i,1) && lon1(i,1)<s2;
b=[b;i];
end
end
f=[];
for i=1:length(lat1);
if s3 <lat1(i,1) && lat1(i,1)<s4;
f=[f;i];
end
end
sst1=[];
lon11=[];
lat11=[];

for i=1:length(b);
for j=1:length(f);
    sst1=[sst1;sst(b(i,1),f(j,1),po(1))];
    lon11=[lon11;lon1(b(i,1))];
    lat11=[lat11;lat1(f(j,1))];
end
end

% x=[sst1,lon11,lat11];
[ lon11,lat11,sst1] = showswot(lon11,lat11,sst1,lon_PG,lat_PG,0 );
x=[sst1,lon11,lat11];
end

