import Mathlib

open SimpleGraph Finset
open scoped BigOperators

/-- Delete vertices and retain every edge between survivors. -/
private def deleteVertices {V : Type*} [DecidableEq V]
    (G : SimpleGraph V) (removed : Finset V) : SimpleGraph {v : V // v ∉ removed} :=
  G.induce {v | v ∉ removed}

/-- Exactly the minimum number of vertex deletions leaving an induced tree. -/
private def IsApexTree {V : Type*} [DecidableEq V] (G : SimpleGraph V) (ℓ : ℕ) : Prop :=
  (∃ removed : Finset V, removed.card = ℓ ∧ (deleteVertices G removed).IsTree) ∧
    ∀ removed : Finset V, removed.card < ℓ → ¬ (deleteVertices G removed).IsTree

/-- Sum shortest-path distances over unordered distinct vertex pairs. -/
private noncomputable def wiener {n : ℕ} (G : SimpleGraph (Fin n)) : ℕ :=
  ∑ u : Fin n, ∑ v : Fin n, if u < v then G.dist u v else 0

/-- Increasing edges on consecutive blocks of sizes a, c, and b.
The middle block is the path. Two attachment edges link the cliques to it. -/
private def dumbbellForward (a b c u v : ℕ) : Prop :=
  (u < v ∧ (v < a ∨ (a + c ≤ u ∧ v < a + c + b))) ∨
    (a ≤ u ∧ v < a + c ∧ u + 1 = v) ∨
    (u < a ∧ a = v ∧ 0 < c ∧ u + 1 = v) ∨
    (a ≤ u ∧ u + 1 = a + c ∧ v = a + c ∧ 0 < b)

/-- The source graph on three disjoint vertex blocks. -/
private def dumbbell (a b c : ℕ) : SimpleGraph (Fin (a + c + b)) where
  Adj u v := dumbbellForward a b c u.val v.val ∨ dumbbellForward a b c v.val u.val
  symm := ⟨fun _ _ h => h.symm⟩
  loopless := ⟨by
    intro u
    simp only [or_self, dumbbellForward]
    omega⟩

/-- The balanced dumbbell specified at order n and apex index ℓ. -/
private def balancedDumbbell (n ℓ : ℕ) :
    SimpleGraph (Fin ((ℓ + 1) / 2 + (n - ℓ) + ℓ / 2)) :=
  dumbbell ((ℓ + 1) / 2) (ℓ / 2) (n - ℓ)

/-- The unnumbered conjecture of Knor, Imran, Jamil, and Škrekovski (2020). -/
def wishpool_target_prop : Prop :=
  ∀ (n ℓ : ℕ), 3 ≤ ℓ → ℓ + 1 ≤ n →
    ∀ G : SimpleGraph (Fin n), G.Connected → IsApexTree G ℓ →
      (∀ H : SimpleGraph (Fin n), H.Connected → IsApexTree H ℓ → wiener H ≤ wiener G) →
      Nonempty (G ≃g balancedDumbbell n ℓ)
