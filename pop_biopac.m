% pop_biopac() - Import a BIOPAC AcqKnowledge MATLAB (.mat) export
%
% Usage:
%   >> EEG = pop_biopac;             % an interactive window pops up
%   >> EEG = pop_biopac( filename ); % no pop-up window 
%
% Inputs:
%   filename       - BIOPAC MATLAB file, saved from AcqKnowledge with
%                    "Save as" and the MATLAB format. It contains the
%                    variables data, labels, isi and isi_units.
%                    Use BIOSIG to import BIOPAC .ACQ files.
% Outputs:
%   EEG            - EEGLAB data structure
%
% Author: Arnaud Delorme, SCCN, UCSD, 2011-
%
% See also: eeglab(), pop_biosig()

% Copyright (C) Arnaud Delorme, SCCN, UCSD, 2011-
%
% Redistribution and use in source and binary forms, with or without
% modification, are permitted provided that the following conditions are met:
%
% 1. Redistributions of source code must retain the above copyright notice,
% this list of conditions and the following disclaimer.
%
% 2. Redistributions in binary form must reproduce the above copyright notice,
% this list of conditions and the following disclaimer in the documentation
% and/or other materials provided with the distribution.
%
% THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
% AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
% IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
% ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
% LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
% CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
% SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
% INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
% CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
% ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
% THE POSSIBILITY OF SUCH DAMAGE.

function [EEG, command] = pop_biopac(filename); 
EEG = [];
command = '';

if nargin < 1 
	% ask user
	[filename, filepath] = uigetfile('*.MAT;*.mat', 'Choose a BIOPAC .MAT file -- pop_biopac()'); 
    drawnow;
    
	if filename == 0 return; end;
	filename = [filepath filename];
end;

% load data
% ---------
try
    tmp = load('-mat', filename);
catch, 
    error('Could not read file');
end;

% convert data
% ------------
EEG = eeg_emptyset;
EEG.data = tmp.data';
for index = 1:size(tmp.labels,1)
    EEG.chanlocs(index).labels = deblank(tmp.labels(index,:)); % padded with null characters
end;
if strcmpi(tmp.isi_units, 'ms')
    EEG.srate = 1000/tmp.isi;
elseif strcmpi(tmp.isi_units, 's')
    EEG.srate = 1/tmp.isi;
else
    error('Unknown unit ''%s'' for the sample interval (isi_units)', tmp.isi_units);
end;
EEG.nbchan = size(EEG.data,1);
EEG.pnts   = size(EEG.data,2);
EEG.trials = 1;
EEG = eeg_checkset(EEG);
command = sprintf('EEG = pop_biopac(''%s'');', filename);
