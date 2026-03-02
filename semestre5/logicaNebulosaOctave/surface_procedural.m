function surface_procedural()

[x,y] = meshgrid(0:0.5:10, 0:0.5:10);

media = (x + y)/2;

z = 5 + (media/10)*10;   % mapeamento linear

figure
surf(x,y,z)

title('Superficie Procedural - Gorjeta')
xlabel('Comida')
ylabel('Servico')
zlabel('Gorjeta (%)')

end
