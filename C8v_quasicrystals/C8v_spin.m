Ga=[1,0];
Gb=[0,1];
Ga1=[sqrt(2)/2,sqrt(2)/2];
Gb1=[-sqrt(2)/2,sqrt(2)/2];
an=1; %第n个简并点
V=0.1; %势能
nc=3;  %截断
l=101;
r=0.001;
theta=linspace(0,2*pi,l);
qx0=r*cos(theta);
qy0=r*sin(theta);
ncc=2*nc+1;
n=ncc^4;
qx=zeros(1,n);
qy=zeros(1,n);
H=zeros(n,n);
y=zeros(n,n);
phi=zeros(n,n);
main=zeros(l,8,8);
%% （0，0）
% select q
        for a=0:ncc-1
             for b=0:ncc-1
                for c=0:ncc-1
                    for d=0:ncc-1
                     k=a*ncc^3+b*ncc^2+c*ncc+d+1;
                    qx(k)=Ga(1)*(a-nc)+Gb(1)*(b-nc)+Ga1(1)*(c-nc)+Gb1(1)*(d-nc);
                    qy(k)=Ga(2)*(a-nc)+Gb(2)*(b-nc)+Ga1(2)*(c-nc)+Gb1(2)*(d-nc);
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
[phi0,y]=eig(H);
%nc=2
sec=[188;288;308;312;314;318;338;438];
sel=[58,59,60,61,62,63,64,65];
zhu0=phi0(sec,sel);
%zhu0=phi0([858,1544,1152,1250,1194,1208,1200,1202],122:129);

%% 变换到角动量的基下
omega= exp(-1*1i*pi/4);
S=zeros(8,8);
zhu=zeros(8,8);
gui=zeros(8,1);
psi0=zeros(8,8);
for i=1:8
        gui(i)=dot(zhu0(:,i),zhu0(:,i));
         psi0(:,i)=zhu0(:,i)/sqrt(gui(i));
       %c8(i,j)=dot(phi(:,8*m+1+i),phi_c8(:,8*m+1+j));
end
for k=1:8
    for j=1:8
        S(k,j)=exp(-1*1i*pi/4).^(k*j)/sqrt(8);
    end
end
S=inv(S);
zhu=psi0*S;

%% 圆上本征函数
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
[phi,y]=eig(H);
 main(mm,:,:)=phi(sec,sel);
end
%% 归一化
gui=zeros(8,1);
psi0=zeros(8,8);
for i=1:8
        gui(i)=dot(zhu0(:,i),zhu0(:,i));
         psi0(:,i)=zhu0(:,i)/sqrt(gui(i));
       %c8(i,j)=dot(phi(:,8*m+1+i),phi_c8(:,8*m+1+j));
end

gui_main=zeros(8,l);
psi1=zeros(l,8,8);
for mm=1:l
    for i=1:8
        gui_main(i,mm)=dot(main(mm,:,i),main(mm,:,i));
        psi1(mm,:,i)=main(mm,:,i)./sqrt(gui_main(i,mm));
    end
end
%% 幺正变换
psi=zeros(8,2);
psi(:,1)=(psi0(:,2*an)-1i*psi0(:,2*an+1))/sqrt(2);
psi(:,2)=(psi0(:,2*an)+1i*psi0(:,2*an+1))/sqrt(2);

%% 变换后矩阵
psi2=zeros(l,2);
for mm=1:l
    for i=1:2
            psi2(mm,i)=dot(psi(:,i),main(mm,:,2*an));
    end
end
%% sx,sy
Sx = zeros(1, l);
Sy = zeros(1, l);
for mm = 1:l
    % 计算自旋算符的期望值（Pauli矩阵）
    
    Sx(mm) = real(transpose(psi2(mm,:))' * [0, 1; 1, 0] * transpose(psi2(mm,:)));
    Sy(mm) = real(transpose(psi2(mm,:))' * [0, -1i; 1i, 0] *transpose(psi2(mm,:)));
    Sz(mm) = real(transpose(psi2(mm,:))' * [1, 0; 0, -1] *transpose(psi2(mm,:)));
end

%% 绘图
figure('Position', [100, 100, 800, 800]);
font_size = 30; % 统一字体大小
quiver(qx0, qy0, Sx, Sy, 0.5, 'LineWidth', 2.5, 'AutoScale', 'off');
hold on;
plot(r*cos(linspace(0,2*pi,100)), r*sin(linspace(0,2*pi,100)), 'k--', 'LineWidth', 1.5); % 绘制参考圆
axis equal;
xlabel('k_x', 'FontSize', font_size, 'FontWeight', 'bold');
ylabel('k_y', 'FontSize', font_size, 'FontWeight', 'bold');
%title(['n = ', num2str(n)], 'FontSize', font_size, 'FontWeight', 'bold');

set(gca, 'FontSize', font_size, 'LineWidth', 2);
