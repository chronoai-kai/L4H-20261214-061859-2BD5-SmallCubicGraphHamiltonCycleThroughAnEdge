import Mathlib

open SimpleGraph

def graphCubic {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∀ v : Fin n, (G.neighborSet v).ncard = 3

def edgeHasHamiltonCycle {n : ℕ} (G : SimpleGraph (Fin n)) (f : Sym2 (Fin n)) : Prop :=
  ∃ v, ∃ p : G.Walk v v, p.IsHamiltonianCycle ∧ f ∈ p.edges

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)), n ≤ 8 → graphCubic G →
    G.Connected → (∀ u v, G.Adj u v → ¬ G.IsBridge s(u, v)) →
      ∀ f ∈ G.edgeSet, edgeHasHamiltonCycle G f
