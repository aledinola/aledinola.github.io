%% MATLAB CODE FOR CLASS 2
%% SIMPLE STOCHASTIC GROWTH MODEL %%%%%%%%%%%%%%%%%%%%%%%%%
% written by Alessandro Di Nola, October 3, 2011

% Housekeeping
clear, clc

%% Set parameter values

beta= 0.95;      	   %    Time discount factor
sigma=3.0;      	   %    Inverse of intertemporal elasticity of consumption
%

delta=0.1;        	%    Depreciation rate of capital
alpha=0.35;    	   %    Output elasticity of capital stock
%tauc=0.12;      	   %    Consumption tax rate
%tauy=0.2;          	%    Income tax rate
rho=0.95;         	%    Autoregressive parameter for the technology shock
sigma_e=0.01;	      %    Standard deviation for innovation in technology autoregressive process·



%% Compute steady state

lambda = 1/beta-1+delta; % notation clutter
z_bar = 1; % technology ss
k_bar = (alpha*z_bar/lambda)^(1/(1-alpha)); % capital ss
y_bar = z_bar*k_bar^alpha; % output ss
c_bar = y_bar-delta*k_bar;  % consumption ss

%% Here you can choose which method (either 'Blanchard_Kahn' or 'Uhlig') you prefer

solution_method = 'Blanchard_Kahn'

switch solution_method
    case 'Blanchard_Kahn'

        %% BLANCHARD-KAHN

        % The Blanchard-Kahn method is used to compute a numerical solution to the discrete-time
        % version of the Cass-Koopmans economy subject
        % to productivity shocks. A single realization is obtained and graphs for the simulated series
        % for the main variables in the model are displayed.

        %% Compute matrices A,B,C,D and F

        A = [lambda*(1-alpha) 1/beta*sigma
            1                    0];

        B = [0 1/beta*sigma
            1/beta -c_bar/k_bar];

        C = [lambda*rho
            lambda*1/alpha];


        D = inv(A)*B;

        F = inv(A)*C;

        % Eigenvalue-eigenvetor decomposition
        [kvec, keig] = eig(D); % keig is diagonal matrix with two eigenvalues on main diagonal
        mu = diag(keig);
        tol = 1e-8;

        if any(~isfinite(mu))
            error('Nonfinite eigenvalues!');
        end

        if any(abs(abs(mu) - 1) <= tol)
            error('An eigenvalue is on or too close to the unit circle!');
        end

        % Given our calibration, stable=2 and unstable=1
        stable   = find(abs(mu) < 1 - tol);
        unstable = find(abs(mu) > 1 + tol);

        if isempty(stable)
            error('No stable root: no unique stable solution.');
        elseif numel(stable) == 2
            error('Two stable roots: indeterminacy.');
        end

        % Keep eigenvalues and eigenvectors in matching order:
        % stable first, unstable second
        kord = [stable; unstable]; % in our example, kord = [2;1]
        kvec2 = kvec(:, kord);
        LAMBDA = diag(mu(kord));
        GAMMA_INV = kvec2 \ eye(2);
        % Check that D=GAMMA*LAMBDA*GAMMA^(-1)!!

        %% Solution of log-linear system in state space form
        mu1 = LAMBDA(1,1);
        mu2 = LAMBDA(2,2);
        u1 = GAMMA_INV(1,1);
        u2 = GAMMA_INV(2,1);
        v1 = GAMMA_INV(1,2);
        v2 = GAMMA_INV(2,2);

        Q = GAMMA_INV*F;

        Q1 = Q(1);
        Q2 = Q(2);

        % The state space form is:

        % s(t+1)=bigP*s(t)+bigW*e(t+1)
        % c(t)=bigU*s(t)
        % where bigP = [mu1 G; 0 rho] and bigW = [0;1]

        stuff = (rho-mu1)/(rho-mu2)*Q2*v1/v2;
        G=(Q1-(stuff))/(u1-v1*u2/v2);

        disp('The state space representation is:')

        bigP = [mu1 G
            0  rho]

        bigW = [0;1]

        bigU = [-u2/v2 (Q2/v2)/(rho-mu2)]

        %% UHLIG'S UNDETERMINED COEFFICIENTS

        % Uhlig's undetermined coefficients method is used to compute a numerical solution to the discrete-time
        % version of the Cass-Koopmans economy subject
        % to productivity shocks. A single realization is obtained and graphs for the simulated series
        % for the main variables in the model are displayed.

    case 'Uhlig'


        %% Compute coefficients of log-linear form

        alpha1 = c_bar/k_bar;
        alpha2 = 1;
        alpha3 = -1/beta;
        alpha4 = -1/alpha*(1/beta-1+delta);
        beta1 = sigma;
        beta2 = -sigma;
        beta3 = (1-(1-delta)*beta)*rho;
        beta4 = -(1-(1-delta)*beta)*(1-alpha);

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

        disp('The state space representation is:')

        bigP = [eta_kk  eta_kz
            0          rho]

        bigW = [0;1]

        bigU = [eta_ck  eta_cz]


    otherwise

        error('Unknown solution method')

end

disp('Press any key to continue')
pause



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Generate a sample realization for the time series

nobs = 100;

e_ps = randn(nobs,1)*sigma_e;

s = zeros(2,nobs);

for t=1:nobs-1
    s(:,t+1)=bigP*s(:,t)+bigW*e_ps(t+1);
end

c = zeros(1,nobs);

for t=1:nobs
    c(t)=bigU*s(:,t);
end

% simulated series for capital is first row
% of matrix s; technology is second row of
% matrix s.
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
plot(s(1,:))
title('capital','fontweight','bold','fontsize',12)
xlabel('periods')


subplot(2,2,2)
plot(s(2,:))
title('technology','fontweight','bold','fontsize',12)
xlabel('periods')

subplot(2,2,3)
plot(c)
title('consumption','fontweight','bold','fontsize',12)
xlabel('periods')

subplot(2,2,4)
plot(y_hat)
title('output','fontweight','bold','fontsize',12)
xlabel('periods')
