%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Plot Raman polar angle: default unit [1/cm]
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 

clear 

%%%%%%%%%%%%%%%%%%%%%%%%
% 定義 theta 為從 0 到 2*pi 的範圍
theta = 0:0.01:(2*pi);

% 來自 raman.out 的複數 Raman 張量 (R)
R =  [ 0.99346288E+000 +  0.11415559E+000j,  0.86321119E-002 +  0.13707413E-002j,  0.15041834E-005 + -0.59913920E-005j;
       0.86321385E-002 +  0.13709888E-002j, -0.98601745E+000 + -0.11455760E+000j, -0.12607098E-004 + -0.22987674E-005j;
       0.17587742E-005 +  0.45862716E-005j, -0.10667208E-004 +  0.16667840E-005j,  0.19948080E-003 + -0.16094151E-005j];
material_name = 'garphene-mode-6';
col = [1 0 0;0 1 0;0 0 1;0 1 1;1 0 1;1 1 0;0 0 0];
%%% plot %%%
mkdir raman_polar
cd raman_polar
%%% mode %%%
figure;
%  創建極坐標圖
ax = polaraxes;
% 禁用 y 軸刻度標籤並調整 x 軸刻度標籤
ax.ThetaTickLabel = {};  % 移除 theta 刻度標籤
ax.RLim = [0, 1]; % 設定徑向限制
% Plotting the data
hold on;
for i = 1:length(theta)
    polarplot(theta(i), IRaman(theta(i), R), 'b.-', 'LineWidth', 2, 'MarkerSize', 10); 
end
hold off;
title([material_name '-raman-polar-angle'], 'FontSize', 14, 'FontWeight', 'bold');
ax.RLim = [0, 1];  % 徑向軸範圍（根據數據進行調整）
ax.ThetaGrid = 'on';  % 顯示 theta 網格線
ax.RGrid = 'on';      % 顯示徑向網格線
gridLines = findall(ax, 'Type', 'Line');  % 找到所有網格線對象
set(gridLines, 'LineWidth', 10);  % 設置所有網格線的線寬為2
set(gca, 'Box', 'on');  % 在圖形周圍顯示邊框
set(gca, 'LineWidth', 4);  % 设置边框的线宽
ax.ThetaAxisUnits = 'radians';  % 使用弧度作為 theta 軸（或使用度數）
ax.ThetaTickLabel = {'0/360', '30', '60','90','120','150', '180','210','240','270','300','330'};  % 定義 theta 標籤
ax.RTickLabel = [];  % 移除徑向軸標籤
saveas(gcf, 'raman-polar-angle-mode-6.png');

% 定義 IRaman 函數
function I = IRaman(theta, R)
    Pi = [cos(theta); sin(theta); 0]; %入射極化光
    Ps = [cos(theta), sin(theta), 0]; %反射極化光
    I = abs(Ps * R * Pi)^2;  % Calculate the Raman intensity
end 