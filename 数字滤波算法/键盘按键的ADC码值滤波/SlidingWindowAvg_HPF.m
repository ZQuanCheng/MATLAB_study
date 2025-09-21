clear all
close all
%修改读取的数据时，需要统一修改

M1 = readmatrix('KEY_G.txt'); % 第1行为Channel1, 第2行到第143481
row = 143481; %数组长度143481 = 143482 - 1

% M = readmatrix('KEY_3.txt');
% row = 227028;%227028 = 227029 - 1

M = M1';

time = 1:row;


%第1层：滑动窗口滤波
sum = 0;
out= zeros(1,row);
x = 1;
while(x<=row)
    sum = sum +M(x);
    out(x) = sum/128;
    sum = sum - out(x);
    x = x + 1;
end
out_fix = out;

out1 = out_fix;


%第2层: 一阶高通滤波

Fs = 20000; % 采样频率20kHz
Fc = 100; % 截止频率
[b, a] = butter(6, Fc/(Fs/2), 'high'); % 6阶Butterworth高通滤波器
out1_filtered  = filter(b, a, out1); % 应用高通滤波器

out2 = fix(out1 - out1_filtered);






% fig3: 原始数据 + 滤波结果
figure(1);
plot(time,M)
ylim([850,865]); % 限定范围，方便显示
hold on
plot(time,out1,'r', 'LineWidth', 1.5);  % 红色实线（加粗）
hold on
plot(time,out2,'c', 'LineWidth', 1.5); 



% 添加标注
title('Comparison of Outputs');
xlabel('Time'); 
ylabel('Data');
grid on;  % 显示网格
legend('Original out', 'SlidingWindowAvg out', 'LPF out'); 
% 优化坐标范围
xlim([min(time), max(time)]); 
ylim([min(M)*0.99, max(M)*1.01]);












