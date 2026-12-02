# dcm_qa_elekta

Elekta GammaPlan. The 153 dose planes descend from 0 to −152 mm. The peak is 65535 × 0.000468040716 = 30.67304832 Gy at NIfTI RAS (18.59188, 24.70357, −29.41406) mm.

Run `./batch.sh` with dcm2niix on PATH, or pass its executable path. The runner populates `In/` from NCI Imaging Data Commons on first use and verifies the SHA-256 on every run. To download only, run `./In/fetch.sh`.

The test converts the RT Dose grid into `Out/` and compares its complete NIfTI and JSON to `Ref/`, ignoring the converter version in the JSON. The reference voxels come from the DICOM pixel array in output axis order. The NIfTI scaling and transforms were checked against DoseGridScaling, PixelSpacing, ImageOrientationPatient, ImagePositionPatient and GridFrameOffsetVector.

SeriesInstanceUID `1.3.6.1.4.1.14519.5.2.1.324778227810006693629648508840410665135`.

## Attribution

Shapey, J., Kujawa, A., Dorent, R., Wang, G., Bisdas, S., Dimitriadis, A., Grishchuck, D., Paddick, I., Kitchen, N., Bradford, R., Saeed, S., Ourselin, S., & Vercauteren, T. (2021). *Segmentation of Vestibular Schwannoma from Magnetic Resonance Imaging: An Open Annotated Dataset and Baseline Algorithm* (version 2) [Data set]. The Cancer Imaging Archive. [Dataset DOI](https://doi.org/10.7937/TCIA.9YTJ-5Q73).

The source DICOM and derived NIfTI and JSON references are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Retain the data citation, license and policy link when redistributing them, identify any modifications, and pass these attribution requirements on to recipients. [TCIA data usage policy](https://www.cancerimagingarchive.net/data-usage-policies-and-restrictions/).

Accessed through NCI Imaging Data Commons. Fedorov et al. (2023), *National Cancer Institute Imaging Data Commons*, RadioGraphics. [IDC publication](https://doi.org/10.1148/rg.230180).
