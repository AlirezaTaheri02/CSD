# ⚙️ Control System Design for Heavy Machine Tool (Lathe Feed Mechanism)

This repository contains the modeling, analysis, and digital controller design for a **lathe machine feed mechanism**, developed as part of the *Control System Design (CSD) course project*.

---

## Overview

The project focuses on the **design and implementation of a precise position control system** for the feed screw mechanism of a heavy machine tool.  
The system was modeled from the ground up — from **mechanical dynamics and gear interactions** to **controller synthesis and digital implementation**.

**🎯 Main objectives:**
- Derive the dynamic equations and transfer function of the feed mechanism.  
- Design smooth and stable motion with **no overshoot**, ensuring dimensional accuracy.  
- Evaluate system robustness using **Root Locus**, **Bode**, and **Nichols** charts.  
- Implement and test a **digital PID controller** using **Zero-Order-Hold (ZOH)** discretization in MATLAB/Simulink.

---

## 🧠 Methodology

1. **System Modeling**
   - Derived the dynamic model of the lathe feed screw mechanism, incorporating gear and shaft dynamics.  
   - Established the relationship between input torque and screw displacement.  
   - Defined operational constraints for industrial-grade motion smoothness.

2. **🎛️ Controller Design**
   - Designed multiple control schemes: **PID**, **Lead-Lag**, and **Root-Locus-based controllers**.  
   - Determined the **optimal PID configuration** achieving **zero overshoot** for safety-critical precision.

3. **Frequency Domain Analysis**
   - Conducted **Bode** and **Nichols** analyses to assess phase/gain margins.  
   - Evaluated system robustness under parameter variation and time delays.

4. **💻 Digital Implementation**
   - Discretized the selected PID controller using **Zero-Order-Hold (ZOH)**.  
   - Implemented and simulated the digital control system in **MATLAB/Simulink (Simscape)**.

---

## 🧮 Tools & Technologies
| Software | Purpose |
|-----------|----------|
| MATLAB & Simulink | Modeling, simulation, and control design |
| Simscape | Physical system simulation |
| Control System Toolbox | Frequency domain and time response analysis |

---

## 📊 Simulation Results

| Image file (assets/) | Tags | Caption |
|---|---:|---|
| `root_locus_analysis.png` | `Root-Locus`, `PID`, `lathe`, `control-design` | Root locus plot showing closed-loop pole placement for stability tuning. |
| `bode_plot_analysis.png` | `Bode`, `robustness`, `frequency-domain` | Bode magnitude and phase plots illustrating gain/phase margins and system robustness. |
| `nichols_chart.png` | `Nichols`, `stability`, `sensitivity` | Nichols chart used to verify robustness under delay-induced phase changes. |
| `simulink_response.png` | `simulation`, `response`, `digital-controller` | Step response comparison of analog vs. digital controller implementation in Simulink. |

---

### Inline Images with Captions

#### 🔹 Root Locus Analysis
<figure>
  <img src="assets/root_locus_analysis.png" alt="Root locus plot for lathe machine control" />
  <figcaption><strong>Root Locus</strong> — Closed-loop pole tuning for desired transient response and stability.</figcaption>
</figure>

#### 🔹 Bode and Nichols Plots
<figure>
  <img src="assets/bode_plot_analysis.png" alt="Bode plot analysis" />
  <figcaption><strong>Bode Plot</strong> — Evaluating frequency response and phase margins.</figcaption>
</figure>

<figure>
  <img src="assets/nichols_chart.png" alt="Nichols chart analysis" />
  <figcaption><strong>Nichols Chart</strong> — Verifying robustness to gain and phase variations.</figcaption>
</figure>

#### 🔹 Digital Simulation
<figure>
  <img src="assets/simulink_response.png" alt="Simulink response comparison" />
  <figcaption><strong>Simulink Step Response</strong> — Comparing analog and digital PID control performance under disturbances.</figcaption>
</figure>

---

### 2️⃣ File Structure
