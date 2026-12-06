% make_matlab_reference() - save what MATLAB pop_biopac returns for the test file
%
% Usage: >> make_matlab_reference   % EEGLAB and this plugin must be on the path
%
% Writes tests/data/matlab_reference.mat, which the Python test compares with
% the output of eeglab_plugin_biopac.pop_biopac. Run it again after a change
% to pop_biopac.m and commit the new file.

function make_matlab_reference

here = fileparts(mfilename('fullpath'));
EEG = pop_biopac(fullfile(here, 'data', 'biopac_export_2s.mat'));
ref.data   = double(EEG.data);
ref.class  = class(EEG.data);
ref.srate  = EEG.srate;
ref.nbchan = EEG.nbchan;
ref.pnts   = EEG.pnts;
ref.trials = EEG.trials;
ref.xmin   = EEG.xmin;
ref.xmax   = EEG.xmax;
ref.times  = EEG.times;
ref.labels = { EEG.chanlocs.labels };
ref.matlab = version;
ref.eeglab = eeg_getversion;
save(fullfile(here, 'data', 'matlab_reference.mat'), '-struct', 'ref', '-v7');
