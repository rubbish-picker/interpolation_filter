%% Independent MATLAB audit of the coefficients used by interp_shared_fir
clear; clc;

project_dir = fileparts(mfilename('fullpath'));
result_dir = fullfile(project_dir, 'results_optimized');
fs_values = [44100, 48000];
mode_values = [4, 8, 128];
passband_hz = [10, 20000];
max_abs_pass_db = 0.05;
min_stop_db = 70.0;
frequency_points = 240000;

rows = table();
for fs_in = fs_values
    for mode_x = mode_values
        factors = factors_for_mode(mode_x);
        stage_fs = fs_in;
        fs_out = fs_in * prod(factors);
        f_max = min(fs_out / 2, max(200000, fs_in * 4));
        frequency_hz = linspace(0, f_max, frequency_points).';
        response = ones(size(frequency_hz));
        phase_pass = true;

        for stage = 1:numel(factors)
            factor = factors(stage);
            coeff_path = coefficient_path(result_dir, fs_in, stage, factor);
            coeff = readmatrix(coeff_path);
            coeff = coeff(:).';
            phase_pass = phase_pass && isequal(coeff, fliplr(coeff));
            stage_fs = stage_fs * factor;
            response = response .* freqz(coeff, 1, frequency_hz, stage_fs);
        end

        response_db = 20 * log10(max(abs(response), 1e-15));
        pass_mask = frequency_hz >= passband_hz(1) & frequency_hz <= passband_hz(2);
        stop_mask = frequency_hz >= fs_in - passband_hz(2);
        pass_db = response_db(pass_mask);
        pass_min_db = min(pass_db);
        pass_max_db = max(pass_db);
        ripple_pp_db = pass_max_db - pass_min_db;
        stop_atten_db = -max(response_db(stop_mask));
        overall_pass = phase_pass && pass_min_db >= -max_abs_pass_db && ...
            pass_max_db <= max_abs_pass_db && stop_atten_db >= min_stop_db;

        row = table(fs_in, mode_x, pass_min_db, pass_max_db, ripple_pp_db, ...
            stop_atten_db, phase_pass, overall_pass, ...
            'VariableNames', {'fs_in_hz', 'mode_x', 'passband_min_db', ...
            'passband_max_db', 'passband_ripple_pp_db', 'stopband_atten_db', ...
            'phase_pass', 'overall_pass'});
        rows = [rows; row]; %#ok<AGROW>

        fprintf('%5d Hz %3dx: pass=[%+.6f, %+.6f] dB, stop=%.3f dB, %s\n', ...
            fs_in, mode_x, pass_min_db, pass_max_db, stop_atten_db, ...
            string(overall_pass));
    end
end

output_path = fullfile(result_dir, 'optimized_matlab_audit_summary.csv');
writetable(rows, output_path);
assert(all(rows.overall_pass), 'At least one optimized cascade failed the specification.');
fprintf('MATLAB optimized coefficient audit PASS: %s\n', output_path);

function factors = factors_for_mode(mode_x)
switch mode_x
    case 4
        factors = [2, 2];
    case 8
        factors = [2, 2, 2];
    case 128
        factors = [2, 2, 32];
    otherwise
        error('Unsupported interpolation mode: %d', mode_x);
end
end

function path = coefficient_path(result_dir, fs_in, stage, factor)
path = fullfile(result_dir, sprintf('coeff_fs%d_shared_stage%d_L%d.csv', ...
    fs_in, stage, factor));
end
