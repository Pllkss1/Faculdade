function surface_plot(fis, comida, servico)

gorjeta = evalfis([comida servico], fis);

figure(1)       % figura 1 = superfície
gensurf(fis)
hold on

plot3(comida, servico, gorjeta, ...
      'r.', 'MarkerSize', 40)

title('Superficie Fuzzy - Gorjeta')
xlabel('Comida')
ylabel('Servico')
zlabel('Gorjeta (%)')

hold off

end
