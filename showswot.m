function [ lo,la,sa ] = showswot(lon,lat,ssh,lon_PG,lat_PG,th )
if th==0
isin = inpolygon(lon,lat,lon_PG,lat_PG);
ssh(~isin) = NaN;
sa=ssh(:);
lo=lon(:);
la=lat(:);
la(~any(~isnan(sa), 2),:)=[];
lo(~any(~isnan(sa), 2),:)=[];
sa(~any(~isnan(sa), 2),:)=[];
else
isin = inpolygon(lon,lat,lon_PG,lat_PG);
ssh(~isin) = 0;
sa=ssh(:);
lo=lon(:);
la=lat(:);
la(any(sa == 0,2),:)=[];
lo (any(sa == 0,2),:)=[];
sa(any(sa == 0,2),:)=[];
end
end

