function surface_plot(fis, comida, servico)

gorjeta = evalfis([comida servico], fis);

close all

gensurf(fis)

ax = gca;        % pega o eixo atual criado pelo gensurf
hold(ax, 'on')

plot3(ax, comida, servico, gorjeta, ...
      'ro', 'MarkerSize', 8, 'MarkerFaceColor','r')

title('Superficie Fuzzy - Gorjeta')
xlabel('Comida')
ylabel('Servico')
zlabel('Gorjeta (%)')

hold(ax, 'off')

end
