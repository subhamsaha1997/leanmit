"""Regenerate the illustrative white-background plot (requires Matplotlib)."""
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

fig, ax = plt.subplots(figsize=(6.4, 3.1))
x = [100, 200, 400, 800, 1600]
ax.plot(x, [.41, .33, .28, .25, .23], color="#263B50",
        marker="o", label="Baseline", lw=2)
ax.plot(x, [.38, .28, .20, .15, .12], color="#750014",
        marker="s", label="Proposed", lw=2)
ax.set_xscale("log", base=2)
ax.set_xticks(x, labels=[str(n) for n in x])
ax.set(xlabel="Number of observations", ylabel="Prediction error", ylim=(.08, .45))
ax.spines[["top", "right"]].set_visible(False)
ax.grid(axis="y", color="#E5E1DD", lw=.7)
ax.set_axisbelow(True)
ax.legend(frameon=False)
fig.tight_layout(pad=.9)
fig.savefig(Path(__file__).with_suffix(".pdf"), facecolor="white",
            metadata={"CreationDate": None})
