function plot_result(fis, comida, servico)

gorjeta = evalfis([comida servico], fis);

figure(2)
clf

%% =========================
% COMIDA
%% =========================
subplot(3,1,1)

x = 0:0.1:10;
hold on

for i = 1:length(fis.input(1).mf)
    params = fis.input(1).mf(i).params;
    y = trapmf(x, params);
    plot(x, y)
end

line([comida comida],[0 1],'Color','r','LineWidth',2)
title(['Comida = ' num2str(comida)])
ylabel('Pertinencia')
hold off


%% =========================
% SERVICO
%% =========================
subplot(3,1,2)

hold on

for i = 1:length(fis.input(2).mf)
    params = fis.input(2).mf(i).params;
    y = trapmf(x, params);
    plot(x, y)
end

line([servico servico],[0 1],'Color','r','LineWidth',2)
title(['Servico = ' num2str(servico)])
ylabel('Pertinencia')
hold off


%% =========================
% GORJETA
%% =========================
subplot(3,1,3)

z = 0:0.1:20;
hold on

for i = 1:length(fis.output(1).mf)
    params = fis.output(1).mf(i).params;
    y = trapmf(z, params);
    plot(z, y)
end

line([gorjeta gorjeta],[0 1],'Color','r','LineWidth',2)
title(['Gorjeta = ' num2str(gorjeta,'%.2f') ' %'])
xlabel('Valor')
ylabel('Pertinencia')
hold off

end
