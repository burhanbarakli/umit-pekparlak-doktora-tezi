%% analiz_sin3_ff_aktarim_20261203.m
% Emre Avcı notları (02.12.2026, Word belgesi) için Kesim 5.7.1 ek kanıtı. YENİ BENZETİM YOK:
% İP-6 ortalama (analog eşdeğer, gerçekleme A) modelinden frekans alanı hesapları.
%   1) Denetlenen sistem G(s) = i_L1/v_inv kutup-sıfır listesi (tam ağ: L1‖Rp, Cf, EMC, L2)
%   2) İleri besleme aktarımı T_ff = K_pwm e^{-sTd} G/(1+L) ile çevrimsiz yol K_pwm e^{-sTd} G
%      (P, PI, PIR); 50 ve 150 Hz değerleri ve u_ff çizgi bileşenlerinin akımdaki karşılığı
%   3) K34 (ve K14, K34 birlikte) ölçeklendiğinde 25 A kararlı durumda modülasyon tepe değeri
%      |u|max: doğrusal ayrımın doyumla sınırlandığı ölçek
%   4) Şekil: yeni_tez/sekiller/b5/kararlilik_Tff_bode.pdf
% Çağrı (proje kökünden):
%   matlab -batch "run('scripts/analiz_sin3_ff_aktarim_20261203.m')"
% Çıktı: results/sin3_ff_aktarim_20261203/  (CSV + günlük + PNG/PDF kopyası)

ffa_root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(ffa_root, 'scripts'));
ffa_out = fullfile(ffa_root, 'results', 'sin3_ff_aktarim_20261203');
ffa_fig = fullfile(fileparts(ffa_root), 'yeni_tez', 'sekiller', 'b5');
if ~isfolder(ffa_out), mkdir(ffa_out); end

KO = kararlilik_ortak_20261028();
p = KO.parametreler(ffa_root);
G = KO.bitki(p, 0, 'tam');
Gv = G(1, 1); Gg = G(1, 2);
CA = KO.denetleyiciler(p, 0);
cn = {'P', 'PI', 'PIR'};

fid = fopen(fullfile(ffa_out, 'analiz_gunlugu.txt'), 'w', 'n', 'UTF-8');
logf = @(varargin) fprintf(fid, varargin{:});
logf('analiz_sin3_ff_aktarim_20261203  %s\n', char(datetime('now')));
logf('Kpwm = %.4f V, Td = %.1f us, f_lp = %.0f Hz, K14 = %.5f, K34 = %.6f, phi4 = %.4f deg\n', ...
    p.Kpwm, 1e6*p.Td_A, p.f_lp, p.K14, p.K34, p.phase_deg4);

%% 1) G(s) kutup-sıfır
pl = pole(Gv); zr = tzero(Gv);
[~, ~, kz] = zpkdata(zpk(Gv), 'v');
rows = {};
for q = 1:numel(pl)
    rows(end+1, :) = {'kutup', real(pl(q)), imag(pl(q)), abs(pl(q))/2/pi, -real(pl(q))/abs(pl(q))}; %#ok<SAGROW>
end
for q = 1:numel(zr)
    rows(end+1, :) = {'sifir', real(zr(q)), imag(zr(q)), abs(zr(q))/2/pi, -real(zr(q))/abs(zr(q))}; %#ok<SAGROW>
end
PZ = cell2table(rows, 'VariableNames', {'tur', 're', 'im', 'fn_Hz', 'zeta'});
writetable(PZ, fullfile(ffa_out, 'G_kutup_sifir.csv'));
logf('G(s): %d kutup, %d sifir, zpk kazanci %.6g\n', numel(pl), numel(zr), kz);
logf('%s\n', evalc('disp(PZ)'));
f_hi = 2e4; Ghi = abs(freqresp(Gv, 2*pi*f_hi)); logf('|G(j2pi 20kHz)| = %.6g, 1/(w L1) = %.6g\n', Ghi, 1/(2*pi*f_hi*p.L1));

% 1b) Tezde yazılan indirgenmiş biçim: G0 (1 + 2ζa s/ωa + s²/ωa²) / ((1 + s/ωp)(1 + 2ζr s/ωr + s²/ωr²))
G0 = dcgain(Gv); Lsum = p.L1 + p.Ldm + p.L2;
pr = pl(imag(pl) > 0 & abs(pl) < 2*pi*2e4); pp = pl(abs(imag(pl)) < 1e-6 & abs(pl) < 2*pi*1e3);
za_ = zr(imag(zr) > 0 & abs(zr) < 2*pi*2e4);
wr = abs(pr); zt_r = -real(pr)/wr; wa = abs(za_); zt_a = -real(za_)/wa; wp = abs(pp);
s = tf('s');
Ga = G0*(1 + 2*zt_a*s/wa + s^2/wa^2)/((1 + s/wp)*(1 + 2*zt_r*s/wr + s^2/wr^2));
fa = logspace(1, 4, 4000); ra = squeeze(freqresp(Ga, 2*pi*fa))./squeeze(freqresp(Gv, 2*pi*fa));
logf('Indirgenmis G: G0 = %.5g A/V (1/G0 = %.4g ohm), L_sum = %.5g H, wp = %.4g rad/s (%.3f Hz), wp*L_sum = %.4g ohm\n', ...
    G0, 1/G0, Lsum, wp, wp/2/pi, wp*Lsum);
logf('  fr = %.1f Hz zeta_r = %.5f, far = %.1f Hz zeta_ar = %.5f\n', wr/2/pi, zt_r, wa/2/pi, zt_a);
logf('  10 Hz-10 kHz: |Ga/G| = %.4f..%.4f, faz farki %.2f..%.2f deg\n', min(abs(ra)), max(abs(ra)), ...
    min(angle(ra))*180/pi, max(angle(ra))*180/pi);

%% 2) T_ff, çevrimsiz yol, 50/150 Hz
f = logspace(0, log10(5e4), 30000).'; w = 2*pi*f;
Gw = squeeze(freqresp(Gv, w)); Ggw = squeeze(freqresp(Gg, w));
Hmw = 1 ./ (1 + 1j*w/(2*pi*p.f_lp)); Dw = exp(-1j*w*p.Td_A);
Pw = p.Kpwm*Dw.*Gw;                              % u_ff -> i_L1, çevrimsiz
Uff1 = (p.K14 + 3*p.K34/4)*exp(1j*p.phase_deg4*pi/180);
Uff3 = (-p.K34/4)*exp(1j*3*p.phase_deg4*pi/180);
nok = @(fq) struct('w', 2*pi*fq, 'G', freqresp(Gv, 2*pi*fq), 'Gg', freqresp(Gg, 2*pi*fq), ...
    'H', 1/(1 + 1j*fq/p.f_lp), 'D', exp(-1j*2*pi*fq*p.Td_A));
N1 = nok(p.f_grid); N3 = nok(3*p.f_grid);
trows = {}; Tff = cell(1, 3);
for k = 1:3
    Cw = squeeze(freqresp(CA{k}, w));
    Lw = Cw.*Pw.*Hmw; Sw = 1 ./ (1 + Lw);
    Tff{k} = Pw.*Sw;
    for h = [1 3]
        if h == 1, N = N1; U = Uff1; else, N = N3; U = Uff3; end
        C = freqresp(CA{k}, N.w); P = p.Kpwm*N.D*N.G; L = C*P*N.H; S = 1/(1 + L);
        trows(end+1, :) = {cn{k}, h, 20*log10(abs(P)), angle(P)*180/pi, 20*log10(abs(P*S)), ...
            angle(P*S)*180/pi, abs(S), abs(U), abs(P*U)/sqrt(2), abs(P*S*U)/sqrt(2)}; %#ok<SAGROW>
    end
end
TT = cell2table(trows, 'VariableNames', {'denetleyici', 'harmonik', 'Pff_dB', 'Pff_deg', 'Tff_dB', ...
    'Tff_deg', 'absS', 'absUff', 'I_cevrimsiz_rms_A', 'I_Tff_rms_A'});
writetable(TT, fullfile(ffa_out, 'Tff_50_150Hz.csv'));
logf('%s\n', evalc('disp(TT)'));

%% 3) K34 ve (K14,K34) ölçeği -> 25 A kararlı durumda |u|max (ortalama model, PI/P/PIR)
th = linspace(0, 2*pi, 3601);
olcek = (0:0.05:3).';
urows = {};
for k = 1:3
    C1 = freqresp(CA{k}, N1.w); C3 = freqresp(CA{k}, N3.w);
    P1 = p.Kpwm*N1.D*N1.G; P3 = p.Kpwm*N3.D*N3.G;
    L1 = C1*P1*N1.H; L3 = C3*P3*N3.H;
    Iref = sqrt(2)*p.Iref; Vg = p.Vg;
    for tur = 1:2
        for m = olcek.'
            if tur == 1, k14 = p.K14; k34 = m*p.K34; else, k14 = m*p.K14; k34 = m*p.K34; end
            U1ff = (k14 + 3*k34/4)*exp(1j*p.phase_deg4*pi/180);
            U3ff = (-k34/4)*exp(1j*3*p.phase_deg4*pi/180);
            I1 = (P1*(U1ff + C1*Iref) + N1.Gg*Vg)/(1 + L1);
            I3 = P3*U3ff/(1 + L3);
            U1 = U1ff + C1*(Iref - N1.H*I1);
            U3 = U3ff + C3*(0 - N3.H*I3);
            u = imag(U1*exp(1j*th)) + imag(U3*exp(1j*3*th));
            uff = imag(U1ff*exp(1j*th)) + imag(U3ff*exp(1j*3*th));
            urows(end+1, :) = {cn{k}, tur, m, k14, k34, max(abs(uff)), max(abs(u)), abs(U1 - U1ff), ...
                abs(U3 - U3ff), abs(I1)/sqrt(2), abs(I3)/sqrt(2)}; %#ok<SAGROW>
        end
    end
end
UT = cell2table(urows, 'VariableNames', {'denetleyici', 'tur', 'olcek', 'K14', 'K34', 'uff_max', 'u_max', ...
    'Ufb1', 'Ufb3', 'I1_rms_A', 'I3_rms_A'});
writetable(UT, fullfile(ffa_out, 'k34_olcek_umax.csv'));
for k = 1:3
    for tur = 1:2
        sel = strcmp(UT.denetleyici, cn{k}) & UT.tur == tur;
        m = UT.olcek(sel); um = UT.u_max(sel);
        i0 = find(abs(m - 1) < 1e-9); iz = find(abs(m) < 1e-9);
        idx = find(um >= 1, 1);
        if isempty(idx), ms = NaN; else, ms = interp1(um(idx-1:idx), m(idx-1:idx), 1); end
        logf('%s tur %d (%s): |u|max(olcek=1) = %.4f, |u|max(olcek=0) = %.4f, |u|max = 1 olcegi = %.3f\n', ...
            cn{k}, tur, ternary(tur == 1, 'yalniz K34', 'K14 ve K34'), um(i0), um(iz), ms);
    end
end

%% 4) Şekil: T_ff Bode (PI düz, P ve PIR ince), çevrimsiz yol kesikli, 50/150 Hz işaretleri
for pr = {'defaultAxesFontName', 'defaultTextFontName', 'defaultLegendFontName'}
    set(groot, pr{1}, 'Arial');
end
renk = lines(3);
fg = figure('Visible', 'off', 'Position', [100 100 820 600]);
tl = tiledlayout(fg, 2, 1, 'TileSpacing', 'compact');
ax1 = nexttile(tl); hold(ax1, 'on'); grid(ax1, 'on'); set(ax1, 'XScale', 'log');
ax2 = nexttile(tl); hold(ax2, 'on'); grid(ax2, 'on'); set(ax2, 'XScale', 'log');
semilogx(ax1, f, 20*log10(abs(Pw)), 'k--', 'LineWidth', 1.0, 'DisplayName', 'K_{pwm}e^{-sT_d}G (geri beslemesiz)');
semilogx(ax2, f, angle(Pw)*180/pi, 'k--', 'LineWidth', 1.0, 'HandleVisibility', 'off');
for k = 1:3
    semilogx(ax1, f, 20*log10(abs(Tff{k})), '-', 'Color', renk(k, :), 'LineWidth', 1.0, ...
        'DisplayName', ['T_{ff}, ' cn{k}]);
    semilogx(ax2, f, angle(Tff{k})*180/pi, '-', 'Color', renk(k, :), 'LineWidth', 1.0, 'HandleVisibility', 'off');
end
P50 = interp1(f, Pw, [50 150]); T50 = interp1(f, Tff{2}, [50 150]);
plot(ax1, [50 150], 20*log10(abs(P50)), 'ks', 'MarkerSize', 5, 'MarkerFaceColor', 'w', 'HandleVisibility', 'off');
plot(ax1, [50 150], 20*log10(abs(T50)), 'o', 'Color', renk(2, :), 'MarkerSize', 5, 'MarkerFaceColor', renk(2, :), 'HandleVisibility', 'off');
xline(ax1, 50, 'k:', '50 Hz', 'HandleVisibility', 'off'); xline(ax1, 150, 'k:', '150 Hz', 'HandleVisibility', 'off');
xline(ax2, 50, 'k:', 'HandleVisibility', 'off'); xline(ax2, 150, 'k:', 'HandleVisibility', 'off');
xlim(ax1, [10 1e4]); xlim(ax2, [10 1e4]); ylim(ax1, [-20 60]); ylim(ax2, [-180 180]); yticks(ax2, -180:90:180);
ylabel(ax1, 'Büyüklük (dB, A)'); ylabel(ax2, 'Faz (°)'); xlabel(ax2, 'Frekans (Hz)');
legend(ax1, 'Location', 'southwest', 'NumColumns', 2);
b5_olcek(fg, 450, 8); b5_son(fg, 'kararlilik_Tff_bode'); b5_virgul(fg);
exportgraphics(fg, fullfile(ffa_fig, 'kararlilik_Tff_bode.pdf'), 'ContentType', 'vector');
exportgraphics(fg, fullfile(ffa_out, 'kararlilik_Tff_bode.pdf'), 'ContentType', 'vector');
exportgraphics(fg, fullfile(ffa_out, 'kararlilik_Tff_bode.png'), 'Resolution', 300);
close(fg);
logf('Sekil yazildi: %s\n', fullfile(ffa_fig, 'kararlilik_Tff_bode.pdf'));
fclose(fid);

function y = ternary(c, a, b)
if c, y = a; else, y = b; end
end
