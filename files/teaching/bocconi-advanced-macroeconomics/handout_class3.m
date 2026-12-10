%**************************************************************************
%                   Bocconi University - Master of Science
%                   Course: Advanced Macroeconomics
%                   Lecturers: Francesco Giavazzi and Luca Sala
%                   Teaching Assistant: Alessandro Di Nola
%                   Code written by A. Di Nola on October 2011
%                   update: January 2015
%
%                   Use of this program in any fee-based program requires
%                   explicit permission (aledinola13@gmail.com)
%**************************************************************************

%% MATLAB CODE FOR CLASS 3
% In this program we solve a simple RBC model, using
% the Blanchard-Kahn method. See Handout Class 3 for the notation used

%% Housekeeping
clear;clc;close all

%% Set parameter values

beta    = 0.99;
gamma   = 0.0045;
eta     = 1.0039;
theta   = 0.2342;
zss     = 6.0952;
delta   = 0.025;
rho     = 0.9583;
sigma_e = 0.00025;

%% Steady-state

beta_tilde = beta/eta;
rss        = 1/beta_tilde-1+delta;
hss        = ((1-theta)/gamma)*(1-(theta/rss)*(eta-1+delta));
yss        = (zss*(theta/rss)^theta)^(1/(1-theta))*hss;
css        = (1+(theta/rss)*(1-delta-eta))*yss;
kss        = (theta/rss)*yss;
wss        = gamma*css;

lambda     = eta-1+delta; % notation clutter

% Check steady-state (these numbers should be zero)

disp('Check steady state (these numbers should be zero)')
disp([css^(-1)-beta_tilde*css^(-1)*(rss+1-delta)
      gamma-(wss/css)
      css+eta*kss-yss-(1-delta)*kss
      (1-theta)*(yss/hss)-wss
      theta*(yss/kss)-rss
      yss-zss*kss^theta*hss^(1-theta)]);


%% Blanchard-Kahn solution method
%Step 1: system in the matrix form, see equations (41) and (42)

% Dynamic Block (equation 41):      
D = [0                      1;
    eta*kss/yss             0];

F = zeros(2,4);
F(1,2)=-beta*rss;

G = [0                         1;
    (1-delta)*kss/yss   -css/yss];

H = zeros(2,4);
H(2,1) = 1;

% Static block (equation 42):

A = [0    0    1     0;
     1    -1   0     0;
     1    0    -1    -1;
     1    0    0   theta-1];
 
B = [0 1;
    1  0;
    0  0;
    theta 0];

C = zeros(4,1);
C(4,1)=1;
 

%Step 2: system in the Blanchard-Kahn form, se equation (45)
K = (D+F*(A\B))\(G+H*(A\B));           % = inv(D+F*inv(A)*B)*(G+H*inv(A)*B)
L = (D+F*(A\B))\(H*(A\C)-F*(A\C)*rho); % = inv(D+F*inv(A)*B)*(H*inv(A)*C-F*inv(A)*C*rho)

%Step 3: Jordan decomposition
V      = [K L; zeros(1,size(K,2)) rho]; %defined in equation (46) 
[M,bigL]  = eig(V);         %computes the Jordan decomposition V = M*bigL*inv(M),
M = inv(M); % M(i,j) element of inv(M)                         

%Step 4: computing the policy function coefficients
%Note: here the code relies on the assumption that the restriction
%providing the policy function comes from the first equation
eta_ck   = -M(1,1)/M(1,2);
eta_cz   = -M(1,3)/M(1,2);  % see equation (47)  
    

eta_kk   = V(1,1)+eta_ck*V(1,2); 
eta_kz   = V(1,3)+eta_cz*V(1,2); 

%Step 5: Form state-space representation
% s(t+1) = P*s(t)+W*e(t+1)
% f(t) = U*s(t), where s(t)=[k(t) z(t)]' and f(t)=[y(t) r(t) w(t) h(t) c(t)]'

bigPI = [eta_kk  eta_kz
          0        rho];
      
bigW = [0 1]';

bigU = [inv(A)*B*[1 eta_ck]'       inv(A)*B*[0  eta_cz]'+inv(A)*C
          eta_ck                          eta_cz                  ];
      
      
disp('The state space form matrices are:')

bigPI
bigW
bigU

disp('Press any key to continue')
pause

%% Impulse responses to a technology shock (Exercise 1)
nobs = 100;

e_ps = zeros(nobs,1);
e_ps(2)=sigma_e;

s = zeros(2,nobs);

for t=1:nobs-1
    s(:,t+1)=bigPI*s(:,t)+bigW*e_ps(t+1);
end

f = zeros(5,nobs);

for t=1:nobs
    f(:,t)=bigU*s(:,t);
end

% IRF for capital is first row
% of matrix s; technology is second row of 
% matrix s.


subplot(2,2,1)
plot(s(1,:))
title('capital','fontweight','bold','fontsize',12)
xlabel('periods')


subplot(2,2,2)
plot(s(2,:))
title('technology','fontweight','bold','fontsize',12)
xlabel('periods')

% c is last row of f
subplot(2,2,3)
plot(f(5,:))
title('consumption','fontweight','bold','fontsize',12)
xlabel('periods')

subplot(2,2,4)
plot(f(1,:))
title('output','fontweight','bold','fontsize',12)
xlabel('periods')

figure

%% Impulse responses to a deviation of capital from steady state (Exercise 2)

nobs = 100;

e_ps = zeros(nobs,1);


s = zeros(2,nobs);
s(1,1)=0.01;

for t=1:nobs-1
    s(:,t+1)=bigPI*s(:,t)+bigW*e_ps(t+1);
end

f = zeros(5,nobs);

for t=1:nobs
    f(:,t)=bigU*s(:,t);
end

% IRF for capital is first row
% of matrix s; technology is second row of 
% matrix s.


subplot(2,2,1)
plot(s(1,:))
title('capital','fontweight','bold','fontsize',12)
xlabel('periods')


subplot(2,2,2)
plot(s(2,:))
title('technology','fontweight','bold','fontsize',12)
xlabel('periods')

% c is last row of f
subplot(2,2,3)
plot(f(5,:))
title('consumption','fontweight','bold','fontsize',12)
xlabel('periods')

subplot(2,2,4)
plot(f(1,:))
title('output','fontweight','bold','fontsize',12)
xlabel('periods')



