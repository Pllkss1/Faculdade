function plot_result(fis, comida, servico)

gorjeta = evalfis([comida servico], fis);

figure(2)

%% =========================
% 1) COMIDA
%% =========================
subplot(3,1,1)
plotmf(fis,'input',1)
hold on

line([comida comida],[0 1], ...
    'Color','r','LineWidth',2)

title(['Comida = ' num2str(comida)])
xlabel('Nota')
ylabel('Pertinencia')

hold off


%% =========================
% 2) SERVICO
%% =========================
subplot(3,1,2)
plotmf(fis,'input',2)
hold on

line([servico servico],[0 1], ...
    'Color','r','LineWidth',2)

title(['Servico = ' num2str(servico)])
xlabel('Nota')
ylabel('Pertinencia')

hold off


%% =========================
% 3) GORJETA (SAIDA)
%% =========================
subplot(3,1,3)
plotmf(fis,'output',1)
hold on

line([gorjeta gorjeta],[0 1], ...
    'Color','r','LineWidth',2)

title(['Gorjeta = ' num2str(gorjeta,'%.2f') ' %'])
xlabel('Percentual')
ylabel('Pertinencia')

hold off

end
