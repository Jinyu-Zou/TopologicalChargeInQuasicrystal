%jiedianchangshu
function f = ff(NG,eps_a,eps_b,n_idx,eps_sys)
%NG平面波展开数,G平面波矢
    f = zeros(NG);
    for i = 1:NG
        for j = 1:NG
            sign=norm(n_idx(i,:)-n_idx(j,:),1);
            if abs(sign)<=eps_sys
                %f(i,j) = 1;
               f(i,j) = eps_b;
            elseif abs(sign-1)<=eps_sys
%             elseif Gij < eps_sys+2*pi && Gij > -eps_sys+2*pi
                 %f(i,j) = 0.2;
                f(i,j) = eps_a/2;
            end
           
        end
    end
end