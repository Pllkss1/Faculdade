function surface_procedural(comida,servico)

[x,y] = meshgrid(0:0.25:10,0:0.25:10);

z = zeros(size(x));

for i=1:numel(x)
    z(i) = tip_procedural(x(i),y(i));
end

figure
surf(x,y,z)
shading interp
hold on

g = tip_procedural(comida,servico);
plot3(comida,servico,g,'ro','MarkerSize',8,'MarkerFaceColor','r')

title('Superficie Procedural (Proporcional)')
xlabel('Comida')
ylabel('Servico')
zlabel('Gorjeta (%)')

hold off
end
