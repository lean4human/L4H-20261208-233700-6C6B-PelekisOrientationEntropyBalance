import Mathlib.Analysis.SpecialFunctions.Log.Base

open scoped BigOperators

/-- The number of vertices with positive in-degree in an orientation. -/
def PelekisOrientationBalance.X {n m : ℕ} (_E : Fin m → Finset (Fin n))
    (o : Fin m → Fin n) : ℕ :=
  (Finset.univ.image o).card

/-- Shannon entropy in bits for independent uniform orientations of r-uniform edges. -/
noncomputable def PelekisOrientationBalance.entropyX {n m : ℕ} (r : ℕ)
    (E : Fin m → Finset (Fin n)) : ℝ :=
  ∑ k ∈ Finset.range (n + 1),
    let p := (((Finset.univ.filter (fun o => ∀ i, o i ∈ E i)).filter
      (fun o => PelekisOrientationBalance.X E o = k)).card : ℝ) / (r : ℝ) ^ m;
    -p * Real.logb 2 p

/-- Degree counts edge indices, retaining multiplicities. -/
def PelekisOrientationBalance.deg {n m : ℕ} (E : Fin m → Finset (Fin n))
    (v : Fin n) : ℕ :=
  (Finset.univ.filter (fun i => v ∈ E i)).card

/-- Pelekis, Conjecture 1.3. -/
def wishpool_target_prop : Prop :=
  ∀ n m r : ℕ, n ≤ m → r < n → 2 ≤ r →
    ∀ E : Fin m → Finset (Fin n), (∀ i, (E i).card = r) →
      (∀ F : Fin m → Finset (Fin n), (∀ i, (F i).card = r) →
        PelekisOrientationBalance.entropyX r F ≤ PelekisOrientationBalance.entropyX r E) →
      ∀ v₁ v₂ : Fin n,
        |(PelekisOrientationBalance.deg E v₁ : ℤ) - PelekisOrientationBalance.deg E v₂| ≤ 1
