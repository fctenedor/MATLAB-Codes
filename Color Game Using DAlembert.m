% Monte Carlo Simulation of D'Alembert Strategy in Color Game (Single Color Bet)

runs = 1000000; % number of runs
N = 100; % player's bankroll
target = 200; 
initial = 1; 

% Color Game
p = 1 - (5/6)^3 ; % p = 91/216 probability of winning a single color bet

durations = zeros(runs,1); % number of bets until stopping
winnings = zeros(runs,1); % final bankroll at the end of each trial

for trial = 1:runs
    bankroll = N;
    bet = initial;
    steps = 0;
    while bankroll > 0 && bankroll < target
        steps = steps + 1;
        dice = randi(6,1,3); % roll 3 dice (colors 1-6), with possible repetition
        color = randi(6); % player's single color bet
        match = sum(dice == color); 
        if match > 0 % win
            bankroll = bankroll + bet * match; % payout 1:1, 2:1, 3:1
            bet = max(bet-1, 1); % decrease by 1 unit, but not below initial = 1
        else % lose
            bankroll = bankroll - bet;
            bet = bet + 1; % increase by 1 unit
            bet = min(bet, bankroll);
        end
        if bankroll >= target
            bankroll = target;
        elseif bankroll <= 0
            bankroll = 0;
        end
    end
    durations(trial) = steps; % total number of bets played
    winnings(trial) = bankroll; % final bankroll (either 0 or 200)
end

expected_duration = mean(durations);
ruin = mean(winnings == 0); % probability of ruin (bankroll = 0)
win = mean(winnings == target); % probability of reaching target (bankroll = 200)
expected_profit_loss = mean(winnings - N); 

fprintf('Expected Duration: %.4f bets\n', expected_duration);
fprintf('Probability of Ruin: %.4f\n', ruin);
fprintf('Probability of Doubling the Bankroll: %.4f\n', win);
fprintf('Expected Profit or Loss: %.4f units\n', expected_profit_loss)

figure;
histogram(durations,50);
xlabel('Game Duration','interpreter','latex','fontsize',18); % number of bets played until the game stopped
ylabel('Frequency','interpreter','latex','fontsize',18); % number of trials out of 1000000 runs ended with the duration
grid on;

figure;
histogram(winnings,50);
xlabel('Final Bankroll','interpreter','latex','fontsize',18); % distribution of outcomes
ylabel('Frequency','interpreter','latex','fontsize',18); % number of trials resulting in each outcome
grid on;