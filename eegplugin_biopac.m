% eegplugin_biopac() - EEGLAB plugin for importing BIOPAC MATLAB data files.
%
% Usage:
%   >> eegplugin_biopac(fig, trystrs, catchstrs);
%
% Inputs:
%   fig        - [integer]  EEGLAB figure
%   trystrs    - [struct] "try" strings for menu callbacks.
%   catchstrs  - [struct] "catch" strings for menu callbacks.
%
% Notes:
%   This plugin adds File > Import data > From BIOPAC MATLAB files. The Python
%   version for EEGPrep is in the folder eeglab_plugin_biopac of the same
%   repository.
%
% Author: Arnaud Delorme (SCCN, UCSD)
%
% See also: pop_biopac()

% Copyright (C) 2003 Arnaud Delorme, Salk Institute, arno@salk.edu
%
% This program is free software; you can redistribute it and/or modify
% it under the terms of the GNU General Public License as published by
% the Free Software Foundation; either version 2 of the License, or
% (at your option) any later version.
%
% This program is distributed in the hope that it will be useful,
% but WITHOUT ANY WARRANTY; without even the implied warranty of
% MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
% GNU General Public License for more details.
%
% You should have received a copy of the GNU General Public License
% along with this program; if not, write to the Free Software
% Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA

function vers = eegplugin_biopac(fig, trystrs, catchstrs)

    vers = 'biopac1.1';
    if nargin < 3
        error('eegplugin_biopac requires 3 arguments');
    end;
    
    % add folder to path
    % ------------------
    if exist('readbdf', 'file')
        p = which('eegplugin_biopac.m');
        p = p(1:findstr(p,'eegplugin_biopac.m')-1);
        addpath(p);
    end;
    
    % find import data menu
    % ---------------------
    menu = findobj(fig, 'tag', 'import data');
    
    % menu callbacks
    % --------------
    comcnt = [ trystrs.no_check '[EEG LASTCOM] = pop_biopac;' catchstrs.new_and_hist ];
    
    % create menus
    % ------------
    uimenu( menu, 'label', 'From BIOPAC MATLAB files', 'callback', comcnt, 'separator', 'on');
