% Monte Carlo Simulation of Paroli Strategy in Baccarat (Banker Bet)

runs = 1000000; % number of runs
N = 100; % player's bankroll
target = 200; 
initial = 1; 

% Baccarat (Banker Bet)
p_banker = 0.4586; % probability of winning Banker Bet
p_player = 0.4462;
p_tie = 0.0952;

durations = zeros(runs,1); % number of bets until stopping
winnings = zeros(runs,1); % final bankroll at the end of each trial

for trial = 1:runs
    bankroll = N;
    bet = initial;
    steps = 0;
    while bankroll > 0 && bankroll < target
        steps = steps + 1;
        r = rand;
        if r < p_banker % win
            if bankroll + bet >= target
                bankroll = target;
                break
            else
                bankroll = bankroll + 0.95 * bet; % 5% commission on wins
                bet = min(2*bet, bankroll); % double the bet
            end
        elseif r < p_banker + p_player % lose
            bankroll = bankroll - bet;
            bet = initial; % reset bet to the initial
        else % tie (push - the player's bankroll remains unchanged)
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