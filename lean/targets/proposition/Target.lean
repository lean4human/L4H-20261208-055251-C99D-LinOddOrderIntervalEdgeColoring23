import Mathlib

/-- Attainable positive interval edge-coloring spans on the labeled vertex set Fin 23.
Each edge is represented once, by its increasing pair of endpoints. An empty
half-open local interval is permitted, so isolated vertices are allowed. -/
def lin23Attainable (span : ℕ) : Prop :=
  0 < span ∧
    ∃ (edges : Finset (Fin 23 × Fin 23))
      (color : Fin 23 × Fin 23 → ℕ)
      (first stop : Fin 23 → ℕ),
      (∀ e ∈ edges, e.1 < e.2) ∧
      (∀ e ∈ edges, 1 ≤ color e ∧ color e ≤ span) ∧
      (∀ e ∈ edges, ∀ f ∈ edges, ∀ v ∈ ({e.1, e.2} : Finset (Fin 23)),
        v ∈ ({f.1, f.2} : Finset (Fin 23)) → color e = color f → e = f) ∧
      (∀ t : ℕ, 1 ≤ t → t ≤ span → ∃ e ∈ edges, color e = t) ∧
      (∀ v : Fin 23, ∀ t : ℕ,
        (∃ e ∈ edges, color e = t ∧ v ∈ ({e.1, e.2} : Finset (Fin 23))) ↔
          first v ≤ t ∧ t < stop v)

/-- Lin's odd-order equality question at n = 23; Lemma 3.6 gives W*(23) = 39. -/
def wishpool_target_prop : Prop :=
  IsGreatest {span : ℕ | lin23Attainable span} 39
