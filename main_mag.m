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
    
    %%
    r=0.001;
    N_sec=5
   theta=3*pi/8;
  k=[r*cos(theta),r*sin(theta)];

  [NG,G,n_idx]=fG(NrSqu,Ga,Gb,Ga1,Gb1);
  f = ff(NG,eps_a,eps_b,n_idx,eps_sys);
 [TE_eig,TE_vec]=TE_clc(f,G,k);
  [ser,sec]=sel(n_idx,TE_vec);
  mag1=abs(mag_clc_all(TE_vec(:,sec(5)),G,k,n_num));
  plot_mag(x, y, mag1);