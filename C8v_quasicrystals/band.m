clc
clear

Ga=[1,0];
Gb=[0,1];
Ga1=[sqrt(2)/2,sqrt(2)/2];
Gb1=[sqrt(2)/2,-sqrt(2)/2];
qx0=linspace(-0.1,0.1,101);
qy0=linspace(0,0,101);
E0=0.5;
V=0.2*E0;
nc=3; %截断
l=length(qx0);
ncc=2*nc+1;
n=ncc^4;
qx=zeros(1,n);
qy=zeros(1,n);
H=zeros(n,n);
y=zeros(l,n);
for mm=1:l
% select q

        for a=0:ncc-1
             for b=0:ncc-1
                for c=0:ncc-1
                    for d=0:ncc-1
               k=a*ncc^3+b*ncc^2+c*ncc+d+1;
               qx(k)=qx0(mm)+Ga(1)*(a-nc)+Gb(1)*(b-nc)+Ga1(1)*(c-nc)+Gb1(1)*(d-nc);
               qy(k)=qy0(mm)+Ga(2)*(a-nc)+Gb(2)*(b-nc)+Ga1(2)*(c-nc)+Gb1(2)*(d-nc);
           end
        end
             end
        end



% build H

%duijiao 
for i=1:n
    H(i,i)=(qx(i)^2+qy(i)^2)/2;
end

%Gb1
for i=0:ncc^3-1
    for j=1:ncc-1
        H(i*ncc+j+1,i*ncc+j)=V/4;
        H(i*ncc+j,i*ncc+j+1)=V/4;
    end
end

%Ga1
for i=0:ncc^2-1
    for j=0:ncc-2
        for k=1:ncc
        H(k+(j+1)*ncc+i*ncc^2,k+j*ncc+i*ncc^2)=V/4;
        H(k+j*ncc+i*ncc^2,k+(j+1)*ncc+i*ncc^2)=V/4;
        end
    end
end

%Gb
for i=0:ncc-1
    for j=0:ncc-2
        for k=1:ncc^2
            H(k+(j+1)*ncc^2+i*ncc^3,k+j*ncc^2+i*ncc^3)=V/4;
            H(k+j*ncc^2+i*ncc^3,k+(j+1)*ncc^2+i*ncc^3)=V/4;
        end
    end
end

%Ga
for i=1:(ncc-1)*ncc^3
    H(i+ncc^3,i)=V/4;
    H(i,i+ncc^3)=V/4;
end

% 求解
y(mm,:)=eig(H);
end
%%
figure('Position', [100, 100, 800, 750]);

font_size = 30; % 统一字体大小
q=linspace(0,1,l);
set(gca,'YLim',[0,0.6]);
hold on
for i=1:n
plot(q,y(:,i),'Color',  [0.05,0.25,0.74],'LineWidth',3);
end
%xlabel('q', 'FontSize', font_size, 'FontWeight', 'bold');
%ylabel('E/E_{0}', 'FontSize', font_size, 'FontWeight', 'bold');
set(gca, 'FontSize', font_size, 'LineWidth', 3,'Position', [0.15, 0.15, 0.8, 0.8],'FontName', 'Arial','TickLength',[0.03,0.03]);
xticks([0.5]);
xticklabels({ '\Gamma'});
% yticklabels({ 'E/E_{0}'});
box on;
hold off






