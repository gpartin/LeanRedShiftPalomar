module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

public section

/-!
# C19 structure factor and coupled phase gap

This is the independent statement surface for a bounded result extracted from
`LeanRedShiftDerivation`. It defines the weighted C19 Fourier structure factor
and the declared coupled-phase frequency. The claims are only that the
structure factor is nonnegative and that the propagating squared frequency is
positive under explicit nonzero-radius and positive-mode hypotheses.

No claim is made here about source formation, nonlinear stability, particle or
photon identity, gravity, absolute scale calibration, or observational fit.
-/

namespace LeanRedShiftPalomar

noncomputable section

/-- Fourier structure factor of the weighted C19 cubic neighborhood. -/
def structureFactor (k0 k1 k2 : ℝ) : ℝ :=
  8 * ((1 - Real.cos k0) + (1 - Real.cos k1) + (1 - Real.cos k2)) +
    8 * ((1 - Real.cos k0 * Real.cos k1) +
      (1 - Real.cos k0 * Real.cos k2) +
      (1 - Real.cos k1 * Real.cos k2))

/-- C19 neighborhood scale used by the extracted branch. -/
def chi0 : ℝ := 19

/-- Substrate inertia `B = chi0 / kappa = 19 / (1/63)`. -/
def substrateInertia : ℝ := 1197

/-- Spatial phase stiffness of the declared coupled branch. -/
def phaseStiffness
    (psiRadius chiRadius k0 k1 k2 : ℝ) : ℝ :=
  (psiRadius ^ 2 * chiRadius ^ 2 / chi0 ^ 2) *
    structureFactor k0 k1 k2

/-- Nonzero squared phase frequency of the declared coupled branch. -/
def phaseOmegaSquared
    (psiRadius chiRadius k0 k1 k2 : ℝ) : ℝ :=
  phaseStiffness psiRadius chiRadius k0 k1 k2 *
    (1 / psiRadius ^ 2 + 1 / (substrateInertia * chiRadius ^ 2))

/-- The explicit weighted C19 structure factor is nonnegative. -/
theorem structureFactor_nonnegative (k0 k1 k2 : ℝ) :
    0 ≤ structureFactor k0 k1 k2 := by
  sorry

/-- A nonzero-radius, positive-structure-factor mode has positive squared frequency. -/
theorem phaseOmegaSquared_positive
    (psiRadius chiRadius k0 k1 k2 : ℝ)
    (hpsi : psiRadius ≠ 0)
    (hchi : chiRadius ≠ 0)
    (hmode : 0 < structureFactor k0 k1 k2) :
    0 < phaseOmegaSquared psiRadius chiRadius k0 k1 k2 := by
  sorry

end
end LeanRedShiftPalomar
