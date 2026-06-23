function [NG, G, n_idx] = fG(NrSqu, b1, b2, b3, b4)
    % 生成所有可能的组合
    [m, n, p, q] = ndgrid(-NrSqu:NrSqu, -NrSqu:NrSqu, -NrSqu:NrSqu, -NrSqu:NrSqu);
    
    % 转换为列向量并组合
    m = m(:); n = n(:); p = p(:); q = q(:);
    n_idx = [m, n, p, q];
    
    % 计算 G
    G = m * b1 + n * b2 + p * b3 + q * b4;
    NG = size(G, 1);
end