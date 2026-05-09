% =========================================================================
% GRAVADOR SAC - V15 (FOCO EM ERROS DE NAVEGAÇÃO - 10HZ - PONTO OBRIGATÓRIO)
% =========================================================================
clc; clear; close all;
import XPlaneConnect.*
Socket = openUDP();
Ts = 0.1;
% Configurações SBSP
OriginLat = -23.628046; OriginLon = -46.655516;
R_earth = 6371000;
lat2m = (pi / 180) * R_earth;
lon2m = (pi / 180) * R_earth * cosd(OriginLat);
% Nova lista de Waypoints (Circuito Completo)
Waypoints = [
    -473.7, 746.2, 25.0, 90;    % WP 1: Subida no Eixo
    %-312.9, 492.9, 57.4, 90;    % WP 2
    %-152.2, 239.7, 89.8, 90;    % WP 3
    %8.6, -13.6, 122.2, 90;      % WP 4
    %169.4, -266.8, 154.6, 90;   % WP 5
    %330.1, -520.1, 187.0, 90;   % WP 6
    %490.9, -773.4, 219.4, 90;   % WP 7
    %651.7, -1026.6, 251.8, 90;  % WP 8
    %812.5, -1279.9, 284.2, 90;  % WP 9
    %973.2, -1533.1, 316.6, 90;  % WP 10
    1134.0, -1786.4, 400.0, 90; % WP 11
    1323.9, -1910.1, 500.4, 90; % WP 12: Perna de Través
    1577.1, -1749.3, 600.8, 90; % WP 13
    %1830.3, -1588.6, 700.2, 90; % WP 14
    %2083.6, -1427.8, 800.0, 90; % WP 15
    %2336.9, -1267.0, 1000.0, 90; % WP 16
    %2590.1, -1106.3, 1000.0, 90; % WP 17
    %2843.4, -945.5, 1000.0, 90;  % WP 18
    2829.0, -724.9, 1000.0, 90;  % WP 19: Perna do Vento
    2668.2, -471.7, 1000.0, 90;  % WP 20
    %2507.4, -218.4, 1000.0, 90;  % WP 21
    %2346.6, 34.9, 1000.0, 90;    % WP 22
    %2185.8, 288.2, 1000.0, 90;   % WP 23
    %2025.1, 541.4, 1000.0, 90;   % WP 24
    %1864.3, 794.7, 1000.0, 90;   % WP 25
    %1703.5, 1047.9, 1000.0, 90;  % WP 26
    %1542.7, 1301.2, 1000.0, 90;  % WP 27
    %1382.0, 1554.4, 1000.0, 90;  % WP 28
    %1221.2, 1807.7, 1000.0, 90;  % WP 29
    %1060.4, 2061.0, 1000.0, 90;  % WP 30
    %899.6, 2314.2, 1000.0, 90;   % WP 31
    %738.8, 2567.5, 1000.0, 90;  % WP 32: Perna do Vento (Nivelado)
    %578.1, 2820.7, 1000.0, 90;  % WP 33
    %417.3, 3074.0, 1000.0, 90;  % WP 34
    %256.5, 3327.3, 1000.0, 90;  % WP 35
    %95.7, 3580.5, 1000.0, 90;   % WP 36
    -65.1, 3833.8, 1000.0, 90;  % WP 37
    %-225.8, 4087.0, 1000.0, 90;
    %-386.6, 4340.3, 1000.0, 90;
    -547.4, 4593.5, 1000.0, 90;
    %-708.2, 4846.8, 1000.0, 75; % WP 41: Perna do Vento (Redução)
    %-869.0, 5100.1, 1000.0, 75;
    -1029.7, 5353.3, 1000.0, 75;
    %-1190.5, 5606.6, 1000.0, 75;
    -1424.6, 5531.6, 1000.0, 75;% WP 45: Perna Base (Início)
    %-1677.9, 5370.8, 990.5, 75; % WP 46: Perna Base (Descida / TOD)
    %-1910.8, 5214.3, 937.3, 75; % WP 47: Curva de Enquadramento
    -1998.4, 5041.5, 884.2, 75; % WP 48
    %-2091.2, 4825.8, 831.0, 75; % WP 49
    %-2175.7, 4578.3, 777.8, 75; % WP 50
    -2240.3, 4307.7, 724.6, 60; % WP 51: Curva (Redução)
    %-2274.6, 4022.6, 671.4, 60; % WP 52
    %-2272.2, 3731.0, 618.3, 60; % WP 53
    -2133.4, 3360.7, 565.1, 60; % WP 54: Reta Final
    %-1972.7, 3107.4, 511.9, 60; % WP 55
    %-1811.9, 2854.2, 458.7, 60; % WP 56
    -1651.1, 2600.9, 405.5, 60; % WP 57
    %-1490.4, 2347.6, 352.4, 60; % WP 58
    %-1329.6, 2094.3, 299.2, 60; % WP 59
    -1168.8, 1841.1, 246.0, 60; % WP 60
    %-1008.0, 1587.8, 192.8, 60; % WP 61
    %-847.3, 1334.5, 139.6, 60;  % WP 62
    -686.5, 1081.2, 86.5, 60;   % WP 63: Reta Final (Curta)
    -525.7, 828.0, 33.3, 60;    % WP 64: Reta Final (Cabeceira)
    -364.9, 574.8, 3.0, 50;
    -204.1, 321.6, 0.0, 30
];
CurrentWaypointIdx = 1;
HumanBuffer = cell(0, 5);
obs_atual = zeros(13,1); % Aumentado para 13 para incluir o 'beta' (guinada)
last_A = zeros(5,1);
LastDist = inf;          % Variável para calcular a aproximação do waypoint
hFig = figure('Name', 'Monitor de Erros', 'Position', [100, 100, 300, 100], 'MenuBar', 'none');
disp('=== MONITORAMENTO DE NAVEGAÇÃO INICIADO ===');
consecutive_errors = 0;

while ishandle(hFig)
    tic;
    try
        % 1. LEITURA DE DADOS
        posi = getPOSI(0, Socket);

        Drefs = { ...
            'sim/flightmodel/position/indicated_airspeed', ...
            'sim/flightmodel/position/vh_ind_fpm', ...
            'sim/flightmodel/misc/act_frc_ptch_lb', ...
            'sim/flightmodel/misc/act_frc_roll_lb', ...
            'sim/cockpit2/engine/actuators/throttle_ratio_all', ...
            'sim/flightmodel/position/beta' ... % NOVO: Ângulo de derrapagem (sideslip) em graus
        };
        res = getDREFs(Drefs, Socket);
        ctrl = getCTRL(0, Socket);
        if iscell(res), data = cell2mat(res); else, data = res; end

        % Extração
        vel = data(1); vvi = data(2); fp = data(3); fr = data(4); throt = data(5); beta = data(6);
        lat = posi(1); lon = posi(2); alt_ft = posi(3) * 3.28084;
        psi_az = posi(6);

        % 2. CÁLCULO DE NAVEGAÇÃO
        X_m = (lon - OriginLon) * lon2m;
        Y_m = (lat - OriginLat) * lat2m;
        Wp = Waypoints(CurrentWaypointIdx, :);

        ErrDist = sqrt((Wp(1)-X_m)^2 + (Wp(2)-Y_m)^2);
        ErrAlt  = alt_ft - Wp(3);
        ErrVel  = vel - Wp(4);

        RumoAlvo = atan2(Wp(1)-X_m, Wp(2)-Y_m);

        diff_rad = RumoAlvo - deg2rad(psi_az);
        diff_rad = atan2(sin(diff_rad), cos(diff_rad));
        ErrAz = diff_rad * (180/pi);

        % --- Cálculo Vetorial da Projeção 3D da Velocidade no Segmento ---
        % 1. Vetor direcional 3D exato para o waypoint (em metros)
        Dx = Wp(1) - X_m;
        Dy = Wp(2) - Y_m;
        Dz = (Wp(3) - alt_ft) * 0.3048; % Diferença exata de altitude convertida de ft para metros

        Dist3D = sqrt(Dx^2 + Dy^2 + Dz^2);
        if Dist3D > 0
            u_Dx = Dx / Dist3D;
            u_Dy = Dy / Dist3D;
            u_Dz = Dz / Dist3D;
        else
            u_Dx = 0; u_Dy = 0; u_Dz = 0;
        end

        % 2. Decomposição vetorial da velocidade 3D exata (em m/s)
        V_total_ms = vel * 0.514444; % kts para m/s
        Vz_ms = vvi * 0.00508;       % fpm para m/s

        % Velocidade horizontal no plano XY calculada por Pitágoras
        Vh_ms = sqrt(max(V_total_ms^2 - Vz_ms^2, 0));

        psi_rad = deg2rad(psi_az);
        Vx_ms = Vh_ms * sin(psi_rad);
        Vy_ms = Vh_ms * cos(psi_rad);

        % 3. Normalização [0, 1] baseada na velocidade alvo do waypoint
        V_norm = min(max(vel / Wp(4), 0), 1);

        % Aplica a escala normalizada aos componentes do vetor 3D
        if V_total_ms > 0
            Vx_seg = (Vx_ms / V_total_ms) * V_norm;
            Vy_seg = (Vy_ms / V_total_ms) * V_norm;
            Vz_seg = (Vz_ms / V_total_ms) * V_norm;
        else
            Vx_seg = 0; Vy_seg = 0; Vz_seg = 0;
        end

        % Recompensa: Projeção do vetor velocidade
        R_proj_vel = Vx_seg * u_Dx + Vy_seg * u_Dy + Vz_seg * u_Dz;
        % --------------------------------------------------------------------------
        % 3. NORMALIZAÇÃO PARA O BUFFER (S_next)
        S_next = zeros(13,1);
        S_next(1) = min(max(ErrAlt / 1000, -1), 1);
        S_next(2) = min(max(ErrAz / 180, -1), 1);
        S_next(3) = min(max(ErrVel / 50, -1), 1);
        S_next(4) = min(max(ErrDist / 2000, 0), 1);
        S_next(5) = min(max(vel / 100, 0), 1);
        S_next(6) = min(max(fp / 50, -1), 1);
        S_next(7) = min(max(fr / 50, -1), 1);
        S_next(8:12) = [ctrl(1); ctrl(2); ctrl(3); throt; ctrl(6)];
        S_next(13) = min(max(beta / 15, -1), 1);

        % --- Cálculo da penalidade por amplitude de comando ---
        R_cmd_penalty = -0.2 * (abs(ctrl(1)) + abs(ctrl(2)) + abs(ctrl(3)));

        % 4. EXIBIÇÃO DE ERROS NO CONSOLE
        clc;
        fprintf('==================================================\n');
        fprintf('            MONITOR DE ERROS DE VOO               \n');
        fprintf('==================================================\n');
        fprintf(' WAYPOINT ATUAL : %d / %d\n', CurrentWaypointIdx, size(Waypoints,1));
        fprintf('--------------------------------------------------\n');
        fprintf(' ERRO DISTÂNCIA : %8.1f m\n', ErrDist);
        fprintf(' ERRO PROA (AZ) : %8.1f deg\n', ErrAz);
        fprintf(' ERRO ALTITUDE  : %8.1f ft\n', ErrAlt);
        fprintf(' ERRO VELOCIDADE: %8.1f kts\n', ErrVel);
        fprintf('--------------------------------------------------\n');
        fprintf(' RAZÃO SUBIDA   : %8.0f fpm\n', vvi);
        fprintf(' PROJ. VEL (3D) : %8.2f\n', R_proj_vel);
        fprintf(' PENALIDADE CMD : %8.2f\n', R_cmd_penalty);
        fprintf(' BUFFER SALVO   : %d frames\n', size(HumanBuffer, 1));
        fprintf('==================================================\n');

        % 5. GRAVAÇÃO NO BUFFER E CÁLCULO DE RECOMPENSA
        A = [ctrl(1); ctrl(2); ctrl(3); throt; ctrl(6)];

        R_cont = 1.0 - abs(S_next(1)) - abs(S_next(2)) - abs(S_next(3)) - abs(S_next(13)) + R_proj_vel + R_cmd_penalty;

        if LastDist ~= inf
            DeltaDist = LastDist - ErrDist;
            R_aprox = max(DeltaDist * 0.05, 0);
        else
            R_aprox = 0;
        end
        LastDist = ErrDist;

        R = R_cont + R_aprox;

        % --- LÓGICA DE CIRCUITO CONTÍNUO OBRIGATÓRIO ---
        % Calcula qual seria o próximo índice fechando o loop (se passar do limite, volta pro 1)
        NextIdx = mod(CurrentWaypointIdx, size(Waypoints, 1)) + 1;

        if ErrDist < 200
            % Passou dentro do alvo (sucesso total)
            ErroMedioPasse = (abs(S_next(1)) + abs(S_next(2)) + abs(S_next(3))) / 3;
            BonusWP = 10 * max(1.0 - ErroMedioPasse, 0);
            R = R + BonusWP;

            fprintf('\n*** WAYPOINT %d ATINGIDO! BONUS ESPARSO: +%.2f ***\n\n', CurrentWaypointIdx, BonusWP);

            CurrentWaypointIdx = NextIdx; % Avança para o próximo (ou volta ao inicio)
            LastDist = inf;
        end

        % Gravação final no buffer do frame
        if any(obs_atual)
            HumanBuffer(end+1, :) = {obs_atual, last_A, R, S_next, false};
        end
        obs_atual = S_next;
        last_A = A;

        % Reseta o contador de falhas se o frame foi lido com sucesso
        consecutive_errors = 0;

    catch ME
        fprintf('Erro de sincronia: %s\n', ME.message);
        consecutive_errors = consecutive_errors + 1;

        % Dá um "fôlego" para o X-Plane se recuperar (0.5 segundos)
        pause(0.5);

        % Se o socket corromper e falhar 3 vezes seguidas, reiniciamos a conexão
        if consecutive_errors > 3
            fprintf('Muitos erros! Reiniciando conexão UDP com o X-Plane...\n');
            try closeUDP(Socket); catch; end % Tenta fechar o socket atual (ignora se der erro)
            pause(1);
            Socket = openUDP(); % Reabre a porta limpa
            consecutive_errors = 0; % Zera o contador após reiniciar
        end
    end

    % Sincronização estrita de 10Hz
    tempo_gasto = toc;
    if tempo_gasto < Ts
        pause(Ts - tempo_gasto);
    end
end
% Salva os dados quando a figura for fechada (saiu do while)
if ~isempty(HumanBuffer)
    save('HumanBufferData.mat', 'HumanBuffer');
    disp('DADOS GRAVADOS COM SUCESSO!');
end
