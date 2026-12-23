%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% plot kpoints test : kpoints vs total energy
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear 

%%%%%%%%%%%%%%INPUT PARAMETER%%%%%%%%%%%%%%%%%%%
material_name = 'garphene number of kpoints vs. total energy';
kpoints_numbers = 11;
xmin = 15;          %kpoints_min
xmax = 200;         %kpoints_max
ymin = -23.913;      %total energy_min
ymax = -23.905;      %total energy_max
%%% color %%%
col = [1 0 0;0 1 0;0 0 1;0 1 1;1 0 1;1 1 0;0 0 0];
%%% calc-ecut.dat %%%
%%{
fid = fopen('calc-kpoint.dat','r');

scan_tmp = fscanf(fid,' %f %f ',[2 kpoints_numbers])';

kpoints = scan_tmp(:,1);
totalenergy = scan_tmp(:,2);
energy_diff = diff(totalenergy);

fclose(fid);
%%% plot %%%
figure;
hold on
plot(kpoints,totalenergy,'.-','Color',col(1,:),'LineWidth',1.50,'MarkerSize',20); 
ylabel('total energy(Ry)'); xlabel('number of kpoints');
title(material_name);
axis([ xmin xmax ymin ymax]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['kpoints-test' '.png']);
%}