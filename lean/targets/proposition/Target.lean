import Mathlib.Data.Fintype.Prod
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Matrix.Mul

/-- A real matrix has nSSP if the entrywise and commutator equations force
the obstruction matrix to vanish. -/
def koljancicOblakHasNSSP {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∀ X : Matrix (Fin n) (Fin n) ℝ,
    (∀ i j, A i j * X i j = 0) →
    A * X.transpose - X.transpose * A = 0 →
    X = 0

/-- The arc set requires nSSP when every real matrix of exactly that support has nSSP. -/
def koljancicOblakRequiresNSSP {n : ℕ} (arcs : Finset (Fin n × Fin n)) : Prop :=
  ∀ A : Matrix (Fin n) (Fin n) ℝ,
    (∀ i j, A i j ≠ 0 ↔ (i, j) ∈ arcs) →
    koljancicOblakHasNSSP A

/-- For each positive order the proposed lower bound is attained at that same order. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (∀ arcs : Finset (Fin n × Fin n), koljancicOblakRequiresNSSP arcs → 2 * n - 1 ≤ arcs.card) ∧
    ∃ arcs : Finset (Fin n × Fin n), koljancicOblakRequiresNSSP arcs ∧ arcs.card = 2 * n - 1
