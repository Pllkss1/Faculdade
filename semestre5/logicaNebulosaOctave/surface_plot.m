function surface_plot(comida,servico)

[x,y] = meshgrid(0:0.25:10,0:0.25:10);

z = zeros(size(x));

for i=1:numel(x)
    z(i) = tip_fuzzy(x(i),y(i));
end

figure
surf(x,y,z,'EdgeColor','k')
hold on

g = tip_fuzzy(comida,servico);
plot3(comida,servico,g,'ro','MarkerSize',8,'MarkerFaceColor','r')
annotation('textbox',...
    [0.15 0.02 0.3 0.05],...
    'String',sprintf('Gorjeta Fuzzy: %.2f %%',g),...
    'EdgeColor','none',...
    'FontSize',10,...
    'FontWeight','bold');

title('GRÁFICO GORJETA COM LÓGICA NEBULOSA')
xlabel('Comida')
ylabel('Servico')
zlabel('Gorjeta (%)')

hold off
end
