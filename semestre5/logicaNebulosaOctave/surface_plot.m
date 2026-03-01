function surface_plot(fis, comida, servico)

gorjeta = evalfis([comida servico], fis);

close all          % limpa qualquer figura anterior

gensurf(fis)       % deixa ele criar a figura sozinho
hold on

plot3(comida, servico, gorjeta, ...
      'r.', 'MarkerSize', 40)

title('Superficie Fuzzy - Gorjeta')
xlabel('Comida')
ylabel('Servico')
zlabel('Gorjeta (%)')

hold off

end
