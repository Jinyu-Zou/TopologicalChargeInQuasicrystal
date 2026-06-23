function [Sx,Sy,Sz]=spin_clc(zhu,psi1,psi2,n)
    N_kp=length(zhu);
    ab=zeros(N_kp,2);
    Sx = zeros(1, N_kp);
    Sy = zeros(1, N_kp);
    Sz = zeros(1, N_kp);
    for mm=1:N_kp
            ab(mm,1)=dot(psi1,zhu(mm,:,n));
            ab(mm,2)=dot(psi2,zhu(mm,:,n));
    end

for mm = 1:N_kp
    % 计算自旋算符的期望值（Pauli矩阵）
    
    Sx(mm) = real(transpose(ab(mm,:))' * [0, 1; 1, 0] * transpose(ab(mm,:)));
    Sy(mm) = real(transpose(ab(mm,:))' * [0, -1i; 1i, 0] *transpose(ab(mm,:)));
    Sz(mm) = real(transpose(ab(mm,:))' * [1, 0; 0, -1] *transpose(ab(mm,:)));
end
end