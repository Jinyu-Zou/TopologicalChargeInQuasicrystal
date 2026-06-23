function plot_mag(x, y, mag)
   
      figure('Position', [100, 100, 600, 600]);
       [X,Y]=meshgrid(x,y);
        pcolor(X,Y,mag);
        shading interp;
        axis off
%colorbar;
caxis([0.1, 2.5])
colormap jet;
%       imagesc(x, y, mag);
%       colorbar;

end