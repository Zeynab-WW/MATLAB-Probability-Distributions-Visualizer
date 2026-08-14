classdef ProbDist_exported < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                       matlab.ui.Figure
        DistributionPlotPanel          matlab.ui.container.Panel
        CumulativeDistributionFunctionCDFLabel  matlab.ui.control.Label
        Slider3                        matlab.ui.control.Slider
        UIAxes2                        matlab.ui.control.UIAxes
        DescriptionPanel               matlab.ui.container.Panel
        Label                          matlab.ui.control.Label
        UIAxes                         matlab.ui.control.UIAxes
        ParametersPanel                matlab.ui.container.Panel
        Label2                         matlab.ui.control.Label
        Label1                         matlab.ui.control.Label
        Slider1                        matlab.ui.control.Slider
        Slider2                        matlab.ui.control.Slider
        selectadistributionDropDown    matlab.ui.control.DropDown
        selectadistributionDropDownLabel  matlab.ui.control.Label
        classesofprobabilitydistributionsDropDown  matlab.ui.control.DropDown
        classesofprobabilitydistributionsDropDownLabel  matlab.ui.control.Label
        ProbabilityDistributionsLabel  matlab.ui.control.Label
    end

    
    methods (Access = private)
        
        function updateParameterUI(app)
            app.ParametersPanel.Enable="on";
            app.ParametersPanel.Visible="on";
            app.DescriptionPanel.Visible="on";
            app.DescriptionPanel.Enable="on";
            selectedDist= app.selectadistributionDropDown.Value;

            switch selectedDist
                case 'Normal'
                    % mean
                    app.Label1.Text="\mu";
                    app.Slider1.Limits=[-10,10];
                    app.Slider1.Value=0;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    % variance
                    app.Label2.Text="\sigma";
                    app.Slider2.Limits=[0.01,5];
                    app.Slider2.Value=1;
                    app.Label2.Visible='on';
                    app.Slider2.Visible='on';
                    % description
                    app.Label.Text="The normal (or Gaussian) distribution has a bell-shaped density function and is used in the sciences to represent real-valued random variables that are assumed to be additively produced by many small effects. For example the normal distribution is used to model people's height, since height can be assumed to be the result of many small genetic and evironmental factors.";
                    title(app.UIAxes, ['$f(x) = \frac{1}{\sigma\sqrt{2\pi}} e^{-\frac{1}{2}\left(\frac{x-\mu}{\sigma}\right)^2}$'],'Interpreter', 'latex', 'FontSize', 18,'Color','b','FontWeight','bold');

                case 'Uniform'
                    % a
                    app.Label1.Text="a";
                    app.Slider1.Limits=[-10,0];
                    app.Slider1.Value=-5;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    % b
                    app.Label2.Text="b";
                    app.Slider2.Limits=[0,10];
                    app.Slider2.Value=5;
                    app.Label2.Visible='on';
                    app.Slider2.Visible='on';
                    % description
                    app.Label.Text="The uniform distribution is a continuous distribution such that all intervals of equal length on the distribution's support have equal probability. For example, this distribution might be used to model people's full birth dates, where it is assumed that all times in the calendar year are equally likely.";
                    title(app.UIAxes, ['$f(x) = \frac{1}{b - a}$ $\ ,for $ $\ a<x<b$'],'Interpreter', 'latex','FontSize', 18,'Color','b','FontWeight','bold');

                case 'Student T'
                    % k
                    app.Label1.Text="k";
                    app.Slider1.Limits=[1,20];
                    app.Slider1.Value=5;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    % slider2
                    app.Slider2.Visible='off';
                    app.Label2.Visible='off';
                    % description
                    app.Label.Text="Student's t-distribution, or simply the t-distribution, arises when estimating the mean of a normally distributed population in situations where the sample size is small and population standard deviation is unknown.";
                    title(app.UIAxes,['$f(x) = \frac{Z}{\sqrt{U/k}}$ $\  , Z \sim N(0,1) \   , U \sim x_k$'],'Interpreter', 'latex','FontSize', 18,'Color','b','FontWeight','bold');

                case 'Chi Squared'
                    % k
                    app.Label1.Text="k";
                    app.Slider1.Limits=[1,20];
                    app.Slider1.Value=5;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    % slider2
                    app.Slider2.Visible='off';
                    app.Label2.Visible='off';
                    % description
                    app.Label.Text="A chi-squared random variable with k degrees of freedom is the sum of k independent and identically distributed squared standard normal random variables. It is often used in hypothesis testing and in the construction of confidence intervals.";
                    title(app.UIAxes,['$f(x) = \sum _{i=1} ^{k} Z_i^2$ $\  , Z_i \sim N(0,1)$'],'Interpreter', 'latex','FontSize', 18,'Color','b','FontWeight','bold');

                case 'Exponential'
                    % lambda
                    app.Label1.Text="\lambda";
                    app.Slider1.Limits=[1,10];
                    app.Slider1.Value=1;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    % slider2
                    app.Slider2.Visible='off';
                    app.Label2.Visible='off';
                    % description
                    app.Label.Text="The exponential distribution is the continuous analogue of the geometric distribution. It is often used to model waiting times.";
                    title(app.UIAxes,['$f(x) = \begin{cases} \lambda e^{-\lambda x} ,\ if \ x \geq 0 \\0  ,\ \ \ otherwise \end{cases}$'],'Interpreter', 'latex','FontSize', 18,'Color','b','FontWeight','bold');

                case 'F'
                    % d1
                    app.Label1.Text="d_{1}";
                    app.Slider1.Limits=[1,20];
                    app.Slider1.Value=5;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    % d2
                    app.Label2.Text="d_{2}";
                    app.Slider2.Limits=[1,20];
                    app.Slider2.Value=5;
                    app.Label2.Visible='on';
                    app.Slider2.Visible='on';
                    % description
                    app.Label.Text="The F-distribution, also known as the Fisher–Snedecor distribution, arises frequently as the null distribution of a test statistic, most notably in the analysis of variance.";
                    title(app.UIAxes,['$f(x) = \frac{U_1 / d_1}{U_2 / d_2}$ $\  , U_1 \sim x_{d_1} \   , U_2 \sim x_{d_2}$'],'Interpreter', 'latex','FontSize', 18,'Color','b','FontWeight','bold');

                case 'Gamma'
                    % k
                    app.Label1.Text="k";
                    app.Slider1.Limits=[0.01,10];
                    app.Slider1.Value=1;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    % tetha
                    app.Label2.Text="\theta";
                    app.Slider2.Limits=[0.01,10];
                    app.Slider2.Value=1;
                    app.Label2.Visible='on';
                    app.Slider2.Visible='on';
                    % description
                    app.Label.Text="The gamma distribution is a general family of continuous probability distributions. The exponential and chi-squared distributions are special cases of the gamma distribution.";
                    title(app.UIAxes,['$f(x) = \frac{1}{\Gamma (k) \theta ^k} x^{k-1} e^{-\frac{x}{\theta}}$'],'Interpreter', 'latex','FontSize', 18,'Color','b','FontWeight','bold');

                case 'Beta'
                    % alpha
                    app.Label1.Text="\alpha";
                    app.Slider1.Limits=[0.01,5];
                    app.Slider1.Value=1;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    % beta
                    app.Label2.Text="\beta";
                    app.Slider2.Limits=[0.01,5];
                    app.Slider2.Value=1;
                    app.Label2.Visible='on';
                    app.Slider2.Visible='on';
                    % description
                    app.Label.Text="The beta distribution is a general family of continuous probability distributions bound between 0 and 1. The beta distribution is frequently used as a conjugate prior distribution in Bayesian statistics.";
                    title(app.UIAxes,['$f(x) = \frac{\Gamma (\alpha +\beta)x^{\alpha-1}{(1-x)}^{\beta -1}}{\Gamma (\alpha) \Gamma (\beta)}$'],'Interpreter', 'latex','FontSize', 18,'Color','b','FontWeight','bold');

                case 'Bernoulli'
                    % p
                    app.Label1.Text="p";
                    app.Slider1.Limits=[0,1];
                    app.Slider1.Value=0.5;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    app.Label2.Visible='off';
                    app.Slider2.Visible='off';
                    % description
                    app.Label.Text="A Bernoulli random variable takes the value 1 with probability of p and the value 0 with probability of 1−p. It is frequently used to represent binary experiments, such as a coin toss.";
                    title(app.UIAxes,['$f(x;p) = \begin{cases} p ,\ \ \ \ \ if \ x = 1 \\1-p  ,\ \  if \ x=0 \end{cases}$'],'Interpreter', 'latex','FontSize', 18,'Color','b','FontWeight','bold');

                case 'Binomial'
                    % n
                    app.Label1.Text="n";
                    app.Slider1.Limits=[1,20];
                    app.Slider1.Value=5;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    % p
                    app.Label2.Text="p";
                    app.Slider2.Limits=[0,1];
                    app.Slider2.Value=0.5;
                    app.Label2.Visible='on';
                    app.Slider2.Visible='on';
                    % description
                    app.Label.Text="A binomial random variable is the sum of n independent Bernoulli random variables with parameter p. It is frequently used to model the number of successes in a specified number of identical binary experiments, such as the number of heads in five coin tosses.";
                    title(app.UIAxes,['$f(x) = (^n _x)p^x{(1-p)}^{n-x}$'],'Interpreter', 'latex','FontSize', 18,'Color','b','FontWeight','bold');

                case 'Geometric'
                    % p
                    app.Label1.Text="p";
                    app.Slider1.Limits=[0,1];
                    app.Slider1.Value=0.5;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    app.Label2.Visible='off';
                    app.Slider2.Visible='off';
                    % description
                    app.Label.Text="A geometric random variable counts the number of trials that are required to observe a single success, where each trial is independent and has success probability p. For example, this distribution can be used to model the number of times a die must be rolled in order for a six to be observed.";
                    title(app.UIAxes,['$f(x) = {(1-p)}^xp$'],'Interpreter', 'latex','FontSize', 18,'Color','b','FontWeight','bold');

                case 'Poisson'
                    % lambda
                    app.Label1.Text="\lambda";
                    app.Slider1.Limits=[.01,10];
                    app.Slider1.Value=5;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    app.Label2.Visible='off';
                    app.Slider2.Visible='off';
                    % description
                    app.Label.Text="A Poisson random variable counts the number of events occurring in a fixed interval of time or space, given that these events occur with an average rate λ. This distribution has been used to model events such as meteor showers and goals in a soccer match.";
                    title(app.UIAxes, ['$f(x) = \frac{\lambda ^x e^{-\lambda}}{x!}$'],'Interpreter', 'latex','FontSize', 18,'Color','b','FontWeight','bold');

                case 'Negative Binomial'
                    % r
                    app.Label1.Text="r";
                    app.Slider1.Limits=[1,20];
                    app.Slider1.Value=5;
                    app.Label1.Visible='on';
                    app.Slider1.Visible='on';
                    % p
                    app.Label2.Text="p";
                    app.Slider2.Limits=[0,1];
                    app.Slider2.Value=0.5;
                    app.Label2.Visible='on';
                    app.Slider2.Visible='on';
                    % description
                    app.Label.Text="A negative binomial random variable counts the number of successes in a sequence of independent Bernoulli trials with parameter p before r failures occur. For example, this distribution could be used to model the number of heads that are flipped before three tails are observed in a sequence of coin tosses.";
                    title(app.UIAxes, ['$f(x) = (_{\ \ x} ^{x+r-1})p^x{(1-p)}^r$'],'Interpreter', 'latex','FontSize', 18,'Color','b','FontWeight','bold');
            end

        end
        

        function updatePlotRealTime(app, changingValue, sliderIndex)
            app.UIAxes2.Visible="on";
            app.Slider3.Visible="on";
            app.Slider3.Enable="on";
            app.CumulativeDistributionFunctionCDFLabel.Visible="on";
            app.CumulativeDistributionFunctionCDFLabel.Enable="on";
            if sliderIndex == 1
                param1 = changingValue;
            else
                param1 = app.Slider1.Value;
            end
            if sliderIndex == 2
                param2 = changingValue;
            else
                param2 = app.Slider2.Value;
            end     
            if sliderIndex == 3
                param3 = changingValue;
            else
                param3 = app.Slider3.Value;
            end
            selectedDist = app.selectadistributionDropDown.Value;
            
            switch selectedDist
                case 'Normal'
                    x = -5:0.1:5;
                    y = normpdf(x, param1, param2);
                    plot(app.UIAxes2, x, y, 'LineWidth', 2, 'Color', [0 0.4470 0.7410]); ylim(app.UIAxes2,[0 1]); xlim(app.UIAxes2,[-5 5]);
                    ylabel(app.UIAxes2, 'f(x) [PDF]'); hold(app.UIAxes2, 'on');
                    title(app.UIAxes2, sprintf('Normal Distribution (\\mu = %.2f, \\sigma = %.2f)', param1, param2));
                    app.Slider3.MajorTicks = -5:1:5;
                    param3 = round(param3,2);
                    x2 = -5:0.1:param3;
                    y2 = normcdf(x2, param1, param2);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');

                case 'Uniform'
                    x = -10:0.05:10;
                    y = unifpdf(x, param1, param2);
                    plot(app.UIAxes2, x, y, 'LineWidth', 2, 'Color', [0 0.4470 0.7410]); ylim(app.UIAxes2,[0 1]); xlim(app.UIAxes2,[-10 10]);
                    ylabel(app.UIAxes2, 'f(x) [PDF]'); hold(app.UIAxes2, 'on');
                    title(app.UIAxes2, sprintf('Uniform Distribution (a = %.2f, b = %.2f)', param1, param2));
                    app.Slider3.MajorTicks = -10:1:10;
                    param3 = round(param3,1);
                    x2 = -10:0.05:param3;
                    y2 = unifcdf(x2, param1, param2);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');

                case 'Binomial'
                    n = round(param1);
                    p = param2;
                    x = 0:n;
                    y = binopdf(x, n, p);
                    stem(app.UIAxes2, x, y, 'LineWidth', 1.5, 'MarkerFaceColor', [0 0.4470 0.7410]);
                    ylabel(app.UIAxes2, 'P(X = x) [PMF]'); hold(app.UIAxes2, 'on'); xlim(app.UIAxes2,[0 10]);
                    title(app.UIAxes2, sprintf('Binomial Distribution (n = %d, p = %.2f)', n, p));
                    app.Slider3.MajorTicks = 0:1:10;
                    param3 = round(param3,1);
                    x2 = 0:param3;
                    y2 = binocdf(x2, n, p);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');

                case 'Beta'
                    x = -0.5:0.05:1.5;
                    y = betapdf(x, param1, param2);
                    plot(app.UIAxes2, x, y, 'LineWidth', 1.5, 'MarkerFaceColor', [0 0.4470 0.7410]); xlim(app.UIAxes2,[-0.5 1.5]); ylim(app.UIAxes2,[0 1.5]);
                    ylabel(app.UIAxes2, 'f(x) [PDF]'); hold(app.UIAxes2, 'on');
                    title(app.UIAxes2, sprintf('Beta Distribution (\\alpha = %.2f, \\beta = %.2f)', param1, param2));
                    app.Slider3.MajorTicks = 0:1:2;
                    param3 = round(param3,1);
                    x2 = -0.5:0.05:param3;
                    y2 = betacdf(x2, param1, param2);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');
               
                case 'Exponential'
                    lambda = round(param1,2);
                    x = -1:0.05:5;
                    y = exppdf(x,param1);
                    plot(app.UIAxes2, x, y, 'LineWidth', 1.5, 'MarkerFaceColor', [0 0.4470 0.7410]); xlim(app.UIAxes2,[-1 5]);
                    ylabel(app.UIAxes2, 'f(x) [PDF]'); hold(app.UIAxes2, 'on');
                    title(app.UIAxes2, sprintf('Exponential Distribution (\\lambda = %g)', lambda));
                    app.Slider3.MajorTicks = -1:1:5;
                    param3 = round(param3,1);
                    x2 = -1:0.05:param3;
                    y2 = expcdf(x2, param1);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');

                case 'F'
                    x = -1:0.05:5;
                    y = fpdf(x, param1, param2);
                    plot(app.UIAxes2, x, y, 'LineWidth', 1.5, 'MarkerFaceColor', [0 0.4470 0.7410]); xlim(app.UIAxes2,[-1 5]);
                    ylabel(app.UIAxes2, 'f(x) [PDF]'); hold(app.UIAxes2, 'on');
                    title(app.UIAxes2, sprintf('F Distribution (d_{1} = %.2f, d_{2} = %.2f)', param1, param2));
                    app.Slider3.MajorTicks = -1:1:5;
                    param3 = round(param3,1);
                    x2 = -1:0.05:param3;
                    y2 = fcdf(x2, param1, param2);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');

                case 'Gamma'
                    x = -1:0.05:5;
                    y = gampdf(x, param1, param2);
                    plot(app.UIAxes2, x, y, 'LineWidth', 1.5, 'MarkerFaceColor', [0 0.4470 0.7410]); xlim(app.UIAxes2,[-1 5]);
                    ylabel(app.UIAxes2, 'f(x) [PDF]'); hold(app.UIAxes2, 'on');
                    title(app.UIAxes2, sprintf('Gamma Distribution (k = %.2f, \\theta = %.2f)', param1, param2));
                    app.Slider3.MajorTicks = -1:1:5;
                    param3 = round(param3,1);
                    x2 = -1:0.05:param3;
                    y2 = gamcdf(x2, param1, param2);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');

                case 'Geometric'
                    x = 0:5;
                    y = geopdf(x, param1);
                    stem(app.UIAxes2, x, y, 'LineWidth', 1.5, 'MarkerFaceColor', [0 0.4470 0.7410]); xlim(app.UIAxes2,[-1 5]);
                    ylabel(app.UIAxes2, 'P(X = x) [PMF]'); hold(app.UIAxes2, 'on');
                    title(app.UIAxes2, sprintf('Geometric Distribution (p = %.2f)', param1));
                    app.Slider3.MajorTicks = 0:1:5;
                    param3 = round(param3,1);
                    x2 = -1:param3;
                    y2 = geocdf(x2, param1);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');
                    
                case 'Negative Binomial'
                    x = 0:6;
                    y = nbinpdf(x, param1, param2);
                    stem(app.UIAxes2, x, y, 'LineWidth', 1.5, 'MarkerFaceColor', [0 0.4470 0.7410]); xlim(app.UIAxes2,[-1 6]);
                    ylabel(app.UIAxes2, 'P(X = x) [PMF]'); hold(app.UIAxes2, 'on');
                    title(app.UIAxes2, sprintf('Negative Binomial (r = %.2f, p = %.2f)', param1, param2));
                    app.Slider3.MajorTicks = 0:1:6;
                    param3 = round(param3,1);
                    x2 = -1:param3;
                    y2 = nbincdf(x2, param1, param2);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');

                case 'Poisson'
                    x = 0:5;
                    y = poisspdf(x,param1);
                    stem(app.UIAxes2, x, y, 'LineWidth', 1.5, 'MarkerFaceColor', [0 0.4470 0.7410]); xlim(app.UIAxes2,[-1 5]);
                    ylabel(app.UIAxes2, 'P(X = x) [PMF]'); hold(app.UIAxes2, 'on');
                    title(app.UIAxes2, sprintf('Poisson Distribution (\\lambda = %.2f)', param1));
                    app.Slider3.MajorTicks = 0:1:5;
                    param3 = round(param3,1);
                    x2 = -1:param3;
                    y2 = poisscdf(x2, param1);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');

                case 'Student T'
                    x = -5:.1:5;
                    y = tpdf(x, param1);
                    plot(app.UIAxes2, x, y, 'LineWidth', 1.5, 'MarkerFaceColor', [0 0.4470 0.7410]); xlim(app.UIAxes2,[-5 5]);
                    ylabel(app.UIAxes2, 'f(x) [PDF]'); hold(app.UIAxes2, 'on');
                    title(app.UIAxes2, sprintf('Student T Distribution (k = %.2f)', param1));
                    app.Slider3.MajorTicks = -5:1:5;
                    param3 = round(param3,1);
                    x2 = -10:.1:param3;
                    y2 = tcdf(x2, param1);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');

                case 'Chi Squared'
                    x = -1:0.1:8;
                    y = chi2pdf(x, param1);
                    plot(app.UIAxes2, x, y, 'LineWidth', 1.5, 'MarkerFaceColor', [0 0.4470 0.7410]); xlim(app.UIAxes2,[-1 8]);
                    ylabel(app.UIAxes2, 'f(x) [PDF]'); hold(app.UIAxes2, 'on');
                    title(app.UIAxes2, sprintf('Chi Squared Distribution (k = %.2f)', param1));
                    app.Slider3.MajorTicks = -1:1:8;
                    param3 = round(param3,1);
                    x2 = -1:0.1:param3;
                    y2 = chi2cdf(x2, param1);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');
                    
                case 'Bernoulli'
                    x = 0:1;
                    y = binopdf(x,1,param1);
                    stem(app.UIAxes2, x, y, 'LineWidth', 1.5, 'MarkerFaceColor', [0 0.4470 0.7410]); xlim(app.UIAxes2,[-1 5]); ylim(app.UIAxes2,[0 1]);
                    ylabel(app.UIAxes2, 'P(X = x) [PMF]'); hold(app.UIAxes2, 'on');
                    title(app.UIAxes2, sprintf('Bernoulli Distribution (p = %.2f)', param1));
                    app.Slider3.MajorTicks = 0:1:2;
                    param3 = round(param3,1);
                    x2 = -1:param3;
                    y2 = binocdf(x2, 1, param1);
                    plot(app.UIAxes2, x2, y2, 'LineWidth', 2, 'Color','r'); hold(app.UIAxes2, 'off');
            end
            
            grid(app.UIAxes, 'on');
        end
    end
    

    % Callbacks that handle component events
    methods (Access = private)

        % Value changed function: classesofprobabilitydistributionsDropDown
        function classesofprobabilitydistributionsDropDownValueChanged(app, event)
            selectedType = app.classesofprobabilitydistributionsDropDown.Value;

            switch selectedType
                case 'Continuous'
                    app.selectadistributionDropDown.Items={'-- Select a Distribution --','Uniform','Normal', ...
                        'Student T','Chi Squared','Exponential','F','Gamma','Beta'};
                    app.selectadistributionDropDown.Enable='on';
                    app.selectadistributionDropDown.Visible='on';
                    app.selectadistributionDropDown.Value = '-- Select a Distribution --';
                case 'Discrete'
                    app.selectadistributionDropDown.Items={'-- Select a Distribution --','Bernoulli','Binomial', ...
                        'Geometric','Poisson','Negative Binomial'};
                    app.selectadistributionDropDown.Enable='on';
                    app.selectadistributionDropDown.Visible='on';
                    app.selectadistributionDropDown.Value = '-- Select a Distribution --';
            end
            
        end

        % Value changed function: selectadistributionDropDown
        function selectadistributionDropDownValueChanged(app, event)
            app.updateParameterUI();

            app.updatePlotRealTime(app.Slider1.Value, 1);

            selectedValue = app.selectadistributionDropDown.Value;
        if  contains(selectedValue, '--') || contains(selectedValue, 'Select')
            app.selectadistributionDropDown.Value = event.PreviousValue; 
        return; 
        end
        end

        % Value changing function: Slider1
        function Slider1ValueChanging(app, event)
            liveValue1 = event.Value;
            % 💡 Important: Inside a ValueChanging callback, accessing 
            % app.ParamSlider1.Value directly will return the old value. 
            % You must use event.Value to read the active position as it is
            % being dragged.

            app.updatePlotRealTime(liveValue1, 1);
        end

        % Value changing function: Slider2
        function Slider2ValueChanging(app, event)
            liveValue2 = event.Value;
            
            app.updatePlotRealTime(liveValue2, 2);
        end

        % Value changing function: Slider3
        function Slider3ValueChanging(app, event)
            liveValue3 = event.Value;

            app.updatePlotRealTime(liveValue3, 3);
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Position = [100 100 996 689];
            app.UIFigure.Name = 'MATLAB App';

            % Create ProbabilityDistributionsLabel
            app.ProbabilityDistributionsLabel = uilabel(app.UIFigure);
            app.ProbabilityDistributionsLabel.HorizontalAlignment = 'center';
            app.ProbabilityDistributionsLabel.FontName = 'Calibri';
            app.ProbabilityDistributionsLabel.FontSize = 24;
            app.ProbabilityDistributionsLabel.FontWeight = 'bold';
            app.ProbabilityDistributionsLabel.Position = [337 589 276 32];
            app.ProbabilityDistributionsLabel.Text = 'Probability Distributions';

            % Create classesofprobabilitydistributionsDropDownLabel
            app.classesofprobabilitydistributionsDropDownLabel = uilabel(app.UIFigure);
            app.classesofprobabilitydistributionsDropDownLabel.HorizontalAlignment = 'right';
            app.classesofprobabilitydistributionsDropDownLabel.Position = [106 537 183 22];
            app.classesofprobabilitydistributionsDropDownLabel.Text = 'classes of probability distributions';

            % Create classesofprobabilitydistributionsDropDown
            app.classesofprobabilitydistributionsDropDown = uidropdown(app.UIFigure);
            app.classesofprobabilitydistributionsDropDown.Items = {'...', 'Discrete', 'Continuous'};
            app.classesofprobabilitydistributionsDropDown.ValueChangedFcn = createCallbackFcn(app, @classesofprobabilitydistributionsDropDownValueChanged, true);
            app.classesofprobabilitydistributionsDropDown.Position = [302 531 102 33];
            app.classesofprobabilitydistributionsDropDown.Value = '...';

            % Create selectadistributionDropDownLabel
            app.selectadistributionDropDownLabel = uilabel(app.UIFigure);
            app.selectadistributionDropDownLabel.HorizontalAlignment = 'right';
            app.selectadistributionDropDownLabel.Position = [107 488 107 22];
            app.selectadistributionDropDownLabel.Text = 'select a distribution';

            % Create selectadistributionDropDown
            app.selectadistributionDropDown = uidropdown(app.UIFigure);
            app.selectadistributionDropDown.Items = {''};
            app.selectadistributionDropDown.ValueChangedFcn = createCallbackFcn(app, @selectadistributionDropDownValueChanged, true);
            app.selectadistributionDropDown.Enable = 'off';
            app.selectadistributionDropDown.Position = [238 481 166 35];
            app.selectadistributionDropDown.Value = '';

            % Create ParametersPanel
            app.ParametersPanel = uipanel(app.UIFigure);
            app.ParametersPanel.Enable = 'off';
            app.ParametersPanel.BorderType = 'none';
            app.ParametersPanel.Title = 'Parameters';
            app.ParametersPanel.Visible = 'off';
            app.ParametersPanel.FontSize = 14;
            app.ParametersPanel.Position = [109 300 302 174];

            % Create Slider2
            app.Slider2 = uislider(app.ParametersPanel);
            app.Slider2.ValueChangingFcn = createCallbackFcn(app, @Slider2ValueChanging, true);
            app.Slider2.Position = [73 59 168 3];

            % Create Slider1
            app.Slider1 = uislider(app.ParametersPanel);
            app.Slider1.ValueChangingFcn = createCallbackFcn(app, @Slider1ValueChanging, true);
            app.Slider1.Position = [73 116 172 3];

            % Create Label1
            app.Label1 = uilabel(app.ParametersPanel);
            app.Label1.Interpreter = 'tex';
            app.Label1.Position = [14 97 48 22];
            app.Label1.Text = 'Label1';

            % Create Label2
            app.Label2 = uilabel(app.ParametersPanel);
            app.Label2.Interpreter = 'tex';
            app.Label2.Position = [14 39 48 22];
            app.Label2.Text = 'Label2';

            % Create DescriptionPanel
            app.DescriptionPanel = uipanel(app.UIFigure);
            app.DescriptionPanel.Enable = 'off';
            app.DescriptionPanel.BorderType = 'none';
            app.DescriptionPanel.Title = 'Description';
            app.DescriptionPanel.Visible = 'off';
            app.DescriptionPanel.FontSize = 14;
            app.DescriptionPanel.Position = [106 40 298 248];

            % Create UIAxes
            app.UIAxes = uiaxes(app.DescriptionPanel);
            app.UIAxes.TickLabelInterpreter = 'none';
            app.UIAxes.TickLength = [0 0];
            app.UIAxes.GridLineStyle = 'none';
            app.UIAxes.XColor = [0.9412 0.9412 0.9412];
            app.UIAxes.XTick = [];
            app.UIAxes.YColor = [0.9412 0.9412 0.9412];
            app.UIAxes.YTick = [];
            app.UIAxes.ZTick = [];
            app.UIAxes.Color = [0.9412 0.9412 0.9412];
            app.UIAxes.TickDir = 'none';
            app.UIAxes.Position = [2 12 283 64];

            % Create Label
            app.Label = uilabel(app.DescriptionPanel);
            app.Label.VerticalAlignment = 'top';
            app.Label.WordWrap = 'on';
            app.Label.FontName = 'Arial';
            app.Label.FontWeight = 'bold';
            app.Label.FontColor = [0 0 1];
            app.Label.Position = [16 67 263 154];
            app.Label.Text = '';

            % Create DistributionPlotPanel
            app.DistributionPlotPanel = uipanel(app.UIFigure);
            app.DistributionPlotPanel.BorderWidth = 2;
            app.DistributionPlotPanel.TitlePosition = 'centertop';
            app.DistributionPlotPanel.Title = 'Distribution Plot';
            app.DistributionPlotPanel.BackgroundColor = [1 1 1];
            app.DistributionPlotPanel.FontSize = 14;
            app.DistributionPlotPanel.Position = [430 40 419 470];

            % Create UIAxes2
            app.UIAxes2 = uiaxes(app.DistributionPlotPanel);
            title(app.UIAxes2, 'Title')
            xlabel(app.UIAxes2, 'X')
            ylabel(app.UIAxes2, 'Y')
            zlabel(app.UIAxes2, 'Z')
            app.UIAxes2.Visible = 'off';
            app.UIAxes2.Position = [14 119 390 283];

            % Create Slider3
            app.Slider3 = uislider(app.DistributionPlotPanel);
            app.Slider3.Limits = [-10 10];
            app.Slider3.MajorTicks = [-10 -8 -6 -4 -2 0 2 4 6 8 10];
            app.Slider3.ValueChangingFcn = createCallbackFcn(app, @Slider3ValueChanging, true);
            app.Slider3.MinorTicks = [-10 -8 -6 -4 -2 0 2 4 6 8 10];
            app.Slider3.Enable = 'off';
            app.Slider3.Visible = 'off';
            app.Slider3.Position = [61 64 298 3];
            app.Slider3.Value = -10;

            % Create CumulativeDistributionFunctionCDFLabel
            app.CumulativeDistributionFunctionCDFLabel = uilabel(app.DistributionPlotPanel);
            app.CumulativeDistributionFunctionCDFLabel.HorizontalAlignment = 'center';
            app.CumulativeDistributionFunctionCDFLabel.FontSize = 14;
            app.CumulativeDistributionFunctionCDFLabel.FontColor = [1 0 0];
            app.CumulativeDistributionFunctionCDFLabel.Enable = 'off';
            app.CumulativeDistributionFunctionCDFLabel.Visible = 'off';
            app.CumulativeDistributionFunctionCDFLabel.Position = [87 73 244 31];
            app.CumulativeDistributionFunctionCDFLabel.Text = 'Cumulative Distribution Function (CDF)';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = ProbDist_exported

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end