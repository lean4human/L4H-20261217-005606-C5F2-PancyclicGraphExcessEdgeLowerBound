import Mathlib

/-- Erdős's stopping rule for iterated natural logarithms, used for n ≥ 3. -/
private noncomputable def erdos1016LogStar (n : ℕ) : ℕ :=
  sInf {k : ℕ |
    1 < Nat.iterate Real.log k (n : ℝ) ∧
      Nat.iterate Real.log k (n : ℝ) ≤ Real.exp 1}

/-- Each length from 3 through n occurs as a simple cycle. -/
private def erdos1016Pancyclic {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∀ k : ℕ, 3 ≤ k → k ≤ n →
    ∃ (v : Fin n) (p : G.Walk v v), p.IsCycle ∧ p.length = k

/-- A uniform lower bound on the number of edges in excess of the spanning cycle. -/
def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 ≤ C ∧
    ∀ (n : ℕ) (G : SimpleGraph (Fin n)), 3 ≤ n → erdos1016Pancyclic G →
      Real.logb 2 (n : ℝ) + (erdos1016LogStar n : ℝ) - C ≤
        (G.edgeSet.ncard : ℝ) - (n : ℝ)
