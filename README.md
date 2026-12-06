# Programmable Sequence Detector Using Verilog

A parameterized, programmable serial sequence detector designed using Verilog HDL, functionally verified through simulation, and taken through an RTL-to-GDS implementation flow using **Compcarta Ignitor and Catalyzer**.

## 1. Project Overview

Sequence detectors are digital circuits that monitor a serial input stream and identify a predefined bit pattern. This project implements a programmable sequence detector that allows the target pattern to be loaded dynamically rather than being permanently fixed in the design.

The design uses Verilog HDL and includes functional verification, design checks, synthesis, test-pattern generation, and physical-design implementation stages.

## 2. Design Specifications

| Parameter | Configuration |
|---|---|
| Design | Programmable serial sequence detector |
| HDL | Verilog |
| Sequence length | 4 bits |
| Initial pattern | `1011` |
| Input stream | `1011011001011100` |
| Detection mode | Overlapping sequence detection |
| Design flow | Compcarta Ignitor and Catalyzer |

### Key Features

- Programmable sequence loading.
- Serial input monitoring.
- Pattern comparison and detection.
- Support for overlapping sequence detection.
- Functional verification using a Verilog testbench.

## 3. Design Architecture

The detector accepts a serial input stream and compares the incoming bits against the currently selected sequence.

The design uses shift-register-based data handling, comparison logic, and a validity mechanism to determine when a complete sequence has been received.

The target sequence can be loaded through the pattern-loading interface, allowing the detector to be reconfigured without changing the RTL source code.

## 4. Functional Verification

The design was tested using a Verilog testbench with the following configuration:

- Initial pattern: `1011`
- Input stream: `1011011001011100`
- Expected detections: 3

The simulation produced three sequence detections, with zero comparison errors reported in the simulation results.

### Simulation Output

![Simulation output](Programmable_Sequence_Detector/simulation/ignitor_output.png)

## 5. Verification and Design Analysis

The design was taken through the following checks and analysis stages using the Compcarta flow:

- **Lint checking:** RTL coding and structural checks.
- **CDC checking:** Clock-domain crossing analysis.
- **Synthesis:** RTL conversion into a synthesized logic representation.
- **ATPG:** Automatic test-pattern generation and fault analysis.

### Verification Evidence

| Stage | Evidence |
|---|---|
| Lint analysis | `lint_check.png` |
| CDC analysis | `cdc_check.png` |
| Synthesis | `synthesis_report.png` |
| ATPG analysis | `atpg_report.png` |
| Pattern information | `pattern_list.png` |

### ATPG Results

The reported ATPG results included:

- Detected fault coverage: **85.9%**
- ATPG-UNT: **14.1%**
- Generated test patterns: **11**

These values represent the results reported by the implementation run. ATPG-UNT faults were not classified as detected, so the reported coverage should not be interpreted as complete fault coverage.

## 6. RTL-to-GDS Physical Design Flow

The design was further processed through the physical-design stages available in the Compcarta Catalyzer flow.

The implementation stages included:

1. Floorplanning
2. Placement
3. Clock Tree Synthesis (CTS)
4. Routing
5. GDS layout generation

### Physical Design Results

**Floorplanning**

![Floorplanning](Programmable_Sequence_Detector/physical%20design/floor_planning.png)

**Clock Tree Synthesis**

![CTS](Programmable_Sequence_Detector/physical%20design/CTS_view.png)

**Routing**

![Routing](Programmable_Sequence_Detector/physical%20design/routing_view.png)

**GDS Layout**

![GDS Layout](Programmable_Sequence_Detector/physical%20design/gds_layout.png)

**Cone of View**

![Cone of View](Programmable_Sequence_Detector/physical%20design/cone_of_view.png)

## 7. Tools and Technologies

- Verilog HDL
- Compcarta Ignitor
- Compcarta Catalyzer
- RTL simulation and functional verification
- Lint and CDC analysis
- Logic synthesis and ATPG
- Physical design and GDS generation

## 8. Repository Structure

```text
Programmable-Sequence-Detector/
│
├── README.md
├── .gitignore
│
└── Programmable_Sequence_Detector/
    ├── rtl/
    │   └── sequence_detector.v
    │
    ├── testbench/
    │   └── sequence_detector_tb.v
    │
    ├── simulation/
    │   └── ignitor_output.png
    │
    ├── verification/
    │   ├── lint_check.png
    │   ├── cdc_check.png
    │   ├── synthesis_report.png
    │   ├── atpg_report.png
    │   └── pattern_list.png
    │
    ├── physical design/
    │   ├── floor_planning.png
    │   ├── CTS_view.png
    │   ├── routing_view.png
    │   ├── cone_of_view.png
    │   └── gds_layout.png
    │
    └── documentation/
        └── project_report.pdf
```

## 9. Learning Outcomes

Through this project, I gained practical experience in:

- Designing programmable digital systems using Verilog HDL.
- Developing and verifying a serial sequence detector.
- Understanding RTL simulation and debugging.
- Performing lint and CDC checks.
- Understanding synthesis and ATPG workflows.
- Exploring the RTL-to-GDS physical-design process.

## 10. Future Scope

- Implementing and testing the design on an FPGA development board.
- Extending the detector to support configurable sequence lengths.
- Exploring different FSM-based implementation architectures.
- Improving verification coverage with additional test cases.

---

**Project focus:** Digital Design | Verilog HDL | Functional Verification | DFT | VLSI Physical Design

*This repository documents the RTL design, verification evidence, and implementation results of an academic digital-design project.*
