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
    out(x) = sum/32;
    sum = sum - out(x);
    x = x + 1;
end
out_fix = out;


%第2层滑动窗口滤波
sum1 = 0;
out1= zeros(row,1);
x = 1;
while(x<=row)
    sum1 = sum1 +out_fix(x);
    out1(x) = sum1/4;
    sum1 = sum1 - out1(x);
    x = x + 1;
end
out_fix1 = out1;

out1 = out_fix1;


%第3层：IIR低通滤波器-巴特沃斯

Fs = 20000; % 采样频率20kHz

% t = 0:1/Fs:1; 
t = time./Fs;


N=0; % 阶数，初始化为0，后续会赋值
Fp = 5; % 通带截止频率为50Hz
Fc = 500; % 阻带截止频率为100Hz
Rp = 1; % 通带波纹最大衰减为1dB
Rs = 100; % 阻带衰减为60dB

% 3.0 计算最小滤波器的阶数
na=sqrt(10^(0.1*Rp)-1);
ea=sqrt(10^(0.1*Rs)-1);
N=ceil(log10(ea/na)/log10(Fc/Fp));


% 3.1 巴特沃斯滤波器
Wn=Fp*2/Fs; % 截止频率，以归一化单位表示（使奈奎斯特频率为 1 Hz）。因此不是Fp，而是Fp*(Fs/2)
[Bb, Ba]=butter(N, Wn, 'low'); % 调用MATLAB函数快速设计滤波器（'low'指的是低通）。返回值：滤波器传递函数的分子系数和分母系数
[BH, BW]=freqz(Bb,Ba); % 绘制频率响应曲线（根据传递函数，Bb为传函分子系数，Ba为传函分母系数）
Bf=filter(Bb,Ba,out1); % 对信号out1进行低通滤波，得到滤波后的信号Bf


% 向上取整转换为整数
BfCeil = int32(ceil(Bf));  % 结果存储为32位整数
% 向下取整转换为整数
BfFloor = int32(floor(Bf));
% 四舍五入转换为整数
BfRound = int32(round(Bf));




% fig3: 原始数据 + 滤波结果
figure(1);
plot(time,M)
ylim([850,865]); % 限定范围，方便显示
hold on
plot(time,out1,'r', 'LineWidth', 1.5);  % 红色实线（加粗）
hold on
plot(time,BfCeil,'y', 'LineWidth', 1.5); 
hold on
plot(time,BfFloor,'c', 'LineWidth', 1.5);
hold on
plot(time,BfRound,'m', 'LineWidth', 1.5);



% 添加标注
title('Comparison of Outputs');
xlabel('Time'); 
ylabel('Data');
grid on;  % 显示网格
legend('Original out', 'SlidingWindowAvg out', '滤波后向上取整', '滤波后向下取整', '滤波后四舍五入'); 
% 优化坐标范围
xlim([min(time), max(time)]); 
ylim([min(M)*0.99, max(M)*1.01]);





figure(2);

subplot(3,1,1);
plot(time,M)
ylim([850,865]); % 限定范围，方便显示
hold on
plot(time,out1,'r', 'LineWidth', 1.5);  % 红色实线（加粗）
hold on
plot(time,BfCeil,'c', 'LineWidth', 1.5); 
% 添加标注
title('Comparison of Outputs');
xlabel('Time'); 
ylabel('Data');
grid on;  % 显示网格
legend('Original out', 'SlidingWindowAvg out', 'IIR滤波后向上取整'); 
% 优化坐标范围
xlim([min(time), max(time)]); 
ylim([min(M)*0.99, max(M)*1.01]);


subplot(3,1,2);
plot(time,M)
ylim([850,865]); % 限定范围，方便显示
hold on
plot(time,out1,'r', 'LineWidth', 1.5);  % 红色实线（加粗）
hold on
plot(time,BfFloor,'c', 'LineWidth', 1.5); 
% 添加标注
title('Comparison of Outputs');
xlabel('Time'); 
ylabel('Data');
grid on;  % 显示网格
legend('Original out', 'SlidingWindowAvg out', 'IIR滤波后向下取整'); 
% 优化坐标范围
xlim([min(time), max(time)]); 
ylim([min(M)*0.99, max(M)*1.01]);



subplot(3,1,3);
plot(time,M)
ylim([850,865]); % 限定范围，方便显示
hold on
plot(time,out1,'r', 'LineWidth', 1.5);  % 红色实线（加粗）
hold on
plot(time,BfRound,'c', 'LineWidth', 1.5); 
% 添加标注
title('Comparison of Outputs');
xlabel('Time'); 
ylabel('Data');
grid on;  % 显示网格
legend('Original out', 'SlidingWindowAvg out', 'IIR滤波后四舍五入'); 
% 优化坐标范围
xlim([min(time), max(time)]); 
ylim([min(M)*0.99, max(M)*1.01]);

















