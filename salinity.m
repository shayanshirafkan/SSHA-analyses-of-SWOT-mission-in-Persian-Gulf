clear
clc
close all
%%
ncfile = 'vosaline_control_monthly_highres_3D_202312_OPER_v0.1.nc' ;
ncinfo(ncfile)
ncdisp(ncfile)
lat = 23:31;
lon = 47:66;
[ lon_PG,lat_PG ] = prgf( lat,lon,0 );
%% loop

for k=1:4;
time1 = ncread(ncfile , 'time_counter');
lat1 = ncread(ncfile , 'nav_lat');
lon1 = ncread(ncfile , 'nav_lon');
sal1 = ncread(ncfile , 'deptht');








q='sst';
dirlist1 = dir('F:\PhD thesis\SWOT\vis SWOT -article main\file\3');
dirlist2 = dir('F:\PhD thesis\SWOT\vis SWOT -article main\file\4');
dirlist3 = dir('F:\PhD thesis\SWOT\vis SWOT -article main\file\5');
dirlist4 = dir('F:\PhD thesis\SWOT\vis SWOT -article main\file\6');
op{1,1}=dirlist1;
op{2,1}=dirlist2;
op{3,1}=dirlist3;
op{4,1}=dirlist4;

for k=1:4;   
yd=op{k,1};
subplot(4,1,k);
plot(lon_PG,lat_PG,'k')
xlim([47 66])
ylim([23 31])
xlabel('$\lambda^{\circ}$','interpreter','latex','Fontsize',12)
ylabel('$\varphi^{\circ}$','interpreter','latex','Fontsize',12)
set(gcf,'color','w')
set(gca,'Fontsize',9)
box on
grid on
hold on
pbaspect([2 1 1])
ax = gca; 
for i=3:length(yd);
y1=yd(i,1);
[x,ui] = swotpara( ncfile,y1,q );
x(:,1)=x(:,1)-mean(x(:,1));
% x(:,1)=x(:,1);

lo2=x(:,2);
la2=x(:,3);
sst=x(:,1);
s2=5*ones(length(lo2(:)),1);
hold on
scatter(lo2,la2,s2,sst,'filled')
view(2)
grid on
colorbar
A{i-2,1}=x;
end
end


