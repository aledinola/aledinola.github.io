%**************************************************************************
%                   Bocconi University - Master of Science
%                   Course: Advanced Macroeconomics
%                   Lecturers: Francesco Giavazzi and Luca Sala
%                   Teaching Assistant: Alessandro Di Nola
%                   Code written by A. Di Nola on September 2014
%                   update: January 2015
%
%                   Use of this program in any fee-based program requires
%                   explicit permission (aledinola13@gmail.com)
%**************************************************************************

%% Real Business Cycle model based on Hansen (1985), 
% "Indivisible labor and the business cycle", Journal of Monetary
% Economics. Additional reference: Marimon and Scott (2001), 
% "Computational methods for the study of dynamic economies", ch.3.
clear; close all; clc

%% Set parameter values

beta    = 0.99; % discount factor
rho     = 0.95; % AR(1)
theta   = 0.4; % capital share
delta   = 0.025; % depreciation rate
gamma   = 2.5; % s.t. n_ss = 1/3
sigma_e = 0.712;
a_ss    = 1; % normalization

%% Find the steady state
% First way: analytical (solve by hand equations and put here the results)

n_ss_hand = ((1-theta)/gamma)*(1-delta*theta/(1/beta-1+delta))^(-1);
y_ss_hand = (theta/(1/beta-1+delta))^(theta/(1-theta))*a_ss*n_ss_hand;
k_ss_hand = (theta/(1/beta-1+delta))*y_ss_hand;
c_ss_hand = (1-delta*theta/(1/beta-1+delta))*y_ss_hand;
R_ss      = 1/beta;

% Second way: numerical (use fsolve routine)
x0 = [1 1 1 1];
%steady_state(x0,beta,theta,delta,gamma,a_ss)
options = optimoptions('fsolve','Display','none','TolFun',1e-12);
[x,val_eq] = fsolve(@(x) steady_state(x,beta,theta,delta,gamma,a_ss),x0,options);
if max(abs(val_eq)) > 1e-10
    error('The solution you found does not satisfy the steady-state equations')
else
    disp('ok')
end
c_ss = x(1);
k_ss = x(2);
n_ss = x(3);
y_ss = x(4);

% Compare the two methods

difference = [c_ss-c_ss_hand k_ss-k_ss_hand n_ss-n_ss_hand y_ss-y_ss_hand];

if max(abs(difference))>1e-10
    warning('Analytical and numerical results are NOT consistent!')
else
    disp('Analytical and numerical results are consistent!')
end

%% Define intermediate parameters alpha's
% Following ch.3, we rewrite the loglinear system as:
% -k(t)+alpha1*k(t-1)+alpha2*lambda(t)+alpha3*a(t) = 0
% E[-lambda(t)+alpha4*k(t)+alpha5*lambda(t+1)+alpha6*a(t+1)] = 0

alpha1 = (y_ss/k_ss)+1-delta;
alpha2 = (c_ss/k_ss)+((1-theta)/theta)*(y_ss/k_ss);
alpha3 = (y_ss/(theta*k_ss));
alpha4 = 0;
alpha5 = 1+(1-theta)*(y_ss/(R_ss*k_ss));
alpha6 = (y_ss/(R_ss*k_ss));


%% Solve for the undetermined coefficients eta's

% Find eta_kk solving the following quadratic equation:
% alpha5*eta_kk^2-(alpha5*alpha1+1-alpha2*alpha4)*eta_kk+alpha1 = 0

%  ROOTS(C) computes the roots of the polynomial whose coefficients
%  are the elements of the vector C. If C has N+1 components,
%  the polynomial is C(1)*X^N + ... + C(N)*X + C(N+1).

eta_kk = 0.8:0.01:1.3;
quadr  = alpha5*eta_kk.^2 -(alpha5*alpha1+1-alpha2*alpha4).*eta_kk+alpha1;

figure(1)
plot(eta_kk,quadr,'linewidth',2)
title('Quadratic Equation for \eta_{kk}','fontweight','bold','fontsize',12)
grid on
hline  = refline([0 0]);
set(hline,'Color','r')
xlabel('\eta_{kk}','fontweight','bold','fontsize',12)
ylabel('p(\eta_{kk})','fontweight','bold','fontsize',12)
print('quadratic_equation_rbc','-dpdf','-fillpage')
print('quadratic_equation_rbc','-dpng')
print('quadratic_equation_rbc','-depsc')
% disp('Hit any key when ready')
% pause

a = 1;
b = -(alpha1-((alpha2*alpha4)/alpha5)+(1/alpha5));
c = alpha1/alpha5;
eig = roots([a b c]);

if abs(eig(1))<1 && abs(eig(2))<1
    error('Indeterminacy: both roots are less than one!')
elseif abs(eig(1))>1 && abs(eig(2))>1
    error('There are no stable roots!')
elseif abs(eig(1))<1
    eta_kk = eig(1);
elseif abs(eig(2))<1
    eta_kk = eig(2);
end
disp('The system is saddle-path stable')
disp('Stable Root of quadratic equation:')
disp(eta_kk)

% Other coefficients useful for state-space solution:
eta_lk = (eta_kk-alpha1)/alpha2;
eta_la = (alpha3*alpha4+alpha5*alpha3*eta_lk+alpha6*rho)/(1-alpha4*alpha2-alpha5*alpha2*eta_lk-alpha5*rho);
eta_ka = alpha2*eta_la+alpha3;


%% Impulse Responses
I_ss = delta*k_ss;
T = 60; %  quarters
metodo = 'metodo1'; % 
switch metodo
    case 'metodo1'
        a      = zeros(T,1);
        k      = zeros(T,1);
        lambda = zeros(T,1);
        c      = zeros(T,1);
        I      = zeros(T,1);
        y      = zeros(T,1);
        n      = zeros(T,1);
        R      = zeros(T,1);
        
        for t=2:T
            a(t) = rho^(t-1); % also a(t)=rho*a(t-1)+e(t)
            k(t) = eta_kk*k(t-1)+eta_ka*a(t);
            lambda(t) = eta_lk*k(t-1)+eta_la*a(t);
            c(t) = -lambda(t);
            I(t) = (k_ss/I_ss)*k(t)-(1-delta)*(k_ss/I_ss)*k(t-1);
            y(t) = (1/theta)*a(t)+k(t-1)+((1-theta)/theta)*lambda(t);
            n(t) = lambda(t)+y(t);
            R(t) = theta*(y_ss/(R_ss*k_ss))*(y(t)-k(t-1));
        end
        TT = 1:1:(T-1);
        
        c = c(2:end);
        I = I(2:end);
        y = y(2:end);
        n = n(2:end);
        R = R(2:end);
        
        figure(2)
        plot(1:1:T,k,'*-',TT,c,'o-',TT,I,'--',TT,y,TT,n,'linewidth',2)
        hline = refline([0 0]);
        set(hline,'Color','r')
        legend('k','c','Inv','y','n')
        title('IRFs to a Technology Shock','fontweight','bold','fontsize',12)
        xlabel('Quarters','fontweight','bold','fontsize',12)
        ylabel('Percentage Deviation from Ss','fontweight','bold','fontsize',12)
        grid on
        print('irf_all','-depsc')
        
        figure(3)
        subplot(3,2,1)
        plot(1:1:T,k,'linewidth',2)
        hline = refline([0 0]);
        set(hline,'Color','r')
        title('IRF of Capital','fontweight','bold','fontsize',12)
        grid on
        subplot(3,2,2)
        plot(TT,c,'linewidth',2)
        hline = refline([0 0]);
        set(hline,'Color','r')
        title('IRF of Consumption','fontweight','bold','fontsize',12)
        grid on
        subplot(3,2,3)
        plot(TT,I,'linewidth',2)
        hline = refline([0 0]);
        set(hline,'Color','r')
        title('IRF of Investment','fontweight','bold','fontsize',12)
        grid on
        subplot(3,2,4)
        plot(TT,y,'linewidth',2)
        hline = refline([0 0]);
        set(hline,'Color','r')
        title('IRF of Output','fontweight','bold','fontsize',12)
        grid on
        subplot(3,2,5)
        plot(TT,n,'linewidth',2)
        hline = refline([0 0]);
        set(hline,'Color','r')
        title('IRF of Labor(Hours worked)','fontweight','bold','fontsize',12)
        grid on
        subplot(3,2,6)
        plot(TT,R,'linewidth',2)
        hline = refline([0 0]);
        set(hline,'Color','r')
        title('IRF of Interest Rate','fontweight','bold','fontsize',12)
        grid on
        
        print('irf_panel','-depsc')
        
    case 'metodo2'
        % Alternatively, we can write down the policy functions in state-space
        % form:
        % s(t+1) = PI*s(t)+W*e(t+1), where s(t)=[k(t-1) a(t)]'
        % f(t) = U*s(t), where f = [c(t),y(t),n(t),R(t)]'
        
        PI = [eta_kk eta_ka
            0  rho];
        
        W = [0 1]';
        %%%%%%%%%%% FOR YOU TO DO %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
        % Write here matrix U
        %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
        s = zeros(2,T+1);
        e = zeros(T+1,1);
        e(2) = 1;
        for t=1:T
            s(:,t+1) = PI*s(:,t)+W*e(t+1); % col iter, row var
            %f(t) = U*s(t);
        end
        
        
        plot(s(1,:))
        hold on
        plot(s(2,:))
end

%% Business Cycle Statistics

% FOR YOU TO DO

%% Subfunctions

function F = steady_state(x,beta,theta,delta,gamma,a_ss)

c = x(1);
k = x(2);
n = x(3);
y = x(4);

F = [gamma-(1/c)*(1-theta)*(y/n);
    c-y+delta*k;
    y-a_ss*k^theta*n^(1-theta);
    (1/beta)-theta*(y/k)-1+delta];

end %end function
