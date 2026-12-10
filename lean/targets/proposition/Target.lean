import Mathlib

/-- The indexed bits of OEIS A014578. -/
def HannaA174470.b (n : ℕ) : ℤ :=
  if n = 0 then 0 else if padicValNat 3 n % 2 = 0 then 1 else 0

/-- The integer weights in the exponent for OEIS A174470. -/
def HannaA174470.c (n : ℕ) : ℤ :=
  HannaA174470.b n * (3 : ℤ) ^ n

/-- A rational series given by the specified formal exponential. -/
noncomputable def HannaA174470.IsSourceSeries (A : PowerSeries ℚ) : Prop :=
  A = PowerSeries.subst
    (PowerSeries.mk fun n => (HannaA174470.c n : ℚ) / n)
    (PowerSeries.exp ℚ)

/-- The series exists and its coefficients are integers at every degree. -/
def wishpool_target_prop : Prop :=
  (∃ A : PowerSeries ℚ, HannaA174470.IsSourceSeries A) ∧
    ∀ A : PowerSeries ℚ, HannaA174470.IsSourceSeries A →
      ∀ N : ℕ, ∃ z : ℤ, PowerSeries.coeff N A = (z : ℚ)
