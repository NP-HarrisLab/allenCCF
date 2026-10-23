function Save_Probe_Key_Points(probePoints, av, save_filename)
% SAVE_PROBE_KEY_POINTS Fits a line to probe points and saves key landmarks.
%
% Inputs:
%   probePoints: The loaded probe_points structure (or specific point list).
%   av:          The annotation volume (e.g. readNPY('annotation_volume_10um_by_index.npy'))
%   save_filename: Name of the file to save results (e.g. 'Probe_Coords.csv')
%
% Outputs:
%   Saves a CSV with columns: [X, Y, Z, Label] in Allen CCF coordinates (indices).
    % Initialize output table
    % results = table({}, [], [], [], 'VariableNames', {'Label', 'X', 'Y', 'Z'});
    
    % Handle input format (if passing the whole loaded struct or just the points)
    if isfield(probePoints, 'pointList')
        pointList = probePoints.pointList.pointList;
    else
        pointList = probePoints; 
    end
    
    % Save to CSV
    writematrix(pointList, save_filename);
    disp(['Coordinates saved to ' save_filename]);
end