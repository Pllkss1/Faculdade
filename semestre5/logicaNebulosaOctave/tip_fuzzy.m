function gorjeta = tip_fuzzy(comida,servico)

x_out = 0:0.1:20;

trap = @(x,a,b,c,d) max(min(min((x-a)/(b-a),(d-x)/(d-c)),1),0);

% ===== FUZZIFICAÇÃO ENTRADAS =====

ruim_c  = trap(comida,0,0,3,5);
boa_c   = trap(comida,3,5,7,9);
exc_c   = trap(comida,7,9,10,10);

ruim_s  = trap(servico,0,0,3,5);
bom_s   = trap(servico,3,5,7,9);
exc_s   = trap(servico,7,9,10,10);

% ===== REGRAS COMPLETAS (9) =====

r1 = min(ruim_c,ruim_s);    % pequena
r2 = min(ruim_c,bom_s);     % pequena
r3 = min(ruim_c,exc_s);     % media

r4 = min(boa_c,ruim_s);     % pequena
r5 = min(boa_c,bom_s);      % media
r6 = min(boa_c,exc_s);      % generosa

r7 = min(exc_c,ruim_s);     % media
r8 = min(exc_c,bom_s);      % generosa
r9 = min(exc_c,exc_s);      % generosa

% ===== SAÍDA =====

pequena  = trap(x_out,0,0,5,8);
media    = trap(x_out,6,9,11,14);
generosa = trap(x_out,12,15,20,20);

% ===== AGREGAÇÃO =====

agregada = max( ...
    max(r1*pequena, r2*pequena), ...
    max(r4*pequena, ...
    max(r3*media, ...
    max(r5*media, ...
    max(r7*media, ...
    max(r6*generosa, ...
    max(r8*generosa, r9*generosa)))))));

% ===== DEFUZZIFICAÇÃO =====

if sum(agregada) == 0
    gorjeta = 0;
else
    gorjeta = sum(x_out .* agregada) / sum(agregada);
end

end
