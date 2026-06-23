clear all;
close all;
clc;

% 参数设置
N = 100;      % 圆周上的采样点数
R =1;      % 圆周半径
font_size = 30; % 统一字体大小
n=1;
% 创建圆周上的角度采样
theta = linspace(0, 2*pi, N+1); theta(end) = []; % 0到2π，去掉重复点

% 计算圆周上的k点
kx = R * cos(theta);
ky = R * sin(theta);




% 初始化自旋分量存储数组
Sx = zeros(1, N);
Sy = zeros(1, N);
Sz = zeros(1, N);

% 计算圆周上每个点的自旋期望值
m=0;
B=1;
A=1;
n=4;
for i = 1:N
    % 构建哈密顿量
    H = [m+B*(kx(i).^2+ky(i).^n), A*(kx(i) -1i*ky(i)).^n;
         A*(kx(i) +1i*ky(i)).^n, -m-B*(kx(i).^2+ky(i).^n)];
    
    % 计算本征值和本征态
    [eigvec, eigval] = eig(H);
    
    % 取负能带（第一个本征态）
    psi = eigvec(:,1);
    
    % 计算自旋算符的期望值（Pauli矩阵）
    Sx(i) = real(psi' * [0, 1; 1, 0] * psi);
    Sy(i) = real(psi' * [0, -1i; 1i, 0] * psi);
    Sz(i) = real(psi' * [1, 0; 0, -1] * psi);
end

% 绘制自旋织构（圆周上的箭头图）
figure('Position', [100, 100, 800, 800]);
quiver(kx, ky, Sx, Sy, 0.5, 'LineWidth', 2.5, 'AutoScale', 'off');
hold on;
plot(R*cos(linspace(0,2*pi,100)), R*sin(linspace(0,2*pi,100)), 'k--', 'LineWidth', 2); % 绘制参考圆
axis equal;
xlabel('k_x', 'FontSize', font_size, 'FontWeight', 'bold');
ylabel('k_y', 'FontSize', font_size, 'FontWeight', 'bold');
title(['n = ', num2str(n)], 'FontSize', font_size, 'FontWeight', 'bold');

set(gca, 'FontSize', font_size, 'LineWidth', 2);


