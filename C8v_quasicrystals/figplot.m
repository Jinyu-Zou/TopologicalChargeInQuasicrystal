%% V_c8
clear all; close all; clc;
x=linspace(-30,30,501);
y=linspace(-30,30,501);
[X,Y]=meshgrid(x,y);
Ga=[1,0];
Gb=[0,1];
Ga1=1/sqrt(2)*[1,1];
Gb1=1/sqrt(2)*[1,-1];
Z=cos(Ga(1).*X+Ga(2).*Y)+cos(Gb(1).*X+Gb(2).*Y)+cos(Ga1(1).*X+Ga1(2).*Y)+cos(Gb1(1).*X+Gb1(2).*Y);

figure('Position', [100, 100, 600, 600]);

pcolor(X,Y,Z);
shading interp;
caxis([-3, 3])
colormap(parula);

axis off;
%%  倒格矢
Ga=[1,0];
Gb=[0,1];
Ga1=1/sqrt(2)*[1,1];
Gb1=1/sqrt(2)*[1,-1];
NrSqu=3;
% 生成所有可能的组合
[m, n, p, q] = ndgrid(-NrSqu:NrSqu, -NrSqu:NrSqu, -NrSqu:NrSqu, -NrSqu:NrSqu);
    % 转换为列向量并组合
    m = m(:); n = n(:); p = p(:); q = q(:);
    n_idx = [m, n, p, q];
    
    % 计算 G
    G = m * Ga + n * Gb + p * Ga1 + q * Gb1;
    NG = size(G, 1);
       sign=sum(abs(n_idx),2);
      theta=linspace(0,2*pi,9);
    figure('Position', [100, 100, 600, 600]);
 hold on;
    for i=1:NG
    if sign(i)==1
        scatter(G(i,1),G(i,2),200,'r','filled')
        quiver(0, 0, G(i,1), G(i,2),'MaxHeadSize',0.5, 'LineWidth', 5,'AutoScale', 'off','Color','b');
    elseif sign(i)==2
        scatter(G(i,1),G(i,2),70,'black','filled')
    else 
        scatter(G(i,1),G(i,2),10,'black','filled')
    end
    end
     plot(0.5*cos(theta+pi/8),0.5*sin(theta+pi/8),'y','LineWidth', 3);
   ylim([-1.5, 1.5]);
        xlim([-1.5,1.5]);
        box on
        axis off;




