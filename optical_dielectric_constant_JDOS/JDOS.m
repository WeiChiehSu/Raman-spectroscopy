%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% plot JDOS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clear 
%%%%%%%%%%%%%%INPUT PARAMETER%%%%%%%%%%%%%%%%%%%
name = 'mos2';
JDOS_name = 'mos2 JDOS';
nw = 500;
xmin = 1.3;
xmax = 2.42;  
ymin_JDOS = 0;
ymax_JDOS = 0.0007;
%%% color %%%
col = [1 0 0;0 1 0;0 0 1;0 1 1;1 0 1;1 1 0;0 0 0];
%%% jdos.dat %%%
%%{
fid = fopen([ 'jdos_' name '.dat' ],'r');

line1=fgetl(fid);
line1=fgetl(fid);

scan_tmp = fscanf(fid,' %f %f',[2 nw])';

energy_range = scan_tmp(:,1);
j_dos = scan_tmp(:,2);

fclose(fid);
%%% Plot JDOS %%%
figure;
hold on
plot(energy_range,j_dos,'.-','Color',col(3,:),'LineWidth',2,'MarkerSize',5);
ylabel('JDOS (states/ev/unit-cell)'); xlabel('energy (eV)');
title(JDOS_name);
axis([ xmin xmax ymin_JDOS ymax_JDOS]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['JDOS' '.png']);
%}