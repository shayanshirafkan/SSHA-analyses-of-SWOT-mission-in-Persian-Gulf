function [ lon,lat,ssh ] = swotp( sw,v )
% sw= y2.name ;
ncinfo(sw);
ncdisp(sw);
lon= ncread(sw,'longitude');
lat=ncread(sw,'latitude');
ssh=ncread(sw,v);
end

