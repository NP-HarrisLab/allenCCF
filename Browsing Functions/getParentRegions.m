function parent_regions = getParentRegions(st, regionID)
% getParentRegions: given a structure tree and a region ID, return a
% list of the parent regions for that region, from deepest to highest level

% get the path of structure IDs
id_path = st(st.id == regionID,:).structure_id_path;

% parse the path string
id_path_array = strsplit(id_path{1}, '/');
id_path_array = id_path_array(2:end-2); % remove first and last empty elements and self
if ~isempty(id_path_array)
    % convert string IDs to numbers
    parent_ids = cellfun(@str2num, id_path_array);
    
    % get the acronyms for each parent ID
    parent_acronyms = cell(length(parent_ids), 1);
    for i = 1:length(parent_ids)
        parent_acronyms{i} = st.acronym{st.id == parent_ids(i)};
    end
    
    % reverse the order to go from deep to high
    parent_regions = flip(parent_acronyms);
else
    parent_regions = {};
end

end
