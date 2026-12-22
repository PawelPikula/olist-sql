# Tworzy wykresy do README z plików w folderze wyniki/
import pandas as pd
import matplotlib.pyplot as plt

plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})

m = pd.read_csv("wyniki/03_sprzedaz_miesieczna.csv", parse_dates=["miesiac"])
fig, ax = plt.subplots(figsize=(9, 4))
ax.plot(m.miesiac, m.przychod_brl / 1000, marker="o", color="#1F3A5F")
nov = m[m.miesiac == "2017-11-01"]
ax.annotate("Black Friday (XI 2017)", (nov.miesiac.iloc[0], nov.przychod_brl.iloc[0] / 1000),
            xytext=(12, -12), textcoords="offset points", fontsize=10)
ax.set_ylabel("Przychód (tys. BRL)")
ax.set_title("Miesięczny przychód z dostarczonych zamówień", loc="left", fontweight="bold", pad=12)
ax.grid(axis="y", alpha=0.3)
fig.tight_layout()
fig.savefig("wykresy/sprzedaz_miesieczna.png", dpi=150)

d = pd.read_csv("wyniki/05_opoznienia_oceny.csv")
d["grupa"] = d.grupa.str[3:]
fig, ax = plt.subplots(figsize=(8, 4))
bars = ax.bar(d.grupa, d.srednia_ocena, color=["#2E7D5B", "#E0A030", "#D9662B", "#B33A3A"])
ax.bar_label(bars, fmt="%.2f")
ax.set_ylim(0, 5)
ax.set_ylabel("Średnia ocena (1-5)")
ax.set_title("Średnia ocena klienta a opóźnienie dostawy", loc="left", fontweight="bold")
fig.tight_layout()
fig.savefig("wykresy/opoznienia_oceny.png", dpi=150)
