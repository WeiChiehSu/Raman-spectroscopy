%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% plot raman : encut vs total energy
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear 

%%%%%%%%%%%%%%INPUT PARAMETER%%%%%%%%%%%%%%%%%%%
name = 'MoS2';
material_name = 'MoS2 Non resonance Raman spectroscopy';
xmin = 370;            %Raman shift range [1/cm]
xmax = 420;            
ymin = 0;              % Raman intensity range 
ymax = 200;
Broadening =2;         %Gaussian function Broadening
range = 10;            %x-axis different value
% Define the peak values (Raman peaks and intensities)
peak = [381.75, 179.3196; 404.02, 173.7184];

% Define the w values (Raman shift range)
%w = linspace(350, 450, 500);
w = linspace(xmin, xmax);

%%%%%%%%%%%%%%% color %%%%%%%%%%%%%%%
col = [1 0 0;0 1 0;0 0 1;0 1 1;1 0 1;1 1 0;0 0 0];
%%%%%%%%%%%%%%% plot %%%%%%%%%%%%%%%
figure;
hold on
plot(w, fit(w, Broadening, peak),'-','Color',col(3,:),'LineWidth',1.75);
xlabel('Raman shift (cm^{-1})');
ylabel('Intensity (a.u.)');
title('MoS2 Raman Spectrum');
title([ material_name ]);
axis([xmin xmax ymin ymax]);
set(gca,'linewidth',2);
set(gca,'FontSize',15)
set(gca,'XMinorTick','on')
x = plot([xmin xmax],[ymax ymax],'k','linewidth',2);
set(get(get(x,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
y = plot([xmax xmax],[ymin ymax],'k','linewidth',2);
set(get(get(y,'Annotation'),'LegendInformation'),'IconDisplayStyle','off');
set(gca, 'ytick', []);
set(gca, 'yticklabel', []);
set(gca, 'xtick', xmin:range:xmax); % Set x-axis ticks for better readability
saveas(gcf,['Non-resonance-Raman-' name '.png']);

%%%%%%%%%%%%%%Gaussian function%%%%%%%%%%%%%%%%%%%
% Define the Gaussian function
function I = gaussian(w, G, w0, I0)
    I = I0 * exp(-((w - w0) / G).^2);
end

% Fitting with the Gaussian function
function fit_curve = fit(w, G, peak)
    fit_curve = gaussian(w, G, 0, 0);
    for i = 1:size(peak, 1)
        w0 = peak(i, 1);
        I0 = peak(i, 2);
        fit_curve = fit_curve + gaussian(w, G, w0, I0);
    end
end
%%%%%%%%%%%%%%Gaussian function%%%%%%%%%%%%%%%%%%%
