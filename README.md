# 🌧️ Mamdani Type-1 Fuzzy Inference for Rainfall Intensity (MATLAB)

## 🧭 Overview
This project designs and evaluates **Mamdani Type-1 Fuzzy Inference Systems (FIS)** to predict **rainfall intensity** from meteorological inputs: **temperature, humidity, atmospheric pressure, and wind speed**.  
Three FIS variants are implemented and compared:

- **System1** — Mixed membership functions (Triangular/Gaussian/Trapezoidal) with a 34-rule base derived from literature.  
- **System2** — All-Gaussian membership functions.  
- **System3** — All-Trapezoidal membership functions + minor rule tweaks.

Multiple **defuzzification methods** are benchmarked (Centroid, Bisector, MOM, SOM, LOM) using a cleaned validation dataset.

---

## ⚙️ Core Features
- **Three FIS designs** (System1/2/3) for ablation-style comparison.
- **34 expert rules** based on prior rainfall studies and domain heuristics.
- **Defuzzifier comparison**: centroid (default), bisector, MOM, SOM, LOM.
- **Data pipeline**: preprocessing script → cleaned CSV → batch validation script.
- **Evaluation metrics**: simple accuracy over labelled samples; qualitative surface checks.

---

## 🚀 How to Run

> Prerequisites: **MATLAB** with **Fuzzy Logic Toolbox**.

### 1) Preprocess the dataset
The `weather_classification_data.csv` is the dataset for this project.

```bash
# In MATLAB Command Window:
>> run('preprocess_weather_data.m')
```

This script will:

- convert units (e.g., wind km/h → m/s),
- clamp/normalize inputs to FIS ranges,
- map categorical labels to rainfall intensity classes,
- output cleaned_weather_data.csv (20 sampled rows by default).

### 2) Validate FIS designs

Run batch evaluation against the cleaned CSV:

```bash
# In MATLAB Command Window:
>> run('validate_fis.m')
```

The script evaluates System1, System2, System3 across the five defuzzifiers, and prints/logs predicted labels.
(If the script exposes parameters, you can set the system/defuzzifier inside it before running.)

### 3) (Optional) Inspect/modify FIS in GUI

Open Fuzzy Logic Designer to explore/adjust MFs, rules, and surfaces:

```bash
# In MATLAB Command Window:
>> fuzzyLogicDesigner
```
---


## 🧠 Key Takeaways

- Mixed MF types (Triangular/Gaussian/Trapezoidal) outperformed uniform MF families in this setup.

- Centroid defuzzification remains a robust default for environmental/continuous outputs.

- Small rule edits (System3) can visibly smooth control surfaces, especially when switching MF families.

- A lightweight data pipeline enables repeatable validation and quick iteration on MFs/rules.
