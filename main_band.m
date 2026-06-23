clear all; close all; clc;
%% ≤Œ ˝…Ë÷√
    eps_sys = 1.0e-6;
    a =  1.0;                   
    Ga=2*pi*[1,0];
    Gb=2*pi*[0,1];
    Ga1=2*pi*[sqrt(2)/2,sqrt(2)/2];
    Gb1=2*pi*[-sqrt(2)/2,sqrt(2)/2];
    eps_a = 0.25;              
    eps_b = 1;               
    Rc = 0.2; 
    dim = 2;                
     num_path = 3;           
    num_band = 8;            
   n_num=301;               
    NrSqu = 4;             
    N_kp = 11;              
   c_const=3e8;
    x=linspace(0,1,n_num);
    y=linspace(0,1,n_num);
    [X, Y] = meshgrid(x,y);

%% band
k=zeros(N_kp,2);
k(:,1)=linspace(-0.1,0.1,N_kp);
[NG,G,n_idx]=fG(NrSqu,Ga,Gb,Ga1,Gb1);
omega=zeros(N_kp,8);
zhu=zeros(N_kp,8,8);
f = ff(NG,eps_a,eps_b,n_idx,eps_sys);
for m=1:N_kp
    [TE_eig,TE_vec]=TE_clc(f,G,k(m,:));
    
[ser,sec]=sel(n_idx,TE_vec);
zhu(m,:,:)=TE_vec(ser,sec);
      TE_eig_change=max(real(sort(TE_eig)),0);
     omega(m,:)=a/2/pi*sqrt(TE_eig(sec));

end
plot_TE(omega)
% save(data_band.mat)
