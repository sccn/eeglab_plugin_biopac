# biopac: import BIOPAC MATLAB files into EEGLAB and EEGPrep

This repository holds the same plugin for the two platforms:

- **EEGLAB (MATLAB)**: the `.m` files at the root of the repository.
- **EEGPrep (Python)**: the package `eeglab_biopac`. Version 1.1 was first
  published on PyPI as `eeglab_plugin_biopac`, a name that is no longer updated.
  If you installed it, remove it first (`pip uninstall eeglab_plugin_biopac`):
  both packages declare the plugin `biopac`, and EEGPrep warns about the duplicate.

Both import the MATLAB (`.mat`) file that BIOPAC AcqKnowledge writes with
"Save as" and the MATLAB format. The file holds the variables `data`, `labels`,
`isi` (the sample interval) and `isi_units`. To import BIOPAC `.acq` files,
use BIOSIG in both platforms.

## EEGLAB

Install "biopac" from the EEGLAB plugin manager (File > Manage EEGLAB extensions),
or copy this folder into the `plugins` folder of EEGLAB.

```matlab
EEG = pop_biopac('recording.mat');
```

Menu: File > Import data > From BIOPAC MATLAB files.

## EEGPrep

Install "biopac" from the EEGPrep plugin manager, or with pip:

```bash
pip install eeglab_biopac
```

```python
from eeglab_biopac import pop_biopac

EEG = pop_biopac("recording.mat")
```

Menu: File > Import data > From BIOPAC MATLAB files.

## The two versions give the same dataset

`tests/data/biopac_export_2s.mat` is a real AcqKnowledge export (see
`tests/data/README.md`). `tests/test_pop_biopac.m` checks the MATLAB function on
it. `tests/make_matlab_reference.m` saves what MATLAB returns, and
`tests/test_pop_biopac.py` checks that the Python function returns the same
sampling rate, sizes, labels, time axis and data.

```bash
pip install -e ".[test]"
pytest
```

## Versions

- 1.1: `pop_biopac` returns a complete dataset (it calls `eeg_checkset`), removes
  the null characters AcqKnowledge pads the labels with, and refuses an unknown
  `isi_units`. First Python version.
- 1.00: first MATLAB version (2011).

## Licence

BSD 2-Clause, the licence of EEGLAB (see `LICENSE`).
