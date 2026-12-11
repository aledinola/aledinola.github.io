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

%% MATLAB CODE FOR CLASS 2
%% SIMPLE STOCHASTIC GROWTH MODEL with inelastic labor supply
% For a description of the model equations, please see Handout 2
% (Alessandro Di Nola)

% Housekeeping
clear;clc;close all
disp('Solving the stochastic growth model with inelastic labor supply')
disp('code written by A.Di Nola')
fprintf('\n')

%% Set parameter values

A       = 1.0;   %    Tecnological parameter 
beta    = 0.95;  %    Time discount factor
sigma   = 3.0;   %    Inverse of intertemporal elasticity of consumption
delta   = 0.1;   %    Depreciation rate of capital
alpha   = 0.35;  %    Output elasticity of capital stock
rho     = 0.95;  %    Autoregressive parameter for the technology shock
sigma_e = 0.01;	 %    Standard deviation for innovation in technology autoregressive process

%% Compute steady state

z_bar  = 1; % technology ss
lambda = 1/beta-1+delta; % notation clutter
k_bar  = (alpha*beta/lambda)^(1/(1-alpha)); % capital ss
c_bar  = k_bar^alpha-delta*k_bar;  % consumption ss
y_bar  = z_bar*k_bar^alpha; % output ss

%% Here you can choose which method (either 'Blanchard_Kahn' or 'Uhlig') you prefer

%solution_method = 'Blanchard_Kahn';
solution_method = 'Uhlig';

disp('Solution method:')
disp(solution_method)
switch solution_method
    case 'Blanchard_Kahn'
        
    [bigP, bigW, bigU] = blanchard_kahn(lambda,alpha,beta,sigma,rho,c_bar,k_bar);
    
    disp('The state space representation is:')
    
    disp(bigP)
    disp(bigW)
    disp(bigU)
    
    case 'Uhlig'

    [bigP, bigW, bigU] = uhlig(alpha,beta,sigma,rho,c_bar,k_bar,delta);
    disp('The state space representation is:')
    
    disp(bigP)
    disp(bigW)
    disp(bigU)

end

% Exercise: check that both solution methods delivers exactly the same
% state space representation

%% Stochastic simulation

% Generate a sample realization for the time series

nobs = 100;
e_ps = randn(nobs,1)*sigma_e;
s    = zeros(2,nobs);

for t=1:nobs-1
    s(:,t+1)=bigP*s(:,t)+bigW*e_ps(t+1);
end

c = zeros(1,nobs);

for t=1:nobs
    c(t)=bigU*s(:,t);
end

% Simulated series for capital is first row of matrix s; technology is 
% second row of matrix s.
% I also want to plot a time series for output. First I generate it using
% a log-linear production function y_hat = z_hat+alpha*k_hat

y = zeros(1,nobs);

% for i=1:nobs
%     y(i)=s(2,i)+alpha*s(1,i);
% end

% use true nonlinear equation  y(t) = z(t)*k(t)^alpha

k = k_bar*exp(s(1,:)); % capital in levels
z = z_bar*exp(s(2,:)); % technology in levels

for i=1:nobs
    y(i)=z(i)*k(i)^alpha;
end
% Now I have to retransform capital in percentage deviation from ss
% 
% y_trend = hpfilter( y , 1600  )
% y_cycle =  y-y_trend;
%  std(y_cycle)
y_hat = log(y/y_bar);

subplot(2,2,1)
plot(s(1,:),'linewidth',2)
title('capital','fontweight','bold','fontsize',12)
xlabel('periods')


subplot(2,2,2)
plot(s(2,:),'linewidth',2)
title('technology','fontweight','bold','fontsize',12)
xlabel('periods')

subplot(2,2,3)
plot(c,'linewidth',2)
title('consumption','fontweight','bold','fontsize',12)
xlabel('periods')

subplot(2,2,4)
plot(y_hat,'linewidth',2)
title('output','fontweight','bold','fontsize',12)
xlabel('periods')


function [bigP, bigW, bigU] = blanchard_kahn(lambda,alpha,beta,sigma,rho,c_bar,k_bar)

%% BLANCHARD-KAHN

% The Blanchard-Kahn method is used to compute a numerical solution to the 
% discrete-time version of the Cass-Koopmans economy subject to productivity 
% shocks. A single realization is obtained and graphs for the simulated series 
% for the main variables in the model are displayed.

%% Compute matrices A,B,C,D and F


A = [lambda*(1-alpha) 1/beta*sigma
    1                    0];

B = [0 1/beta*sigma
    1/beta -c_bar/k_bar];

C = [lambda*rho
    lambda*1/alpha];


D = A\B; % this is inv(A)*B

F = A\C;

% Eigenvalue-eigenvetor decomposition

[kvec,keig]=eig(D); % keig is diagonal matrix with eig of D 
                    % kvec is the matrix with associated eigenvectors
[keig2, kord]=sort(diag(keig)); % keig2 is vector of eig in ascending order
                                % kord is index vector
if keig2(1)>1 % both roots are greater than one
    error('Error: no solutions')
end
if keig2(2)<1 % both roots are smaller than one
    error('Error: multiple solutions')
end

kvec2     = kvec(:,kord); % order eigenvector matrix
LAMBDA    = diag(keig2);
GAMMA_INV = inv(kvec2);
% Check that D=GAMMA*LAMBDA*GAMMA^(-1)!!

%% Solution of log-linear system in state space form
mu1 = LAMBDA(1,1);
mu2 = LAMBDA(2,2);
u1  = GAMMA_INV(1,1);
u2  = GAMMA_INV(2,1);
v1  = GAMMA_INV(1,2);
v2  = GAMMA_INV(2,2);

Q   = GAMMA_INV*F;

Q1 = Q(1);
Q2 = Q(2);

%-------------------------------------------------------------------------%
% The state space form is:
% s(t+1)= bigP*s(t)+bigW*e(t+1)
% c(t)  = bigU*s(t)
% where bigP = [mu1 G; 0 rho] and bigW = [0;1]
%-------------------------------------------------------------------------%
stuff = (rho-mu1)/(rho-mu2)*Q2*v1/v2;
G     =( Q1-(stuff))/(u1-v1*u2/v2);



bigP = [mu1 G
        0  rho];
    
bigW = [0;1];

bigU = [-u2/v2 (Q2/v2)/(rho-mu2)];

end


function [bigP, bigW, bigU] = uhlig(alpha,beta,sigma,rho,c_bar,k_bar,delta)
%% UHLIG'S UNDETERMINED COEFFICIENTS
% Uhlig's undetermined coefficients method is used to compute a numerical solution to the discrete-time 
% version of the Cass-Koopmans economy subject 
% to productivity shocks. A single realization is obtained and graphs for the simulated series 
% for the main variables in the model are displayed.
%% Compute coefficients of log-linear form

alpha1 = c_bar/k_bar;
alpha2 = 1;
alpha3 = -1/beta;
alpha4 = -1/alpha*(1/beta-1+delta);
beta1  = sigma;
beta2  = -sigma;
beta3  = (1-(1-delta)*beta)*rho;
beta4  = -(1-(1-delta)*beta)*(1-alpha);

%% Solve quadratic equation for eta_kk and find other undet parameters

% The quadratic equation is:
% 0=a*eta_kk^2+b*eta_kk+c
% high-school formula is:
% eta_kk = (-b+sqrt(b^2-4ac))/2a
% eta_kk = (-b-sqrt(b^2-4ac))/2a

a = beta2*alpha2;
b = beta1*alpha2+beta2*alpha3-beta4*alpha1;
c = beta1*alpha3;

eta_kk1 = (-b+sqrt(b^2-4*a*c))/(2*a);
eta_kk2 = (-b-sqrt(b^2-4*a*c))/(2*a);

% choose stable root

if abs(eta_kk1)<1
    eta_kk=eta_kk1;
else
    eta_kk=eta_kk2;
end

eta_ck = -(alpha2*eta_kk+alpha3)/alpha1;
eta_kz = -((beta1+rho*beta2)*alpha4-alpha1*beta3)/(beta1*alpha2-beta2*(alpha1*eta_ck-alpha2*rho)-beta4*alpha1);
eta_cz = -(alpha2*eta_kz+alpha4)/alpha1;

% Put the solution in state space form:

bigP = [eta_kk  eta_kz
        0          rho];
    
bigW = [0;1];

bigU = [eta_ck  eta_cz];


end

