function plot_spin(sx,sy,k)
    figure('Position', [100, 100, 800, 800]);
    font_size = 30; % 统一字体大小
    qx0=transpose(k(:,1));
    qy0=transpose(k(:,2));
    quiver(qx0, qy0, sx, sy, 0.5, 'LineWidth', 2.5, 'AutoScale', 'off');
    hold on;
    plot(0.001*cos(linspace(0,2*pi,100)), 0.001*sin(linspace(0,2*pi,100)), 'k--', 'LineWidth', 1.5); % 绘制参考圆
    axis equal;
    xlabel('k_x', 'FontSize', font_size, 'FontWeight', 'bold');
    ylabel('k_y', 'FontSize', font_size, 'FontWeight', 'bold');
    %title(['n = ', num2str(n)], 'FontSize', font_size, 'FontWeight', 'bold');

    set(gca, 'FontSize', font_size, 'LineWidth', 2);
end
