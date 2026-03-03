function gorjeta = tip_procedural(comida,servico)

media = (comida + servico)/2;

% proporcional contínuo de 5% até 15%
gorjeta = 5 + (media/10)*10;

end
