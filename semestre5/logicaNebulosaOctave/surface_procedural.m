function surface_procedural()

[x,y] = meshgrid(0:0.5:10, 0:0.5:10);

media = (x + y)/2;

z = zeros(size(media));

for i = 1:numel(media)
    if media(i) < 4
        z(i) = 5;
    elseif media(i) < 7
        z(i) = 10;
    else
        z(i) = 15;
    end
end

figure
surf(x,y,z)

title('Superficie Procedural - Gorjeta')
xlabel('Comida')
ylabel('Servico')
zlabel('Gorjeta (%)')

end
