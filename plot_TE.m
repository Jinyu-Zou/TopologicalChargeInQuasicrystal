function plot_TE(omega)   
    [N_kp,NG]=size(omega);
   figure('Position', [100, 100, 1000, 800]);
       xlim([1, N_kp]);
    ylim([0.869, 1]);
    box on;
    hold on;
     x=linspace(1,N_kp,N_kp);
    for i = 1:NG
        plot(x,omega(:,i), 'LineWidth', 3,'Color','b');
    end
    
    xticks(N_kp/2);
    xticklabels('\Gamma');
    ylabel('2\piaf/ c')
 
%     title('TE\_band');
    set(gca, 'FontSize', 40, 'LineWidth', 3,'FontName', 'Arial','TickLength',[0.03,0.03]);
end