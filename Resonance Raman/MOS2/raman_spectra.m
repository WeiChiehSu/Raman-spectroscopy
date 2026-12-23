%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Raman spectra: default unit [1/cm]
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 

clear 

%%%%%%%%%%%%%%%%%%%%%%%%
material_name = 'MoS2 Laser energy = 2.78 eV';
nrs = 400;
rs_start = 370.0;    % Raman shift range [1/cm]
rs_end = 450.0;   
ymin = 0;    % Raman intensity range 
ymax = 61;
ymin1 = 0;    % all Raman intensity range 
ymax1 = 61;
%%%%%%%%%%%NO_CHANGE%%%%%%%%%
natom = 9;
natom1 = 8;
col = [1 0 0;0 1 0;0 0 1;0 1 1;1 0 1;1 1 0;0 0 0];
if (1 + natom) > 7
   col_tmp = zeros(1+natom,3);
   col_tmp(1:7,:) = col(:,:);
   for i = 8:(1+natom)
       col_tmp(i,:) = rand(1,3);
   end
   col = col_tmp;
end
%%%%%%%%%%%%%%%%%%%%%%%%%%

fid=fopen(['raman_spectra4.dat'],'r');

fgetl(fid);
fgetl(fid);
fgetl(fid);
spectra = fscanf(fid,repmat('%f ',1,1+9),[1+9 nrs])'; fgetl(fid);
fclose(fid);
%%% plot %%%
mkdir raman_spectra_2.78
cd raman_spectra_2.78
%%% all %%%
figure;
hold on
legend_name = cell(1+natom1,1);
for i_natom = 1:(1+natom1)
    tmp = plot(spectra(:,1),spectra(:,1+i_natom)/1e+06','-','Color',col(i_natom,:),'LineWidth',1.75); 
end
legend('XX','YY','ZZ','\sigma{+}\sigma{+}','\sigma{-}\sigma{-}','XY','YX','\sigma{+}\sigma{-}','\sigma{-}\sigma{+}','Location','northeast','NumColumns',2);
ylabel('Raman intensity (arb. units)'); xlabel('Raman shift (cm^{-1})');
axis([rs_start rs_end ymin ymax]);
title([ material_name ]);
set(gca,'linewidth',2);
% set(gca,'Ticklength',[0.02 0.035]);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
x = plot([rs_start rs_end],[ymax ymax],'k','linewidth',2);
set(get(get(x,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
y = plot([rs_end rs_end],[ymin ymax],'k','linewidth',2);
set(get(get(y,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
saveas(gcf,['raman_spectra_all' '.png']);
%%% Raman spectra XX %%%
    figure;
    hold on
    plot(spectra(:,1),spectra(:,2)/1e+06','-','Color',col(1,:),'LineWidth',1.75); 
    legend('XX','Location','northeast','NumColumns',2);
    ylabel('Raman intensity (arb. units)'); xlabel('Raman shift (cm^{-1})');
    axis([rs_start rs_end ymin1 ymax1]);
    title([ material_name ' , XX']);
    set(gca,'linewidth',2);
    set(gca,'FontSize',15)
    set(gca,'XMinorTick','on')
    x = plot([rs_start rs_end],[ymax1 ymax1],'k','linewidth',2);
    set(get(get(x,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    y = plot([rs_end rs_end],[ymin1 ymax1],'k','linewidth',2);
    set(get(get(y,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    saveas(gcf,['raman_spectra_XX'  '.png']);
%%% Raman spectra YY %%%
    figure;
    hold on
    plot(spectra(:,1),spectra(:,3)/1e+06','-','Color',col(2,:),'LineWidth',1.75); 
    legend('YY','Location','northeast','NumColumns',2);
    ylabel('Raman intensity (arb. units)'); xlabel('Raman shift (cm^{-1})');
    axis([rs_start rs_end ymin1 ymax1]);
    title([ material_name ' , YY']);
    set(gca,'linewidth',2);
    set(gca,'FontSize',15)
    set(gca,'XMinorTick','on')
    x = plot([rs_start rs_end],[ymax1 ymax1],'k','linewidth',2);
    set(get(get(x,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    y = plot([rs_end rs_end],[ymin1 ymax1],'k','linewidth',2);
    set(get(get(y,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    saveas(gcf,['raman_spectra_YY'  '.png']);
%%% Raman spectra ZZ %%%
    figure;
    hold on
    plot(spectra(:,1),spectra(:,4)/1e+06','-','Color',col(3,:),'LineWidth',1.75); 
    legend('ZZ','Location','northeast','NumColumns',2);
    ylabel('Raman intensity (arb. units)'); xlabel('Raman shift (cm^{-1})');
    axis([rs_start rs_end ymin1 ymax1]);
    title([ material_name ' , ZZ']);
    set(gca,'linewidth',2);
    set(gca,'FontSize',15)
    set(gca,'XMinorTick','on')
    x = plot([rs_start rs_end],[ymax1 ymax1],'k','linewidth',2);
    set(get(get(x,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    y = plot([rs_end rs_end],[ymin1 ymax1],'k','linewidth',2);
    set(get(get(y,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    saveas(gcf,['raman_spectra_ZZ'  '.png']);
 %%% Raman spectra \sigma{+}\sigma{+} %%%
    figure;
    hold on
    plot(spectra(:,1),spectra(:,5)/1e+06','-','Color',col(5,:),'LineWidth',1.75); 
    legend('\sigma{+}\sigma{+}','Location','northeast','NumColumns',2);
    ylabel('Raman intensity (arb. units)'); xlabel('Raman shift (cm^{-1})');
    axis([rs_start rs_end ymin1 ymax1]);
    title([ material_name ' , \sigma{+}(left-handed)\sigma{+}(left-handed)']);
    set(gca,'linewidth',2);
    set(gca,'FontSize',15)
    set(gca,'XMinorTick','on')
    x = plot([rs_start rs_end],[ymax1 ymax1],'k','linewidth',2);
    set(get(get(x,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    y = plot([rs_end rs_end],[ymin1 ymax1],'k','linewidth',2);
    set(get(get(y,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    saveas(gcf,['raman_spectra_sigma+sigma+'  '.png']);
  %%% Raman spectra \sigma{-}\sigma{-} %%%
    figure;
    hold on
    plot(spectra(:,1),spectra(:,6)/1e+06','-','Color',col(9,:),'LineWidth',1.75); 
    legend('\sigma{-}\sigma{-}','Location','northeast','NumColumns',2);
    ylabel('Raman intensity (arb. units)'); xlabel('Raman shift (cm^{-1})');
    axis([rs_start rs_end ymin1 ymax1]);
    title([ material_name ' , \sigma{-}(right-handed)\sigma{-}(right-handed)']);
    set(gca,'linewidth',2);
    set(gca,'FontSize',15)
    set(gca,'XMinorTick','on')
    x = plot([rs_start rs_end],[ymax1 ymax1],'k','linewidth',2);
    set(get(get(x,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    y = plot([rs_end rs_end],[ymin1 ymax1],'k','linewidth',2);
    set(get(get(y,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    saveas(gcf,['raman_spectra_sigma-sigma-'  '.png']);
 %%% Raman spectra XY %%%
    figure;
    hold on
    plot(spectra(:,1),spectra(:,7)/1e+06','-','Color',col(10,:),'LineWidth',1.75); 
    legend('XY','Location','northeast','NumColumns',2);
    ylabel('Raman intensity (arb. units)'); xlabel('Raman shift (cm^{-1})');
    axis([rs_start rs_end ymin1 ymax1]);
    title([ material_name ' , XY']);
    set(gca,'linewidth',2);
    set(gca,'FontSize',15)
    set(gca,'XMinorTick','on')
    x = plot([rs_start rs_end],[ymax1 ymax1],'k','linewidth',2);
    set(get(get(x,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    y = plot([rs_end rs_end],[ymin1 ymax1],'k','linewidth',2);
    set(get(get(y,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    saveas(gcf,['raman_spectra_XY'  '.png']);
%%% Raman spectra YX %%%
    figure;
    hold on
    plot(spectra(:,1),spectra(:,8)/1e+06','-','Color',col(8,:),'LineWidth',1.75); 
    legend('YX','Location','northeast','NumColumns',2);
    ylabel('Raman intensity (arb. units)'); xlabel('Raman shift (cm^{-1})');
    axis([rs_start rs_end ymin1 ymax1]);
    title([ material_name ' , YX']);
    set(gca,'linewidth',2);
    set(gca,'FontSize',15)
    set(gca,'XMinorTick','on')
    x = plot([rs_start rs_end],[ymax1 ymax1],'k','linewidth',2);
    set(get(get(x,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    y = plot([rs_end rs_end],[ymin1 ymax1],'k','linewidth',2);
    set(get(get(y,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    saveas(gcf,['raman_spectra_YX'  '.png']);
  %%% Raman spectra \sigma{+}\sigma{-} %%%
    figure;
    hold on
    plot(spectra(:,1),spectra(:,9)/1e+06','-','Color',col(5,:),'LineWidth',1.75); 
    legend('\sigma{+}\sigma{-}','Location','northeast','NumColumns',2);
    ylabel('Raman intensity (arb. units)'); xlabel('Raman shift (cm^{-1})');
    axis([rs_start rs_end ymin1 ymax1]);
    title([ material_name ' , \sigma{+}(left-handed)\sigma{-}(right-handed)']);
    set(gca,'linewidth',2);
    set(gca,'FontSize',15)
    set(gca,'XMinorTick','on')
    x = plot([rs_start rs_end],[ymax1 ymax1],'k','linewidth',2);
    set(get(get(x,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    y = plot([rs_end rs_end],[ymin1 ymax1],'k','linewidth',2);
    set(get(get(y,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    saveas(gcf,['raman_spectra_sigma+sigma-'  '.png']);
  %%% Raman spectra \sigma{-}\sigma{+} %%%
    figure;
    hold on
    plot(spectra(:,1),spectra(:,10)/1e+06','-','Color',col(7,:),'LineWidth',1.75); 
    legend('\sigma{-}\sigma{+}','Location','northeast','NumColumns',2);
    ylabel('Raman intensity (arb. units)'); xlabel('Raman shift (cm^{-1})');
    axis([rs_start rs_end ymin1 ymax1]);
    title([ material_name ' , \sigma{-}(right-handed)\sigma{+}(left-handed)']);
    set(gca,'linewidth',2);
    set(gca,'FontSize',15)
    set(gca,'XMinorTick','on')
    x = plot([rs_start rs_end],[ymax1 ymax1],'k','linewidth',2);
    set(get(get(x,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    y = plot([rs_end rs_end],[ymin1 ymax1],'k','linewidth',2);
    set(get(get(y,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
    saveas(gcf,['raman_spectra_sigma-sigma+'  '.png']);
save raman_spectra_data.mat nrs rs_start rs_end spectra
cd ..
