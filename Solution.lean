module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

public section

namespace LeanRedShiftPalomar

noncomputable section

def structureFactor (k0 k1 k2 : ℝ) : ℝ :=
  8 * ((1 - Real.cos k0) + (1 - Real.cos k1) + (1 - Real.cos k2)) +
    8 * ((1 - Real.cos k0 * Real.cos k1) +
      (1 - Real.cos k0 * Real.cos k2) +
      (1 - Real.cos k1 * Real.cos k2))

def chi0 : ℝ := 19

def substrateInertia : ℝ := 1197

def phaseStiffness
    (psiRadius chiRadius k0 k1 k2 : ℝ) : ℝ :=
  (psiRadius ^ 2 * chiRadius ^ 2 / chi0 ^ 2) *
    structureFactor k0 k1 k2

def phaseOmegaSquared
    (psiRadius chiRadius k0 k1 k2 : ℝ) : ℝ :=
  phaseStiffness psiRadius chiRadius k0 k1 k2 *
    (1 / psiRadius ^ 2 + 1 / (substrateInertia * chiRadius ^ 2))

theorem structureFactor_nonnegative (k0 k1 k2 : ℝ) :
    0 ≤ structureFactor k0 k1 k2 := by
  have h0 : 0 ≤ 1 - Real.cos k0 := by
    linarith [Real.cos_le_one k0]
  have h1 : 0 ≤ 1 - Real.cos k1 := by
    linarith [Real.cos_le_one k1]
  have h2 : 0 ≤ 1 - Real.cos k2 := by
    linarith [Real.cos_le_one k2]
  have hp01 : Real.cos k0 * Real.cos k1 ≤ 1 := by
    have ha := Real.abs_cos_le_one k0
    have hb := Real.abs_cos_le_one k1
    have habs : |Real.cos k0 * Real.cos k1| ≤ 1 := by
      rw [abs_mul]
      calc
        |Real.cos k0| * |Real.cos k1| ≤ 1 * |Real.cos k1| :=
          mul_le_mul_of_nonneg_right ha (abs_nonneg _)
        _ ≤ 1 * 1 := mul_le_mul_of_nonneg_left hb (by positivity)
        _ = 1 := by norm_num
    exact le_trans (le_abs_self _) habs
  have hp02 : Real.cos k0 * Real.cos k2 ≤ 1 := by
    have ha := Real.abs_cos_le_one k0
    have hb := Real.abs_cos_le_one k2
    have habs : |Real.cos k0 * Real.cos k2| ≤ 1 := by
      rw [abs_mul]
      calc
        |Real.cos k0| * |Real.cos k2| ≤ 1 * |Real.cos k2| :=
          mul_le_mul_of_nonneg_right ha (abs_nonneg _)
        _ ≤ 1 * 1 := mul_le_mul_of_nonneg_left hb (by positivity)
        _ = 1 := by norm_num
    exact le_trans (le_abs_self _) habs
  have hp12 : Real.cos k1 * Real.cos k2 ≤ 1 := by
    have ha := Real.abs_cos_le_one k1
    have hb := Real.abs_cos_le_one k2
    have habs : |Real.cos k1 * Real.cos k2| ≤ 1 := by
      rw [abs_mul]
      calc
        |Real.cos k1| * |Real.cos k2| ≤ 1 * |Real.cos k2| :=
          mul_le_mul_of_nonneg_right ha (abs_nonneg _)
        _ ≤ 1 * 1 := mul_le_mul_of_nonneg_left hb (by positivity)
        _ = 1 := by norm_num
    exact le_trans (le_abs_self _) habs
  unfold structureFactor
  positivity

theorem phaseOmegaSquared_positive
    (psiRadius chiRadius k0 k1 k2 : ℝ)
    (hpsi : psiRadius ≠ 0)
    (hchi : chiRadius ≠ 0)
    (hmode : 0 < structureFactor k0 k1 k2) :
    0 < phaseOmegaSquared psiRadius chiRadius k0 k1 k2 := by
  unfold phaseOmegaSquared phaseStiffness chi0 substrateInertia
  have hpsi2 : 0 < psiRadius ^ 2 := sq_pos_of_ne_zero hpsi
  have hchi2 : 0 < chiRadius ^ 2 := sq_pos_of_ne_zero hchi
  positivity

end
end LeanRedShiftPalomar
