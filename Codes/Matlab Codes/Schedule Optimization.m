%% CLASS SCHEDULING AND ROOM ASSIGNMENT USING GRAPH THEORY
% BS Mathematics - Applied Statistics, Federizo Hall
% A.Y. 2025-2026, 1st Semester

clear; clc; close all;

%% ===================== CLASS DATASET =====================
% Format: Section, Subject, Instructor, Day, StartTime, EndTime

classes = {
    '1A','MAT102','ANGELES','Mon',7,10;
    '1A','MMW101','REGALADO','Mon',10,11.5;
    '1A','PCM101','DE LEON','Mon',13,14.5;
    '1A','MAT103','CARCOSIA','Tue',7,9;
    '1A','MAT102','ANGELES','Tue',9,11;
    '1A','MAS102','GALVEZ','Tue',13.5,15.5;
    '1A','MAT103','CARCOSIA','Wed',10,13;
    '1A','MMW101','REGALADO','Wed',15.5,17;
    '1A','NSTP10','CAMPITA','Thu',7,10;
    '1A','PCM101','DE LEON','Thu',14.5,16;
    '1A','PAL101','CALEON','Fri',10,13;
    '1A','MAS102','GALVEZ','Fri',13,16;
    '1B','MAT102','ANGELES','Mon',10,13;
    '1B','PCM101','DE LEON','Mon',14.5,16;
    '1B','MAT103','MARCELINO','Tue',9,11;
    '1B','MAT102','ANGELES','Tue',11,13;
    '1B','MMW101','REGALADO','Wed',14,15.5;
    '1B','MAT103','MARCELINO','Wed',17,20;
    '1B','PAL101','PARUMOG','Thu',10,13;
    '1B','PCM101','DE LEON','Thu',13,14.5;
    '1B','MAS102','GALVEZ','Thu',15,17;
    '1B','MAS102','GALVEZ','Fri',10,13;
    '1B','MMW101','REGALADO','Fri',17,18.5;
    '2A','MAT208','VALEROSO','Mon',11,13;
    '2A','MAT201','DELA CRUZ A','Mon',13,16;
    '2A','MAT207','ESTRELLA','Mon',17,20;
    '2A','MST101a','ARRIETA','Tue',7,10;
    '2A','PHY201a','SAMSON','Tue',10,13;
    '2A','MAT201','DELA CRUZ A','Wed',14,16;
    '2A','MAS205','MAGTULIS','Wed',17,20;
    '2A','PHY201a','SAMSON','Thu',10,13;
    '2A','ETH101','ZAPATA','Thu',13,16;
    '2A','MAT208','VALEROSO','Fri',11,13;
    '2B','ETH101','ZAPATA','Mon',10,13;
    '2B','MAT201','DELA CRUZ A','Mon',13,16;
    '2B','MAT207','ESTRELLA','Mon',17,19;
    '2B','MST101a','AGUSTIN','Tue',7,10;
    '2B','MAT201','DELA CRUZ A','Tue',11,13;
    '2B','PHY201a','SAMSON','Tue',14,17;
    '2B','MAT208','VALEROSO','Wed',9,11;
    '2B','PHY201a','SAMSON','Wed',14,17;
    '2B','MAS205','MAGTULIS','Wed',17,20;
    '2B','MAT207','ESTRELLA','Thu',16,17;
    '2B','MAT208','VALEROSO','Fri',17,20;
    '3A','MST101a','AGUSTIN','Mon',7,10;
    '3A','MAS301','CLEMENTE','Mon',10,11.5;
    '3A','MAT302','DELA CRUZ A','Mon',11.5,13;
    '3A','MAS302','MAGTULIS','Tue',7,10;
    '3A','TWR301','DELA CRUZ H','Tue',10,13;
    '3A','MAT301','ROBERTO','Tue',14,15.5;
    '3A','MAT302','DELA CRUZ A','Wed',10,11.5;
    '3A','MAS301','CLEMENTE','Wed',11.5,13;
    '3A','STS101','SUMALA','Wed',11.5,13;
    '3A','MAS303','MANDAP','Thu',10,13;
    '3A','MAT304','GALVEZ','Thu',14,17;
    '3A','MAS303','MANDAP','Fri',16,18;
    '3B','MAS301','CLEMENTE','Mon',14,17;
    '3B','MAS302','MAGTULIS','Mon',17,20;
    '3B','MAT301','ROBERTO','Tue',10,13;
    '3B','MST101a','AGUSTIN','Wed',7,10;
    '3B','MAT302','DELA CRUZ A','Wed',10,13;
    '3B','TWR301','DELA CRUZ H','Thu',10,13;
    '3B','STS101','SUMALA','Thu',13,16;
    '3B','MAT304','GALVEZ','Fri',10,13;
    '3B','MAS303','MANDAP','Fri',13,16;
    '3B','MAS303','MANDAP','Fri',18,20;
    '4A','MAT401','ROBERTO','Mon',16,19;
    '4A','MAT402','CLEMENTE','Tue',7,10;
    '4A','RLW101','KOBAYASHI','Tue',10,13;
    '4A','SSP101d','NAGUIAT','Wed',16,17.5;
    '4A','MAS402','GALVEZ','Thu',10,12;
    '4A','MAS402','GALVEZ','Fri',7,10;
    '4A','MAS401','VALEROSO','Fri',10,13;
    '4B','MAT402','CLEMENTE','Mon',7,10;
    '4B','SSP101d','NAGUIAT','Mon',10,11.5;
    '4B','MAT401','ROBERTO','Mon',11.5,13;
    '4B','SSP101d','NAGUIAT','Tue',10,11.5;
    '4B','MAS402','GALVEZ','Tue',14,17;
    '4B','MAT401','ROBERTO','Wed',8.5,10;
    '4B','MAS402','GALVEZ','Wed',12,14;
    '4B','MAS401','VALEROSO','Thu',14,17;
    '4B','RLW101','PADUA','Fri',7,10
};

n_classes = size(classes, 1);

%% ===================== CREATE VERTEX NAMES =====================
% Create unique vertex names: Subject_Section_Index
vertices = cell(n_classes, 1);
for i = 1:n_classes
    vertices{i} = sprintf('%s_%s_%d', classes{i,2}, classes{i,1}, i);
end

fprintf('Created %d vertices for conflict graph\n', n_classes);

%% ===================== ROOM DATA =====================
% Room names and types
room_names = {'FH107', 'FH201A', 'FH201B', 'FH205', 'FH206', 'FH207', ...
              'AVR A', 'CS-AR', 'FH TL', 'FH108', 'N202'};
room_types = {'science lab', 'classroom', 'classroom', 'computer lab', ...
              'classroom', 'computer lab', 'classroom', 'classroom', ...
              'classroom', 'science lab', 'classroom'};

n_rooms = length(room_names);
fprintf('Loaded %d rooms\n', n_rooms);

%% ===================== OVERLAP FUNCTION =====================
% Function to check if two time intervals overlap
function result = overlap(a_start, a_end, b_start, b_end)
    result = ~(a_end <= b_start || b_end <= a_start);
end

%% ===================== BUILD CONFLICT GRAPH =====================
fprintf('\n=== BUILDING CONFLICT GRAPH ===\n');

% Initialize adjacency matrix
adj_matrix = zeros(n_classes, n_classes);

% Build edges based on conflicts
for i = 1:n_classes
    for j = i+1:n_classes
        c1 = classes(i, :);
        c2 = classes(j, :);
        
        % Check conflict conditions
        same_instructor = strcmp(c1{3}, c2{3});
        same_section = strcmp(c1{1}, c2{1});
        same_day_overlap = strcmp(c1{4}, c2{4}) && ...
                          overlap(c1{5}, c1{6}, c2{5}, c2{6});
        
        % Add edge if any conflict condition is true
        if same_instructor || same_section || same_day_overlap
            adj_matrix(i, j) = 1;
            adj_matrix(j, i) = 1;
        end
    end
end

% Create graph object
G = graph(adj_matrix, vertices);

fprintf('Conflict Graph Statistics:\n');
fprintf('  Vertices (classes): %d\n', numnodes(G));
fprintf('  Edges (conflicts): %d\n', numedges(G));
fprintf('  Graph density: %.2f%%\n', 100*numedges(G)/(n_classes*(n_classes-1)/2));

%% ===================== DSATUR COLORING ALGORITHM =====================
fprintf('\n=== DSATUR GRAPH COLORING ===\n');

function [coloring, chromatic_num] = dsatur_coloring(adj_matrix)
    % DSATUR algorithm for graph coloring
    n = size(adj_matrix, 1);
    coloring = zeros(1, n);  % 0 means uncolored
    saturation = zeros(1, n);
    degrees = sum(adj_matrix, 2);
    
    % Find vertex with maximum degree to color first
    [~, first_vertex] = max(degrees);
    coloring(first_vertex) = 1;
    colored_count = 1;
    
    % Helper function to find available color for a vertex
    function color = available_color(v, coloring, adj_matrix)
        neighbors = find(adj_matrix(v, :));
        neighbor_colors = unique(coloring(neighbors(coloring(neighbors) > 0)));
        color = 1;
        while ismember(color, neighbor_colors)
            color = color + 1;
        end
    end
    
    % Main DSATUR loop
    while colored_count < n
        % Update saturation degrees for uncolored vertices
        uncolored = find(coloring == 0);
        for v = uncolored
            neighbors = find(adj_matrix(v, :));
            colored_neighbors = neighbors(coloring(neighbors) > 0);
            saturation(v) = length(unique(coloring(colored_neighbors)));
        end
        
        % Find vertex with maximum saturation
        max_sat = max(saturation(uncolored));
        candidates = uncolored(saturation(uncolored) == max_sat);
        
        % Break ties using degree
        if length(candidates) > 1
            [~, idx] = max(degrees(candidates));
            selected = candidates(idx);
        else
            selected = candidates(1);
        end
        
        % Assign smallest available color
        coloring(selected) = available_color(selected, coloring, adj_matrix);
        colored_count = colored_count + 1;
    end
    
    chromatic_num = max(coloring);
end

% Apply DSATUR coloring
[time_slots, chromatic_number] = dsatur_coloring(adj_matrix);

fprintf('DSATUR Results:\n');
fprintf('  Chromatic Number (minimum time slots): %d\n', chromatic_number);
fprintf('  All %d classes assigned to time slots\n', n_classes);

%% ===================== ROOM ASSIGNMENT =====================
fprintf('\n=== ROOM ASSIGNMENT ===\n');

% Assign rooms to classes based on time slots
room_assignment = cell(n_classes, 1);

for slot = 1:chromatic_number
    slot_classes = find(time_slots == slot);
    
    for i = 1:length(slot_classes)
        class_idx = slot_classes(i);
        room_idx = mod(i-1, n_rooms) + 1;  % Round-robin assignment
        room_assignment{class_idx} = room_names{room_idx};
    end
end

%% ===================== PRINT TIME SLOT ASSIGNMENTS =====================
fprintf('\n=== CLASS -> TIME SLOT ASSIGNMENT ===\n');
fprintf('%-25s %-10s\n', 'Class', 'Time Slot');
fprintf('%s\n', repmat('-', 1, 35));

for i = 1:n_classes
    fprintf('%-25s Slot %d\n', vertices{i}, time_slots(i));
end

%% ===================== PRINT ROOM ASSIGNMENTS =====================
fprintf('\n=== CLASS -> ROOM ASSIGNMENT ===\n');
fprintf('%-25s %-10s\n', 'Class', 'Room');
fprintf('%s\n', repmat('-', 1, 35));

for i = 1:n_classes
    fprintf('%-25s %s\n', vertices{i}, room_assignment{i});
end

%% ===================== VISUALIZATION =====================
fprintf('\n=== GENERATING VISUALIZATIONS ===\n');

% Figure 1: Conflict Graph with DSATUR Coloring
figure('Position', [100, 100, 1200, 800]);

% Create custom colormap for time slots
colors = lines(chromatic_number);
node_colors = colors(time_slots, :);

% Plot the graph
subplot(1,2,1);
h1 = plot(G, 'Layout', 'force', 'UseGravity', true, ...
    'NodeColor', node_colors, 'MarkerSize', 8, 'NodeLabel', {});
title({'Conflict Graph with DSATUR Coloring'; ...
    sprintf('Vertices: %d, Edges: %d, Chromatic Number: %d', ...
    numnodes(G), numedges(G), chromatic_number)});

% Add colorbar
colormap(gca, colors);
cbar = colorbar;
cbar.Ticks = 1:chromatic_number;
cbar.TickLabels = arrayfun(@(x) sprintf('Slot %d', x), 1:chromatic_number, 'UniformOutput', false);
cbar.Label.String = 'Time Slot Assignment';

% Figure 2: Degree Distribution
subplot(1,2,2);
degrees = degree(G);
histogram(degrees, 'FaceColor', [0.2 0.6 1], 'EdgeColor', 'black');
xlabel('Degree (Number of Conflicts)');
ylabel('Frequency');
title('Conflict Graph Degree Distribution');
grid on;

sgtitle('BS Mathematics - Applied Statistics Conflict Graph Analysis');

% Figure 3: Room Assignment Distribution
figure('Position', [100, 100, 1000, 500]);
room_counts = zeros(1, n_rooms);
for i = 1:n_classes
    room_idx = find(strcmp(room_names, room_assignment{i}));
    room_counts(room_idx) = room_counts(room_idx) + 1;
end

bar(room_counts, 'FaceColor', [1 0.4 0.4]);
set(gca, 'XTick', 1:n_rooms, 'XTickLabel', room_names);
xlabel('Room');
ylabel('Number of Classes Assigned');
title('Room Assignment Distribution');
grid on;

% Rotate x-axis labels for better readability
xtickangle(45);

%% ===================== SCHEDULE SUMMARY TABLE =====================
fprintf('\n=== COMPLETE SCHEDULE SUMMARY ===\n');
fprintf('%-5s %-6s %-8s %-12s %-5s %-6s %-6s %-6s %-8s\n', ...
    'Idx', 'Sec', 'Subject', 'Instructor', 'Day', 'Start', 'End', 'Slot', 'Room');
fprintf('%s\n', repmat('-', 1, 75));

for i = 1:min(n_classes, 82)  
    fprintf('%-5d %-6s %-8s %-12s %-5s %-6.1f %-6.1f %-6d %-8s\n', ...
        i, classes{i,1}, classes{i,2}, classes{i,3}, classes{i,4}, ...
        classes{i,5}, classes{i,6}, time_slots(i), room_assignment{i});
end


%% ===================== EXPORT RESULTS =====================
% Save results to a text file
filename = sprintf('schedule_results_%s.txt', datestr(now, 'yyyymmdd_HHMMSS'));
fid = fopen(filename, 'w');

fprintf(fid, 'CLASS SCHEDULING RESULTS - BS MATHEMATICS\n');
fprintf(fid, 'Generated: %s\n\n', datestr(now));
fprintf(fid, 'Chromatic Number: %d\n\n', chromatic_number);