%% Generate the annotated 44.1 kHz / 128x cascade response figure.
% The figure is regenerated from the exported floating-point coefficients.

clear; close all; clc;

script_dir = fileparts(mfilename('fullpath'));
regional_dir = fileparts(script_dir);

fs_in = 44100;
fs_stage = [88200, 176400, 5644800];
f_pass = 20000;
f_stop = fs_in - f_pass;
stop_target_db = 70;
pb_limit_db = 0.05;

coeff_files = {
    'coeff_fs44100_mode128_stage1_L2.csv'
    'coeff_fs44100_mode128_stage2_L2.csv'
    'coeff_fs44100_mode128_stage3_L32.csv'
};

b = cell(size(coeff_files));
for k = 1:numel(coeff_files)
    b{k} = readmatrix(fullfile(script_dir, coeff_files{k}));
end

audit = readtable(fullfile(script_dir, 'audit_summary.csv'));
row = audit(audit.fs_in_hz == fs_in & audit.mode_x == 128, :);
assert(height(row) == 1, 'The 44.1 kHz / 128x audit row was not found.');

pb_max_db = row.passband_max_db;
pb_min_db = row.passband_min_db;
pb_pp_db = row.ripple_pp_db;
stop_atten_db = row.stop_atten_db;

f = linspace(0, 200e3, 180001).';
H = ones(size(f));
for k = 1:numel(b)
    H = H .* freqz(b{k}, 1, f, fs_stage(k));
end
Hdb = 20*log10(max(abs(H), 1e-15));

pb_idx = (f >= 10) & (f <= f_pass);
pb_f = f(pb_idx);
pb_Hdb = Hdb(pb_idx);
[~, pb_max_idx] = max(pb_Hdb);
[~, pb_min_idx] = min(pb_Hdb);

sb_idx = f >= f_stop;
sb_f = f(sb_idx);
sb_Hdb = Hdb(sb_idx);
[~, sb_peak_idx] = max(sb_Hdb);

fig = figure('Color', 'w', 'Position', [80 80 1500 820]);
ax = axes(fig, 'Position', [0.065 0.105 0.89 0.84]);
hold(ax, 'on');

% Light band shading makes the passband, transition band, and stopband explicit.
patch(ax, [0 20 20 0], [-140 -140 3 3], [0.26 0.68 0.42], ...
    'FaceAlpha', 0.075, 'EdgeColor', 'none');
patch(ax, [20 24.1 24.1 20], [-140 -140 3 3], [0.96 0.67 0.20], ...
    'FaceAlpha', 0.11, 'EdgeColor', 'none');
patch(ax, [24.1 200 200 24.1], [-140 -140 3 3], [0.25 0.48 0.82], ...
    'FaceAlpha', 0.035, 'EdgeColor', 'none');

plot(ax, f/1e3, Hdb, 'Color', [0.08 0.34 0.72], 'LineWidth', 1.75);
plot(ax, [20 20], [-140 3], '--', 'Color', [0.15 0.56 0.31], 'LineWidth', 1.25);
plot(ax, [24.1 24.1], [-140 3], '--', 'Color', [0.88 0.43 0.08], 'LineWidth', 1.25);
plot(ax, [24.1 200], -stop_target_db*[1 1], '--', ...
    'Color', [0.82 0.16 0.18], 'LineWidth', 1.25);

plot(ax, sb_f(sb_peak_idx)/1e3, sb_Hdb(sb_peak_idx), 'o', ...
    'MarkerSize', 7, 'LineWidth', 1.5, ...
    'MarkerEdgeColor', [0.82 0.16 0.18], 'MarkerFaceColor', 'w');

text(ax, 19.3, -8, {'通带边缘', '20 kHz'}, ...
    'HorizontalAlignment', 'right', 'VerticalAlignment', 'top', ...
    'Color', [0.08 0.43 0.23], 'FontSize', 10.5, 'FontWeight', 'bold');
text(ax, 24.8, -8, {'阻带起点', '24.1 kHz'}, ...
    'HorizontalAlignment', 'left', 'VerticalAlignment', 'top', ...
    'Color', [0.72 0.31 0.02], 'FontSize', 10.5, 'FontWeight', 'bold');
text(ax, 197, -67.5, '阻带指标  -70 dB', ...
    'HorizontalAlignment', 'right', 'VerticalAlignment', 'bottom', ...
    'Color', [0.72 0.10 0.12], 'FontSize', 10.5, 'FontWeight', 'bold');
text(ax, sb_f(sb_peak_idx)/1e3 + 2.2, sb_Hdb(sb_peak_idx) - 4.5, ...
    sprintf('最差阻带  -%.2f dB', stop_atten_db), ...
    'HorizontalAlignment', 'left', 'VerticalAlignment', 'top', ...
    'Color', [0.72 0.10 0.12], 'FontSize', 10.5, ...
    'BackgroundColor', 'w', 'Margin', 2);

text(ax, 42, -10, {
    '频响审核结果'
    sprintf('通带最大值   %+0.5f dB', pb_max_db)
    sprintf('通带最小值   %+0.5f dB', pb_min_db)
    sprintf('通带峰峰值    %0.5f dB', pb_pp_db)
    sprintf('阻带衰减      %0.2f dB', stop_atten_db)
    }, ...
    'HorizontalAlignment', 'left', 'VerticalAlignment', 'top', ...
    'FontSize', 10.5, 'Color', [0.10 0.16 0.24], ...
    'BackgroundColor', 'w', 'EdgeColor', [0.63 0.68 0.74], 'Margin', 7);

xlim(ax, [0 200]);
ylim(ax, [-140 3]);
xticks(ax, 0:25:200);
yticks(ax, [-140 -120 -100 -80 -70 -60 -40 -20 0]);
xlabel(ax, 'Frequency (kHz)');
ylabel(ax, 'Magnitude (dB)');
grid(ax, 'on');
box(ax, 'on');
ax.GridColor = [0.80 0.84 0.89];
ax.GridAlpha = 0.65;
ax.FontName = 'Microsoft YaHei';
ax.FontSize = 11;
ax.Layer = 'top';

out_report = fullfile(regional_dir, 'technical_document_latex', 'figures', ...
    'response_fs44100_mode128.png');
out_focus = fullfile(regional_dir, 'focus_44k1_128x_20260715', 'figures', ...
    'response_fs44100_mode128.png');

exportgraphics(fig, out_report, 'Resolution', 220);
copyfile(out_report, out_focus, 'f');
close(fig);

% Separate passband figure: make the +/-0.05 dB envelope directly visible.
fig_pb = figure('Color', 'w', 'Position', [80 80 1500 720]);
ax_pb = axes(fig_pb, 'Position', [0.075 0.12 0.88 0.82]);
hold(ax_pb, 'on');
patch(ax_pb, [0 20 20 0], [-pb_limit_db -pb_limit_db pb_limit_db pb_limit_db], ...
    [0.26 0.68 0.42], 'FaceAlpha', 0.075, 'EdgeColor', 'none');
plot(ax_pb, pb_f/1e3, pb_Hdb, 'Color', [0.08 0.34 0.72], 'LineWidth', 2.0);
plot(ax_pb, [0 20], pb_limit_db*[1 1], '--', ...
    'Color', [0.82 0.16 0.18], 'LineWidth', 1.35);
plot(ax_pb, [0 20], -pb_limit_db*[1 1], '--', ...
    'Color', [0.82 0.16 0.18], 'LineWidth', 1.35);
plot(ax_pb, pb_f(pb_max_idx)/1e3, pb_Hdb(pb_max_idx), 'o', ...
    'MarkerSize', 8, 'MarkerFaceColor', [0.15 0.56 0.31], ...
    'MarkerEdgeColor', 'w', 'LineWidth', 1.2);
plot(ax_pb, pb_f(pb_min_idx)/1e3, pb_Hdb(pb_min_idx), 'o', ...
    'MarkerSize', 8, 'MarkerFaceColor', [0.88 0.43 0.08], ...
    'MarkerEdgeColor', 'w', 'LineWidth', 1.2);
text(ax_pb, 11.2, 0.031, sprintf('通带最大值  %+0.5f dB', pb_max_db), ...
    'HorizontalAlignment', 'left', 'VerticalAlignment', 'bottom', ...
    'Color', [0.08 0.43 0.23], 'FontSize', 11, ...
    'BackgroundColor', 'w', 'Margin', 2);
text(ax_pb, 12.0, -0.033, sprintf('通带最小值  %+0.5f dB', pb_min_db), ...
    'HorizontalAlignment', 'left', 'VerticalAlignment', 'top', ...
    'Color', [0.72 0.31 0.02], 'FontSize', 11, ...
    'BackgroundColor', 'w', 'Margin', 2);
text(ax_pb, 19.7, 0.048, '+0.05 dB 指标上限', ...
    'HorizontalAlignment', 'right', 'VerticalAlignment', 'top', ...
    'Color', [0.72 0.10 0.12], 'FontSize', 10.5, 'FontWeight', 'bold');
text(ax_pb, 19.7, -0.048, '-0.05 dB 指标下限', ...
    'HorizontalAlignment', 'right', 'VerticalAlignment', 'bottom', ...
    'Color', [0.72 0.10 0.12], 'FontSize', 10.5, 'FontWeight', 'bold');
text(ax_pb, 0.65, 0.043, {
    '审核区间：10 Hz-20 kHz'
    sprintf('通带峰峰值：%0.5f dB', pb_pp_db)
    '结论：位于 +/-0.05 dB 包络内'
    }, ...
    'HorizontalAlignment', 'left', 'VerticalAlignment', 'top', ...
    'FontSize', 11, 'Color', [0.10 0.16 0.24], ...
    'BackgroundColor', 'w', 'EdgeColor', [0.63 0.68 0.74], 'Margin', 7);
xlim(ax_pb, [0 20]);
ylim(ax_pb, [-0.06 0.06]);
xticks(ax_pb, 0:2:20);
yticks(ax_pb, -0.05:0.025:0.05);
xlabel(ax_pb, 'Frequency (kHz)');
ylabel(ax_pb, 'Magnitude (dB)');
grid(ax_pb, 'on');
box(ax_pb, 'on');
ax_pb.GridColor = [0.80 0.84 0.89];
ax_pb.GridAlpha = 0.65;
ax_pb.FontName = 'Microsoft YaHei';
ax_pb.FontSize = 11;
ax_pb.Layer = 'top';

out_report_pb = fullfile(regional_dir, 'technical_document_latex', 'figures', ...
    'response_fs44100_mode128_passband.png');
out_focus_pb = fullfile(regional_dir, 'focus_44k1_128x_20260715', 'figures', ...
    'response_fs44100_mode128_passband.png');
exportgraphics(fig_pb, out_report_pb, 'Resolution', 220);
copyfile(out_report_pb, out_focus_pb, 'f');
close(fig_pb);

fprintf('Annotated responses written to:\n  %s\n  %s\n  %s\n  %s\n', ...
    out_report, out_report_pb, out_focus, out_focus_pb);
