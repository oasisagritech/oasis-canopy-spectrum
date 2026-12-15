# Canopy Spectrum · software checks

15 December 2026 · Stage: Concept (TRL 2). These are software checks on synthetic data, not a hardware or field result.

**Tested function** — Red to far-red ratio. All inputs are synthetic.

## Result

9 automated tests passed. A synthetic example gave a ratio of 0.7 and 5 mm internode gain. The browser calculation and Python agreed on 300 generated inputs. Allocation and the separate blocked trial summary ran from the command line.

## Repeat the run

Run from this project directory using Python 3.13 and pytest. Use NumPy for sensor models and signal simulations, Pillow for AquaGreen, Node.js for browser parity and Drumline, and a C++17 compiler for firmware replay. The combined package includes the tested versions.

```
python -m pytest -q
python analyze.py example.csv
python trial.py allocate --seed 2026
python trial.py summarize synthetic-trial.csv
```

## Evidence still needed

Compare with a spectral reference before a spacing trial.

Base revision before this release: [ef17e96f6b](https://github.com/oasisagritech/oasis-canopy-spectrum/commit/ef17e96f6bc03cda51ef09de762154e606554aa7). See [test log](software-evidence/run.txt).
