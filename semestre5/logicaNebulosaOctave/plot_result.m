function plot_result(fis, comida, servico)

gorjeta = evalfis([comida servico], fis);

figure(2)
clf

%% =========================
% COMIDA
%% =========================
subplot(3,1,1)

x = 0:0.1:10;

mf1 = trapmf(x, [-1 0 2 4]);
mf2 = trapmf(x, [2 4 6 8]);
mf3 = trapmf(x, [6 8 10 11]);

plot(x, mf1, x, mf2, x, mf3)
hold on
line([comida comida],[0 1],'Color','r','LineWidth',2)
title(['Comida = ' num2str(comida)])
ylabel('Pertinencia')
hold off


%% =========================
% SERVICO
%% =========================
subplot(3,1,2)

plot(x, mf1, x, mf2, x, mf3)
hold on
line([servico servico],[0 1],'Color','r','LineWidth',2)
title(['Servico = ' num2str(servico)])
ylabel('Pertinencia')
hold off


%% =========================
% GORJETA
%% =========================
subplot(3,1,3)

z = 0:0.1:20;


