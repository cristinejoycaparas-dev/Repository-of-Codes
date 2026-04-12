# Repository-of-Codes
This repository contains all MATLAB and SageMath codes, their results, and the dataset used in this study by Group 8 of AS3B, required for our FCO in mathematical modeling.

#A Graph Theoretic Mathematical Model for Class Scheduling and Room Recommendation of College of Science in Federizo Hall during the 1st Semester A.Y. 2025-2026
### Mathematical Model FCO - BSM AS 3B

## Project Overview
This project explores various concepts in both graph theory and mathematical modeling. It focuses on the scheduling problem, which is often referred to as an optimization problem. The graph-theoretic approach involves techniques such as conflict graphs, bipartite matching, and the DSATUR algorithm. Additionally, this paper employs binary integer programming as an optimization method to enhance the scheduling of the BS in Mathematics program.

# Class Scheduling and Room Assignment Using Graph Theory

This project solves a university class scheduling problem using **graph theory and math model**.  
Two independent implementations are provided:

- **SageMath** (Python‑based) – builds a conflict graph, colors it with the DSATUR heuristic, and assigns rooms in a round‑robin fashion.
- **MATLAB** – implements the same DSATUR coloring, used optimizations, solves binary linear programming, produces several plots, and exports a detailed schedule table.

Both implementations read the same hard‑coded dataset of classes (section, subject, instructor, day, start time, end time) and a list of available rooms.  
A conflict graph is built where vertices are classes and an edge is added if two classes conflict (same instructor, same section, or same day with overlapping time intervals).  
The **chromatic number** of this graph gives the minimum number of time slots needed.  
Rooms are then assigned to classes in each time slot (SageMath uses a round‑robin assignment; MATLAB offers a basic round‑robin assignment that can be extended to respect room types).

---

## How to Install Dependencies

### SageMath Version
- **SageMath** is required (version 10.8).  
  The code runs in a Jupyter notebook (`.ipynb`) and uses `matplotlib` for plotting.  
  These libraries are included in a standard SageMath installation.  
  To install SageMath, follow the instructions at [https://www.sagemath.org/download.html](https://www.sagemath.org/download.html).  
  Alternatively, this project runs the notebook on **CoCalc** or using a Docker container with SageMath.

### MATLAB Version
- **MATLAB R2025b** (the code uses `graph` objects and `containers.Map`).  
  No additional toolboxes are required – only core MATLAB.

---

## How to Run

### SageMath Version
1. Open the Jupyter notebook `Creating Graphs.ipynb`.
2. Run all cells sequentially.
3. The output includes:
   - Chromatic number printed to the console.
   - A plot of the conflict graph with vertex colors representing time slots.
   - A list of class → room assignments (printed below the plot).

### MATLAB Version
1. Open the script `class_scheduling.m` in MATLAB.
2. Run the script (click “Run”).
3. The script will:
   - Build the conflict graph and compute the chromatic number (displayed in the command window).
   - Generate three figures:
     - Conflict graph with DSATUR coloring.
     - Degree distribution histogram.
     - Room assignment distribution bar chart.
   - Print a complete schedule table (class, time slot, room) to the command window.
   - Export a text file `schedule_results_YYYYMMDD_HHMMSS.txt` with all results.

---

## Output Files Generated

### SageMath Output
| File / Output                | Description                                                       |
|------------------------------|-------------------------------------------------------------------|
| Console output               | Chromatic number (minimum time slots)                             |
| Console output               | List of class → room assignments (round‑robin)                    |
| Interactive figure           | Conflict graph with DSATUR coloring (vertex colors = time slots)  |

### MATLAB Output
| File / Output                               | Description                                                       |
|---------------------------------------------|-------------------------------------------------------------------|
| Command window                              | Chromatic number, conflict graph statistics, complete schedule    |
| `schedule_results_YYYYMMDD_HHMMSS.txt`      | Full schedule (class index, section, subject, instructor, day, start, end, time slot, room) |
| Figure 1 (two subplots)                     | Conflict graph with DSATUR coloring (left) and degree distribution histogram (right) |
| Figure 2                                    | Bar chart of room assignment distribution (how many classes per room) |

---

## Folder Structure

- `outputs/plots/` — Generated figures (.png)
