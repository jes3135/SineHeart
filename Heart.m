clc; clear;

figure;

%% ----Beating Heart----
 x = linspace(0, 1.78, 500);
 y = x.^(2/3) + 0.9*sin(50*x).*(3.3 - x.^2).^(1/2);
 y(x < 0) = -y(x < 0);

for beat = 1:50
    scale = 1 + 0.05*sin(beat);
    plot(x*scale, y*scale, 'w', 'LineWidth', 1.25,  -x*scale, y*scale, 'w', 'LineWidth', 1.25);
    axis([-2.5, 2.5, -2, 3]);
    axis('off');
    box('off');
    set(gcf, 'color', 'r');
    drawnow;
    pause(0.1);
end

%% ----Growing Heart----
for k = 1:0.1:50;
 a = linspace(0, 1.78, 500);
 b = a.^(2/3) + 0.9*sin(k*a).*(3.3 - a.^2).^(1/2);
 b(a < 0) = -b(a < 0);

 plot(a, b, 'w', 'LineWidth', 1.25, -a, b, 'w', 'LineWidth', 1.25);
 axis([-2.5, 2.5, -2, 3]);
 axis('off');
 box('off');
 set(gcf, 'color', 'r');

 drawnow;
 pause(0.001);
 end
