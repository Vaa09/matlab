I = 3230*(10^-8); %Момент инерции рельса, м^4 
U = 148*(10^6); %Модуль упругости пути, Мпа
lsp = 0.45; %Расстояние между шпалами, м 
E = 210000*(10^6); %Модуль упругости рельсовой стали, Па
P1 = 166580; %Сила на 1-ю ось, Н
P2 = 199306; %Сила на 2-ю ось, Н
P3 = 234051; %Сила на 3-ю ось, Н
L1 = 2.4; %Расстояние между осями L1, м
L2 = 2.4; %Расстояние между осями L2, м
total_L = 14.8; %Рассматриваемый отрезок
Xn = 5; %Расстояние до 1-го колеса, м
dx = 0.1; %Шаг, м

L = (0:dx:total_L)';
num_rows = round(total_L / dx) + 1;

l1 = [Xn:-dx:0, 0.1:+dx:total_L-Xn]';
l2 = [Xn+L1:-dx:0, 0.1:+dx:total_L-(Xn+L1)]';
l3 = [Xn+L1+L2:-dx:0, 0.1:+dx:total_L-(Xn+L1+L2)]';

k = (U/(4*E*I))^(1/4);

kx1 = l1 .* k;
kx2 = l2 .* k;
kx3 = l3 .* k;

mu1 = exp(-kx1).*(cos(kx1)-sin(kx1));
mu2 = exp(-kx2).*(cos(kx2)-sin(kx2));
mu3 = exp(-kx3).*(cos(kx3)-sin(kx3));

nu1 = exp(-kx1).*(cos(kx1)+sin(kx1));
nu2 = exp(-kx2).*(cos(kx2)+sin(kx2));
nu3 = exp(-kx3).*(cos(kx3)+sin(kx3));

%Прогиб
Y1 = (k/(2*U)) * (P1.*nu1);
Y2 = (k/(2*U)) * (P2.*nu2);
Y3 = (k/(2*U)) * (P3.*nu3);

Sum_Y = Y1 + Y2 + Y3;

%Сила
Sum_Q = ((k*lsp)/2) * (P1.*nu1 + P2.*nu2 + P3.*nu3);

%Момент
Sum_M = (1/(4*k)) * (P1.*mu1 + P2.*mu2 + P3.*mu3);

%Таблица 
T = table (L, l1, l2, l3, Sum_Y, Sum_Q, Sum_M, 'VariableNames', {'L, м', ... 
       'l1, м', 'l2, м', 'l3, м', 'Прогиб Y, м', 'Сила Q, м', 'Момент М, м*Н'});
disp(T)

%Графики
figure;
t = tiledlayout(3, 1);

nexttile;
h1 = animatedline('Color', 'b', 'LineWidth', 1.5);
axis([min(L) max(L) min(Sum_Y) max(Sum_Y)]);
%plot(L, Sum_Y);
set(gca, 'YDir', 'reverse');
title('Прогиб рельса');
grid on;
    
nexttile;
h2 = animatedline('Color', 'r', 'LineWidth', 1.5);
axis([min(L) max(L) min(Sum_Q) max(Sum_Q)]);
set(gca, 'YDir', 'reverse');
title('Сила, действующая на рельс');
grid on;
%plot(L, Sum_Q);
%title('Сила дейсвующа на рельс');
%set(gca, 'YDir', 'reverse');
        
nexttile;
h3 = animatedline('Color', 'g', 'LineWidth', 1.5);
axis([min(L) max(L) min(Sum_M) max(Sum_M)]);
set(gca, 'YDir', 'reverse');
title('Изгибающий момент');
grid on;
%plot(L, Sum_M);
%title('Изгибающий момент');
%set(gca, 'YDir', 'reverse');

title(t, 'Модель пути');
xlabel(t, 'L, м');
ylabel(t, 'Y');

figure;

% Первый график - Sum_Y
subplot(3,1,1);
plot(L, Sum_Y, 'b-', 'LineWidth', 1.5);
title('Sum_Y');
xlabel('L');
ylabel('Sum_Y');
set(gca, 'YDir', 'reverse');
grid on;

% Второй график - Sum_Q
subplot(3,1,2);
plot(L, Sum_Q, 'r-', 'LineWidth', 1.5);
title('Sum_Q');
xlabel('L');
ylabel('Sum_Q');
set(gca, 'YDir', 'reverse');
grid on;

% Третий график - Sum_M
subplot(3,1,3);
plot(L, Sum_M, 'g-', 'LineWidth', 1.5);
title('Sum_M');
xlabel('L');
ylabel('Sum_M');
set(gca, 'YDir', 'reverse');
grid on;

% Настраиваем общий вид
sgtitle('Статические графики');