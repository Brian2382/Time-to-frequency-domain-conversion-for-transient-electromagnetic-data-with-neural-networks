% figure loss

LOSS = readtable('C:\Users\Desktop\loss.csv');

% load data
train_loss = LOSS(1:800, 3);
train_loss = train_loss.train_loss;

val_loss = LOSS(1:800, 4);
val_loss = val_loss.val_loss;

% figure LOSS
figure;

semilogy(train_loss, 'b-', 'LineWidth', 1)
hold on
semilogy(val_loss, 'r-', 'LineWidth', 1)

legend('Train Loss', 'Validation Loss', ...
    'FontName', 'Times New Roman', 'FontWeight', 'bold', 'FontSize', 12);

xlabel('Epoch', 'FontName', 'Times New Roman', 'FontWeight', 'bold', 'FontSize', 12);
ylabel('Loss',  'FontName', 'Times New Roman', 'FontWeight', 'bold', 'FontSize', 12);

grid on;
set(gca, 'FontName', 'Times New Roman', 'FontWeight', 'bold', 'FontSize', 12);
set(gcf, 'DefaultTextFontName', 'Times New Roman');
set(gcf, 'DefaultAxesFontName', 'Times New Roman');
set(t1,'FontSize',14,'FontWeight','bold');
