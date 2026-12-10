import Mathlib

open Polynomial SimpleGraph
open scoped BigOperators

/-- The middle vertex lies on a shortest path between the other two vertices. -/
def RatherGP.OnGeodesic {V : Type*} (G : SimpleGraph V) (u v w : V) : Prop :=
  G.dist u v + G.dist v w = G.dist u w

/-- Among three distinct selected vertices, none lies on a shortest path between the others. -/
def RatherGP.IsGeneralPosition {V : Type*} (G : SimpleGraph V) (S : Finset V) : Prop :=
  ∀ u ∈ S, ∀ v ∈ S, ∀ w ∈ S, u ≠ v → v ≠ w → u ≠ w → ¬ RatherGP.OnGeodesic G u v w

open Classical in
/-- The number of general position subsets of size k. -/
noncomputable def RatherGP.alpha {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (k : ℕ) : ℕ :=
  ((Finset.univ : Finset (Finset V)).filter fun S =>
    S.card = k ∧ RatherGP.IsGeneralPosition G S).card

/-- The generating polynomial for general position subsets, counted by size. -/
noncomputable def RatherGP.psi {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : ℤ[X] :=
  ∑ k ∈ Finset.range (Fintype.card V + 1), C (RatherGP.alpha G k : ℤ) * X ^ k

/-- The general position polynomial has only real zeros. -/
def RatherGP.IsRealRooted {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : Prop :=
  ∀ z : ℂ, aeval z (RatherGP.psi G) = 0 → z.im = 0

/-- The connected-graph classification for Rather, arXiv:2603.06930v3, §8, item 1. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V), Nonempty V → G.Connected →
    (RatherGP.IsRealRooted G ↔ G = ⊤)
