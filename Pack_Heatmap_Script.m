%load("C:\Users\nasho\OneDrive\Documents\MATLAB Projects\R1S Battery Project\R1S_Half_Module_Trial_1.mat")

SOC_Values = rand(1, 405);

figure 
subplot(2,2,1)
plot1 = imagesc([1]);
colorbar
colormap("cool")
title("Battery Module Temperature (Kelvin) as a function of Time (Seconds)")

% ax1 = min(EOS_Data_1{6}.Values.Data(:));
% ax3 = max(EOS_Data_1{6}.Values.Data(:));

ax2 = min(EOS_Data_1{3}.Values.Data(:));
ax4 = max(EOS_Data_1{3}.Values.Data(:));

% Range for SOC Colormap
subplot(2,2,1)
min1 = min(ax1);
max1 = max(ax3);
clim([min1 max1]);

% Y-Axis Limits for Current Data
ax5 = subplot(2,2,3);
plot3 = plot(ax5, NaN, NaN, '-r');
min2 = min(EOS_Data_1{1}.Values.Data(15:4000)) - 5;
max2 = max(EOS_Data_1{1}.Values.Data(15:4000));
xlim(ax5, [0 1000]);
ylim(ax5, [min2 max2]);
yyaxis left;
ylabel("Current (Amps)", Rotation=90);
% xlabel("Timestamp (Seconds): " + num2str(sprintf("%.2f",timestamp)));
x1 = [];
y1 = [];

% Y-Axis Limits for Voltage Data 
ax6 = subplot(2,2,4);
plot4 = plot(ax6, NaN, NaN, '-g');
min3 = min(EOS_Data_1{4}.Values.Data(15:4000)) - 5;
max3 = max(EOS_Data_1{4}.Values.Data(1:4000));
xlim(ax6, [0 1000]);
ylim(ax6, [min3 max3]);
yyaxis left;
ylabel("Voltage (V)", Rotation=90);
% xlabel("Timestamp (Seconds): " + num2str(sprintf("%.2f",timestamp)));
x2 = [];
y2 = [];

for timestamp = 1:1000
    % SOC Colormap
    subplot(2,2,1);
    plot1 = imagesc(reshape(EOS_Data_1{3}.Values.Data(:,:,timestamp*4),15,27));
    colorbar;
    colormap("parula");
    title("Pack State of Charge as a function of Time (Seconds) and Cell Geometry")
    yyaxis right;
    ylabel("State of Charge",Rotation=270);
    xlabel("Timestamp (Seconds): " + num2str(sprintf("%.2f",timestamp)));
    drawnow; % Update the figure window to reflect changes

    % Heat Colormap
    subplot(2,2,2);
    plot2 = imagesc(reshape(EOS_Data_1{6}.Values.Data(:,:,timestamp*4),15,27));
    colorbar;
    colormap("parula");
    clim([min(EOS_Data_1{6}.Values.Data(:)) max(EOS_Data_1{6}.Values.Data(:))]);    
    title("Pack Temperature (Kelvin) as a function of Time (Seconds) and Cell Geometry");
    yyaxis right;
    ylabel("Temperature", Rotation=270);
    xlabel("Timestamp (Seconds): " + num2str(sprintf("%.2f",timestamp)));
    drawnow; % Update the figure window to reflect changes
    
    % Current Plot
    x1(end+1) = timestamp;
    y1(end+1) = EOS_Data_1{1}.Values.Data(timestamp*4);
    plot3.XData = x1; plot3.YData = y1;    
    subplot(2,2,3)
    xlabel("Timestamp (Seconds): " + num2str(sprintf("%.2f",timestamp)));
    drawnow; % Update the figure window to reflect changes

    % Voltage Plot
    x2(end+1) = timestamp;
    y2(end+1) = EOS_Data_1{4}.Values.Data(timestamp*4);
    plot4.XData = x2; plot4.YData = y2;
    subplot(2,2,4)
    xlabel("Timestamp (Seconds): " + num2str(sprintf("%.2f",timestamp)));
    drawnow; % Update the figure window to reflect changes


end 



    

 