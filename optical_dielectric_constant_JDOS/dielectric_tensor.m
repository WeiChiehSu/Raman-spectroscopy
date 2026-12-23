%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% plot dielectric tensor : real part and imaginary part
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clear 
%%%%%%%%%%%%%%INPUT PARAMETER%%%%%%%%%%%%%%%%%%%
name = 'mos2';
nw = 500;
l = 2.0/0.65; % Reduce thinkness the unit cell (2nm) to real thickness (0.65 nm)           %dielectric_min
ymax_dielectric =30;            %dielectric_max
ymax_refractive = 6;
ymax_extinction = 4;
ymax_reflectance = 0.6;
ymax_abosorption = 1.5;
ymax_loss = 1.2;
%%% color %%%
col = [1 0 0;0 1 0;0 0 1;0 1 1;1 0 1;1 1 0;0 0 0];
%%% Set parameter %%
c = 299792458; % velocity of light (m/s)
hbar = 6.582119569e-16; % reduced Planck constant (eV.s)
%%% epsr.dat %%%
%%{
fid = fopen([ 'epsr_' name '.dat' ],'r');

line1=fgetl(fid);
line1=fgetl(fid);

scan_tmp = fscanf(fid,' %f %f %f %f',[4 nw])';

epsr_range = scan_tmp(:,1);
repsx = scan_tmp(:,2);
repsy = scan_tmp(:,3);
repsz = scan_tmp(:,4);

fclose(fid);
%%% epsi.dat %%%
fid = fopen([ 'epsi_' name '.dat' ],'r');

line1=fgetl(fid);
line1=fgetl(fid);

scan_tmp = fscanf(fid,' %f %f %f %f',[4 nw])';

epsi_range = scan_tmp(:,1);
iepsx = scan_tmp(:,2);
iepsy = scan_tmp(:,3);
iepsz = scan_tmp(:,4);

fclose(fid);
%%% Refractive coefficient in x-, y-, z-directions %%%
n_x = sqrt((sqrt((l.*repsx).^2+(l.*iepsx).^2)+l.*repsx)/2);
n_y = sqrt((sqrt((l.*repsy).^2+(l.*iepsy).^2)+l.*repsy)/2);
n_z = sqrt((sqrt((l.*repsz).^2+(l.*iepsz).^2)+l.*repsz)/2);
%%% Extinction coefficient in x-, y-, z-directions %%%
k_x = sqrt((sqrt((l.*repsx).^2+(l.*iepsx).^2)-l.*repsx)/2);
k_y = sqrt((sqrt((l.*repsy).^2+(l.*iepsy).^2)-l.*repsy)/2);
k_z = sqrt((sqrt((l.*repsz).^2+(l.*iepsz).^2)-l.*repsz)/2);
%%% Reflectance coefficient in x-, y-, z-directions %%%
R_x = ((n_x-1).^2+k_x.^2)./((n_x+1).^2+k_x.^2);%逐元素除法 ./
R_y = ((n_y-1).^2+(k_y).^2)./((n_y+1).^2+(k_y).^2);
R_z = ((n_z-1).^2+(k_z).^2)./((n_z+1).^2+(k_z).^2);
%%% Absorption coefficient in x-, y-, z-directions %%%
alphax = 2.*(epsi_range/hbar).*sqrt((sqrt((l.*repsx).^2+(l.*iepsx).^2)-l.*repsx)/2)/c;
alphay = 2.*(epsi_range/hbar).*sqrt((sqrt((l.*repsy).^2+(l.*iepsy).^2)-l.*repsy)/2)/c;
alphaz = 2.*(epsi_range/hbar).*sqrt((sqrt((l.*repsz).^2+(l.*iepsz).^2)-l.*repsz)/2)/c;
%%% Energy Loss Spectrum coefficient in x-, y-, z-directions %%%
L_x = (l.*iepsx)./(sqrt((l.*repsx).^2+(l.*iepsx).^2));
L_y = (l.*iepsy)./(sqrt((l.*repsy).^2+(l.*iepsy).^2));
L_z = (l.*iepsz)./(sqrt((l.*repsz).^2+(l.*iepsz).^2));
%%% Plot the epsilon_x %%%
figure;
hold on
plot(epsr_range,l.*repsx,'.-','Color',col(1,:),'LineWidth',2,'MarkerSize',5);
ylabel('Re(\epsilon_{xx})(x-direction)'); xlabel('Photon energy (eV)');
plot(epsi_range,l.*iepsx,'.-','Color',col(7,:),'LineWidth',2,'MarkerSize',5);
yyaxis right
ylabel('Im(\epsilon_{xx})(x-direction)')
set(gca,'ycolor',[1 0 0]);
title(['dielectric tensor, ' name]);
axis([ 0 epsr_range(end) 0 ymax_dielectric]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['dielectric tensor x axis' '.png']);
%%% Plot the epsilon_y %%%
figure;
hold on
plot(epsr_range,l.*repsy,'.-','Color',col(1,:),'LineWidth',2,'MarkerSize',5);
ylabel('Re(\epsilon_{yy})(y-direction)'); xlabel('Photon energy (eV)');
plot(epsi_range,l.*iepsy,'.-','Color',col(7,:),'LineWidth',2,'MarkerSize',5);
yyaxis right
ylabel('Im(\epsilon_{yy})(y-direction)')
set(gca,'ycolor',[1 0 0]);
title(['dielectric tensor, ' name]);
axis([ 0 epsr_range(end) 0 ymax_dielectric]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['dielectric tensor y axis' '.png']);
%%% Plot the epsilon_z %%%
figure;
hold on
plot(epsr_range,l.*repsz,'.-','Color',col(1,:),'LineWidth',2,'MarkerSize',5);
ylabel('Re(\epsilon_{zz})(z-direction)'); xlabel('Photon energy (eV)');
plot(epsi_range,l.*iepsz,'.-','Color',col(7,:),'LineWidth',2,'MarkerSize',5);
yyaxis right
ylabel('Im(\epsilon_{zz})(z-direction)')
set(gca,'ycolor',[1 0 0]);
title(['dielectric tensor, ' name]);
axis([ 0 epsr_range(end) 0 ymax_dielectric]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['dielectric tensor z axis' '.png']);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Plot x axis Refractive coefficient %%%
figure;
hold on
plot(epsr_range,n_x,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('Refractive(x-direction)'); xlabel('Photon energy (eV)');
title(['Refractive coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_refractive]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['Refractive coefficient x axis' '.png']);
%%% Plot y axis Refractive coefficient %%%
figure;
hold on
plot(epsr_range,n_y,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('Refractive(y-direction)'); xlabel('Photon energy (eV)');
title(['Refractive coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_refractive]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['Refractive coefficient y axis' '.png']);
%%% Plot z axis Refractive coefficient %%%
figure;
hold on
plot(epsr_range,n_z,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('Refractive(z-direction)'); xlabel('Photon energy (eV)');
title(['Refractive coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_refractive]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['Refractive coefficient z axis' '.png']);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Plot x axis Extinction coefficient %%%
figure;
hold on
plot(epsr_range,k_x,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('Extinction(x-direction)'); xlabel('Photon energy (eV)');
title(['Extinction coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_extinction]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['Extinction coefficient x axis' '.png']);
%%% Plot y axis Extinction coefficient %%%
figure;
hold on
plot(epsr_range,k_y,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('Extinction(y-direction)'); xlabel('Photon energy (eV)');
title(['Extinction coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_extinction]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['Extinction coefficient y axis' '.png']);
%%% Plot z axis Extinction coefficient %%%
figure;
hold on
plot(epsr_range,k_z,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('Extinction'); xlabel('Photon energy (eV)');
title(['Extinction coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_extinction]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['Extinction coefficient z axis' '.png']);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Plot x axis Reflectance coefficient %%%
figure;
hold on
plot(epsr_range,R_x,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('Reflectance(x-direction)'); xlabel('Photon energy (eV)');
title(['Reflectance coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_reflectance]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['Reflectance coefficient x axis' '.png']);
%%% Plot y axis Reflectance coefficient %%%
figure;
hold on
plot(epsr_range,R_y,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('Reflectance(y-direction)'); xlabel('Photon energy (eV)');
title(['Reflectance coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_reflectance]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['Reflectance coefficient y axis' '.png']);
%%% Plot z axis Reflectance coefficient %%%
figure;
hold on
plot(epsr_range,R_z,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('Reflectance(z-direction)'); xlabel('Photon energy (eV)');
title(['Reflectance coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_reflectance]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['Reflectance coefficient z axis' '.png']);
%}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Plot x axis abosorption coefficient %%%
figure;
hold on
plot(epsr_range,alphay/10.^8,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('abosorption(10^8/m)(x-direction)'); xlabel('Photon energy (eV)');
title(['absorption coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_abosorption]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['abosorption coefficient x axis' '.png']);
%%% Plot y axis abosorption coefficient %%%
figure;
hold on
plot(epsr_range,alphay/10.^8,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('abosorption(10^8/m)(y-direction)'); xlabel('Photon energy (eV)');
title(['absorption coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_abosorption]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['abosorption coefficient y axis' '.png']);
%%% Plot z axis abosorption coefficient %%%
figure;
hold on
plot(epsr_range,alphaz/10.^8,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('abosorption(10^8/m)(z-direction)'); xlabel('Photon energy (eV)');
title(['absorption coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_abosorption]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['abosorption coefficient z axis' '.png']);
%}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Plot x axis Energy Loss Spectrum coefficient %%%
figure;
hold on
plot(epsr_range,L_x,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('Energy Loss Spectrum(x-direction)'); xlabel('Photon energy (eV)');
title(['Energy Loss Spectrum coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_loss]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['Energy Loss Spectrum coefficient x axis' '.png']);
%%% Plot y axis Energy Loss Spectrum coefficient %%%
figure;
hold on
plot(epsr_range,L_y,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('Energy Loss Spectrum(y-direction)'); xlabel('Photon energy (eV)');
title(['Energy Loss Spectrum coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_loss]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['Energy Loss Spectrum coefficient y axis' '.png']);
%%% Plot z axis Energy Loss Spectrum coefficient %%%
figure;
hold on
plot(epsr_range,L_z,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('Energy Loss Spectrum(z-direction)'); xlabel('Photon energy (eV)');
title(['Energy Loss Spectrum coefficient, ' name]);
axis([ 0 epsr_range(end) 0 ymax_loss]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['Energy Loss Spectrum coefficient z axis' '.png']);
%}