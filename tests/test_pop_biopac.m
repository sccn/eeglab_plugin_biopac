% test_pop_biopac() - check pop_biopac on a real AcqKnowledge MATLAB export
%
% Usage: >> test_pop_biopac   % EEGLAB and this plugin must be on the path
%
% The data file is the first 2 seconds of the phys2bids test recording
% Test_belt_pulse_multifreq.mat (6 channels at 10 kHz, see tests/data/README.md).

function test_pop_biopac

testFile = fullfile(fileparts(mfilename('fullpath')), 'data', 'biopac_export_2s.mat');
[EEG, com] = pop_biopac(testFile);
raw = load('-mat', testFile);

% a dataset that is complete without a later call to eeg_checkset
assert(EEG.nbchan == 6, 'nbchan is %d', EEG.nbchan);
assert(EEG.pnts == 20000, 'pnts is %d', EEG.pnts);
assert(EEG.trials == 1, 'trials is %d', EEG.trials);
assert(EEG.srate == 10000, 'srate is %g', EEG.srate);
assert(EEG.xmin == 0 && abs(EEG.xmax - 1.9999) < 1e-9, 'xmax is %g', EEG.xmax);
assert(isequal(size(EEG.data), [6 20000]));
assert(isequal(single(EEG.data), single(raw.data')), 'the data are not those of the file');

% AcqKnowledge pads the labels with null characters
assert(strcmp(EEG.chanlocs(1).labels, 'RESP - RSP100C'), 'label 1 is [%s]', EEG.chanlocs(1).labels);
assert(strcmp(EEG.chanlocs(3).labels, 'MR TRIGGER - Custom, HLT100C - A 5'));
assert(strcmp(EEG.chanlocs(6).labels, 'O2'));

assert(strcmp(com, sprintf('EEG = pop_biopac(''%s'');', testFile)));
fprintf('test_pop_biopac: all checks passed\n');
