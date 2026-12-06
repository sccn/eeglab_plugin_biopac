"""pop_biopac against MATLAB on a real AcqKnowledge export, and its registration in EEGPrep."""

from importlib import metadata
from pathlib import Path

import numpy as np
import pytest
import scipy.io as sio
from eegprep.extensions import ExtensionRegistry, ExtensionStatus

from eeglab_plugin_biopac import pop_biopac

DATA = Path(__file__).parent / "data"
EXPORT = DATA / "biopac_export_2s.mat"


def test_same_dataset_as_matlab():
    """tests/data/matlab_reference.mat is what pop_biopac.m returns (tests/make_matlab_reference.m)."""
    ref = sio.loadmat(DATA / "matlab_reference.mat", squeeze_me=True)

    EEG, com = pop_biopac(EXPORT, return_com=True)

    for field in ("srate", "nbchan", "pnts", "trials", "xmin", "xmax"):
        assert EEG[field] == pytest.approx(ref[field], rel=0, abs=1e-12), field
    assert [chan["labels"] for chan in EEG["chanlocs"]] == list(ref["labels"])
    # MATLAB keeps the data in single precision (option_single)
    np.testing.assert_array_equal(np.asarray(EEG["data"], dtype=np.float32), ref["data"].astype(np.float32))
    np.testing.assert_allclose(EEG["times"], ref["times"], rtol=0, atol=1e-9)
    assert com == f"EEG = pop_biopac('{EXPORT}');"


def test_unknown_sample_interval_unit_is_refused(tmp_path):
    export = sio.loadmat(EXPORT)
    export["isi_units"] = "min"
    sio.savemat(tmp_path / "minutes.mat", {k: v for k, v in export.items() if not k.startswith("__")})

    with pytest.raises(ValueError, match="isi_units"):
        pop_biopac(tmp_path / "minutes.mat")


def test_installed_plugin_is_found_by_eegprep():
    registry = ExtensionRegistry(include_bundled=False)
    registry.discover()
    record = registry.get("biopac")

    assert record is not None and record.status == ExtensionStatus.INSTALLED, record and record.errors
    assert record.spec.version == metadata.version("eeglab_plugin_biopac")
    assert [(menu.path, menu.label, menu.action) for menu in record.spec.menus] == [
        (("File", "Import data"), "From BIOPAC MATLAB files", "pop_biopac")
    ]
    assert "import" in record.spec.help_resources[0].read_text().lower()
