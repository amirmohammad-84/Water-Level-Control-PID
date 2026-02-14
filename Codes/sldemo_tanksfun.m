clc;
clear;
close all;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%                 FIGURE 1 : DATAPATH                 %%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

figure('Color','w','Position',[100 100 1300 750]);
axis off; hold on;

title('CORDIC Datapath Architecture (Q2.14 , 12 Iterations)',...
    'FontSize',16,'FontWeight','bold');

%% === Registers ===
rectangle('Position',[1 6 3 1.2],'LineWidth',2);
text(2.5,6.6,'X Register','HorizontalAlignment','center','FontWeight','bold');

rectangle('Position',[1 4 3 1.2],'LineWidth',2);
text(2.5,4.6,'Y Register','HorizontalAlignment','center','FontWeight','bold');

rectangle('Position',[1 2 3 1.2],'LineWidth',2);
text(2.5,2.6,'Z Register','HorizontalAlignment','center','FontWeight','bold');

%% === Shifters ===
rectangle('Position',[6 6 3 1.2],'LineWidth',2);
text(7.5,6.6,'Arithmetic Shift (X >> i)','HorizontalAlignment','center');

rectangle('Position',[6 4 3 1.2],'LineWidth',2);
text(7.5,4.6,'Arithmetic Shift (Y >> i)','HorizontalAlignment','center');

%% === atan ROM ===
rectangle('Position',[6 2 3 1.2],'LineWidth',2);
text(7.5,2.6,'atan ROM','HorizontalAlignment','center');
text(7.5,2.2,'atan(2^-i)','HorizontalAlignment','center');

%% === Add/Sub Units ===
rectangle('Position',[11 6 3 1.2],'LineWidth',2);
text(12.5,6.6,'X_{i+1} = X - dY','HorizontalAlignment','center');

rectangle('Position',[11 4 3 1.2],'LineWidth',2);
text(12.5,4.6,'Y_{i+1} = Y + dX','HorizontalAlignment','center');

rectangle('Position',[11 2 3 1.2],'LineWidth',2);
text(12.5,2.6,'Z_{i+1} = Z - d atan','HorizontalAlignment','center');

%% === Iteration Counter ===
rectangle('Position',[6 0.7 3 0.8],'LineWidth',2);
text(7.5,1.0,'Iteration Counter (i)','HorizontalAlignment','center');

%% === Connections (Arrows) ===
annotation('arrow',[0.12 0.32],[0.78 0.78],'LineWidth',1.5);
annotation('arrow',[0.12 0.32],[0.58 0.58],'LineWidth',1.5);
annotation('arrow',[0.12 0.32],[0.38 0.38],'LineWidth',1.5);

annotation('arrow',[0.43 0.63],[0.78 0.78],'LineWidth',1.5);
annotation('arrow',[0.43 0.63],[0.58 0.58],'LineWidth',1.5);
annotation('arrow',[0.43 0.63],[0.38 0.38],'LineWidth',1.5);

annotation('arrow',[0.77 0.93],[0.78 0.78],'LineWidth',1.5);
annotation('arrow',[0.77 0.93],[0.58 0.58],'LineWidth',1.5);
annotation('arrow',[0.77 0.93],[0.38 0.38],'LineWidth',1.5);

xlim([0 16]);
ylim([0 9]);


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%                 FIGURE 2 : FSM                      %%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

figure('Color','w','Position',[100 100 1100 600]);
axis off; hold on;

title('CORDIC Controller FSM (Moore Machine)',...
    'FontSize',16,'FontWeight','bold');

theta = linspace(0,2*pi,200);

%% IDLE
cx=2; cy=4;
plot(cx+1.2*cos(theta),cy+1.2*sin(theta),'k','LineWidth',2);
text(cx,cy,'IDLE','HorizontalAlignment','center',...
    'FontSize',14,'FontWeight','bold');
text(cx,cy-1.7,'load=1','HorizontalAlignment','center');

%% RUN
cx=6; cy=4;
plot(cx+1.2*cos(theta),cy+1.2*sin(theta),'k','LineWidth',2);
text(cx,cy,'RUN','HorizontalAlignment','center',...
    'FontSize',14,'FontWeight','bold');
text(cx,cy-1.5,'load=0','HorizontalAlignment','center');
text(cx,cy-1.9,'iter++','HorizontalAlignment','center');

%% DONE
cx=10; cy=4;
plot(cx+1.2*cos(theta),cy+1.2*sin(theta),'k','LineWidth',2);
text(cx,cy,'DONE','HorizontalAlignment','center',...
    'FontSize',14,'FontWeight','bold');
text(cx,cy-1.7,'done=1','HorizontalAlignment','center');

%% Transitions
annotation('arrow',[0.22 0.40],[0.55 0.55],'LineWidth',2);
text(3.5,4.7,'start=1','FontSize',12);

annotation('arrow',[0.58 0.76],[0.55 0.55],'LineWidth',2);
text(7.5,4.7,'iter==11','FontSize',12);

annotation('arrow',[0.82 0.18],[0.48 0.48],'LineWidth',2);
text(6,2.7,'return','FontSize',12);

xlim([0 12]);
ylim([0 7]);
