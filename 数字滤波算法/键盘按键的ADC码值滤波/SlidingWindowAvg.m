clear all
close all
%修改读取的数据时，需要统一修改

M = readmatrix('KEY_G.txt'); % 第1行为Channel1, 第2行到第143481
row = 143481; %数组长度143481 = 143482 - 1

% M = readmatrix('KEY_3.txt');
% row = 227028;%227028 = 227029 - 1


time = 1:row;

%第1层滑动窗口滤波
sum = 0;
out= zeros(row,1);
x = 1;
while(x<=row)
    sum = sum +M(x);
    out(x) = sum/128;
    sum = sum - out(x);
    x = x + 1;
end
out_fix = fix(out);

%第2层滑动窗口滤波
sum1 = 0;
out1= zeros(row,1);
x = 1;
while(x<=row)
    sum1 = sum1 +out_fix(x);
    out1(x) = sum1/8;
    sum1 = sum1 - out1(x);
    x = x + 1;
end
out_fix1 = fix(out1);





% fig1: 原始数据
figure(1);
plot(time,M)

% 添加标注
title('Raw data');
xlabel('Time'); 
ylabel('Voltage_adc');
grid on;  % 显示网格
legend('data'); 
% 优化坐标范围
xlim([min(time), max(time)]); 
ylim([min(M)*0.99, max(M)*1.01]);



% fig2: 滑动平均的结果
figure(2);  
plot(time, out_fix, 'b--', 'LineWidth', 1.5); % 蓝色虚线（加粗）
hold on;  
plot(time, out_fix1, 'r:', 'LineWidth', 1.5);  % 红色点线（加粗）

% 添加标注
title('Filtering');
xlabel('Time'); 
ylabel('Data');
grid on;  % 显示网格
legend('SlidingWindowAvg out\_fix', 'SlidingWindowAvg out\_fix1'); 
% 优化坐标范围
xlim([min(time), max(time)]); 
ylim([min([out_fix; out_fix1])*0.9, max([out_fix; out_fix1])*1.1]);




% fig3: 原始数据 + 滤波结果
figure(3);
plot(time,M)
ylim([850,865]); % 限定范围，方便显示
hold on
plot(time,out_fix1,'r', 'LineWidth', 1.5);  % 红色实线（加粗）

% 添加标注
title('Comparison of Outputs');
xlabel('Time'); 
ylabel('Data');
grid on;  % 显示网格
legend('Original out', 'SlidingWindowAvg out'); 
% 优化坐标范围
xlim([min(time), max(time)]); 
ylim([min(M)*0.99, max(M)*1.01]);


