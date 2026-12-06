"""Python port of pop_biopac.m (same repository)."""

from __future__ import annotations

from pathlib import Path
from typing import Any

import numpy as np
import scipy.io as sio
from eegprep.functions.adminfunc.eeg_checkset import eeg_checkset
from eegprep.functions.popfunc.eeg_emptyset import eeg_emptyset

# Samples per second for one sample interval (isi) of 1 in each unit AcqKnowledge writes.
_SAMPLES_PER_SECOND = {"ms": 1000.0, "s": 1.0}


def pop_biopac(filename: str | Path, *, return_com: bool = False) -> dict[str, Any] | tuple[dict[str, Any], str]:
    """Import a BIOPAC AcqKnowledge MATLAB (.mat) export.

    Args:
        filename: File saved from AcqKnowledge with "Save as" and the MATLAB
            format. It holds the variables ``data`` (samples by channels),
            ``labels``, ``isi`` (sample interval) and ``isi_units``.
        return_com: Also return the command that repeats this import.

    Returns:
        The EEG dataset, or ``(EEG, command)`` with ``return_com``.

    Notes:
        The data keep the unit of the recording (``units`` in the file); nothing
        is rescaled. BIOPAC ``.acq`` files are read with ``pop_biosig`` instead.
    """
    export = sio.loadmat(str(filename))
    unit = str(np.squeeze(export["isi_units"])).lower()
    if unit not in _SAMPLES_PER_SECOND:
        raise ValueError(f"Unknown unit {unit!r} for the sample interval (isi_units)")

    EEG = eeg_emptyset()
    EEG["data"] = np.ascontiguousarray(export["data"].T)
    # AcqKnowledge pads the labels with null characters; MATLAB's deblank removes those and trailing blanks.
    EEG["chanlocs"] = [{"labels": str(label).rstrip(" \t\r\n\x00")} for label in export["labels"]]
    EEG["srate"] = _SAMPLES_PER_SECOND[unit] / float(np.squeeze(export["isi"]))
    EEG["nbchan"], EEG["pnts"] = EEG["data"].shape
    EEG["trials"] = 1
    EEG = eeg_checkset(EEG)

    command = f"EEG = pop_biopac('{filename}');"
    return (EEG, command) if return_com else EEG
