clear
clc
close all
%%
ncfile = 'adaptor.mars.internal-1712047107.7788782-11947-13-c5e26c01-71da-4bf9-be58-d4f8064b23e8.nc' ;
ncinfo(ncfile)
ncdisp(ncfile)
lat = 23:31;
lon = 47:66;
[ lon_PG,lat_PG ] = prgf( lat,lon,0 );
%% loop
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
A={};
B=A;
yd=op{k,1};
for i=3:length(yd);
y1=yd(i,1);
% y2=dirlist2(i);
[x,ui] = swotpara( ncfile,y1,q );
lo=ui(:,1);
la=ui(:,2);
sa=ui(:,3);
[mt,mt2]=size(sa);

ta=[];
for j=1:mt;
po=mean(abs(sa));
if abs(sa(j,1))>5*po;
    ta=[ta;j];
end
end
lo(ta,:)=[];
la(ta,:)=[];
sa(ta,:)=[];
s1=5*ones(length(lo(:)),1);
hold on
scatter(lo,la,s1,sa,'filled')
hold on
view(2)
grid on
colorbar
B{i-2,1}=ui;
end
end

