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
    N_kp = 101;              
   c_const=3e8;
    x=linspace(0,1,n_num);
    y=linspace(0,1,n_num);
    [X, Y] = meshgrid(x,y);
%%   spintexture
 k0=[0,0];
 [k,~]=path2(N_kp);
[NG,G,n_idx]=fG(NrSqu,Ga,Gb,Ga1,Gb1);
f = ff(NG,eps_a,eps_b,n_idx,eps_sys);
[TE_eig0,TE_vec0]=TE_clc(f,G,k0);
[ser,sec]=sel(n_idx,TE_vec0);
zhu0=TE_vec0(ser,sec) ;
for m=1:N_kp
    [TE_eig,TE_vec]=TE_clc(f,G,k(m,:));  
    zhu(m,:,:)=TE_vec(ser,sec);
end
%%
 %spintexture
%[psi1,psi2]=base(f,G,sec,ser,6,5);
% base=load('zhu.mat');
% a1=base.zhu(:,5);
% a2=base.zhu(:,6);
a1=zhu0(:,5);
a2=zhu0(:,6);
psi1=(a1+1i*a2)/sqrt(2);
 psi2=(a1-1i*a2)/sqrt(2);
[Sx,Sy,Sz]=spin_clc(zhu,psi1,psi2,5);
plot_spin(Sx,Sy,k);