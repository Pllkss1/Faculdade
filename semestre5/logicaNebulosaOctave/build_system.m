function fis = build_system()

pkg load fuzzy-logic-toolkit;

fis = newfis('gorjeta','mamdani','min','max','min','max','centroid');

% comida
fis = addvar(fis,'input','comida',[0 10]);
fis = addmf(fis,'input',1,'ruim','trapmf',[-1 0 2 4]);
fis = addmf(fis,'input',1,'boa','trapmf',[2 4 6 8]);
fis = addmf(fis,'input',1,'excelente','trapmf',[6 8 10 11]);

% servico
fis = addvar(fis,'input','servico',[0 10]);
fis = addmf(fis,'input',2,'ruim','trapmf',[-1 0 2 4]);
fis = addmf(fis,'input',2,'bom','trapmf',[2 4 6 8]);
fis = addmf(fis,'input',2,'excelente','trapmf',[6 8 10 11]);

% gorjeta
fis = addvar(fis,'output','gorjeta',[0 20]);
fis = addmf(fis,'output',1,'pequena','trapmf',[-1 0 5 9]);
fis = addmf(fis,'output',1,'media','trapmf',[6 9 12 15]);
fis = addmf(fis,'output',1,'generosa','trapmf',[17 19 20 21]);

% regras
rules = [
1 1 1 1 1
3 3 3 1 1
3 1 2 1 1
1 3 2 1 1
2 3 3 1 1
3 2 3 1 1
2 1 1 1 1
2 2 2 1 1
];

fis = addrule(fis,rules);

end
