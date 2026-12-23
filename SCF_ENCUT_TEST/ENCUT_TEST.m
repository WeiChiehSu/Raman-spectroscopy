%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% plot encut test : encut vs total energy
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear 

%%%%%%%%%%%%%%INPUT PARAMETER%%%%%%%%%%%%%%%%%%%
material_name = 'garohene cut-off-energy vs. total energy';
encut_numbers = 15;
xmin = 18;            %encut_min
xmax = 85;            %encut_max
ymin = -23.95;        %total energy_min
ymax = -23.55;        %total energy_max
%%% color %%%
col = [1 0 0;0 1 0;0 0 1;0 1 1;1 0 1;1 1 0;0 0 0];
%%% calc-ecut.dat %%%
%%{
fid = fopen('calc-ecut.dat','r');

scan_tmp = fscanf(fid,' %f %f ',[2 encut_numbers])';

encut = scan_tmp(:,1);
totalenergy = scan_tmp(:,2);
energy_diff = diff(totalenergy);

fclose(fid);
%%% plot %%%
figure;
hold on
plot(encut,totalenergy,'.-','Color',col(1,:),'LineWidth',1.50,'MarkerSize',20); 
ylabel('total energy(Ry)'); xlabel('cut-off-energy(Ry)');
title(material_name);
axis([ xmin xmax ymin ymax]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
box on
saveas(gcf,['encut-test' '.png']);
%}