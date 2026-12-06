# Test data

`biopac_export_2s.mat` is the first 2 seconds (20,000 samples) of
`Test_belt_pulse_multifreq.mat`, a BIOPAC AcqKnowledge MATLAB export with 6
channels sampled at 10 kHz. The file is a test recording of the phys2bids
project (https://github.com/physiopy/phys2bids), published at
https://osf.io/mc96w (SHA-256 of the full file:
`08d33e992d6d426933780346c3a425b6b246ef4491fea241ce994df9709a2a2c`).
It was cut in MATLAB so that the text variables keep their original bytes:
AcqKnowledge pads the channel labels with null characters.

`matlab_reference.mat` is what `pop_biopac.m` returns for that file, written by
`tests/make_matlab_reference.m` (MATLAB R2022b, single precision data).
