import Mathlib

open scoped BigOperators

abbrev MatharA379464Target.Step := {s : ℤ // s ∈ ({1, 0, -3} : Finset ℤ)}

/-- From (0,0) to (n,0), with every prefix on or above y = -2. -/
def MatharA379464Target.IsPath {n : ℕ} (w : Fin n → MatharA379464Target.Step) : Prop :=
  (∑ i : Fin n, (w i).val) = 0 ∧
    ∀ r : ℕ, r ≤ n →
      (-2 : ℤ) ≤ ∑ i : Fin n, if i.val < r then (w i).val else 0

/-- OEIS A379464, offset 0. -/
noncomputable def MatharA379464Target.a (n : ℕ) : ℤ := by
  classical
  exact (Fintype.card {w : Fin n → MatharA379464Target.Step // MatharA379464Target.IsPath w} : ℤ)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 7 ≤ n →
    3 * ((n : ℤ) + 4) * (3 * (n : ℤ) + 4) * (3 * (n : ℤ) + 8) * MatharA379464Target.a n +
    3 * (-63 * (n : ℤ)^3 - 297 * (n : ℤ)^2 - 349 * (n : ℤ) - 60) * MatharA379464Target.a (n - 1) +
    3 * (189 * (n : ℤ)^3 + 270 * (n : ℤ)^2 - 229 * (n : ℤ) - 140) * MatharA379464Target.a (n - 2) +
    15 * (-63 * (n : ℤ)^3 + 117 * (n : ℤ)^2 + 44 * (n : ℤ) - 64) * MatharA379464Target.a (n - 3) +
    (689 * (n : ℤ)^3 - 5372 * (n : ℤ)^2 + 6946 * (n : ℤ) - 1288) * MatharA379464Target.a (n - 4) +
    ((n : ℤ) - 4) * (201 * (n : ℤ)^2 + 2767 * (n : ℤ) - 3011) * MatharA379464Target.a (n - 5) -
    ((n : ℤ) - 5) * (579 * (n : ℤ) + 257) * ((n : ℤ) - 4) * MatharA379464Target.a (n - 6) +
    229 * ((n : ℤ) - 5) * ((n : ℤ) - 6) * ((n : ℤ) - 4) * MatharA379464Target.a (n - 7) = 0
