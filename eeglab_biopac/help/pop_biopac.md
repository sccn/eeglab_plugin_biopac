# pop_biopac

Import a BIOPAC AcqKnowledge MATLAB (`.mat`) export.

## Usage

```python
EEG = pop_biopac("recording.mat")
EEG, com = pop_biopac("recording.mat", return_com=True)
```

In the EEGPrep window: **File > Import data > From BIOPAC MATLAB files**.

## Input

`filename` is a file saved from AcqKnowledge with "Save as" and the MATLAB
format. It holds the variables `data`, `labels`, `isi` (the sample interval)
and `isi_units` (`ms` or `s`).

## Output

An EEG dataset with one channel per column of `data`, the channel labels of
the file and the sampling rate computed from the sample interval. The data
keep the unit of the recording. Nothing is rescaled.

BIOPAC `.acq` files are not read by this function. Use `pop_biosig` for them.
