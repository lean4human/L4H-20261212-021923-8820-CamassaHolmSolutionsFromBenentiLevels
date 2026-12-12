import Mathlib

def wishpool_target_prop : Prop :=
  let Phase := ℝ × ℝ × ℝ × ℝ
  let dx (v : ℝ × ℝ → ℝ) (y : ℝ × ℝ) : ℝ :=
    deriv (fun x : ℝ => v (y.1, x)) y.2
  let dt (v : ℝ × ℝ → ℝ) (y : ℝ × ℝ) : ℝ :=
    deriv (fun t : ℝ => v (t, y.2)) y.1
  let field (K : Phase → ℝ) (s : Phase) : Phase :=
    let (w, z, p₁, p₂) := s
    (deriv (fun r : ℝ => K (w, z, r, p₂)) p₁,
      deriv (fun r : ℝ => K (w, z, p₁, r)) p₂,
      -(deriv (fun r : ℝ => K (r, z, p₁, p₂)) w),
      -(deriv (fun r : ℝ => K (w, r, p₁, p₂)) z))
  let region (nonreal : Bool) (s : Phase) : Prop :=
    s.2.1 ≠ 0 ∧ (if nonreal then s.1 ^ 2 - 4 * s.2.1 < 0
                 else 0 ≤ s.1 ^ 2 - 4 * s.2.1)
  ∀ c : Polynomial ℝ, c.Monic → c.natDegree = 5 → 0 < c.eval 0 →
    (∃ roots : Fin 5 → ℝ, Function.Injective roots ∧ ∀ i, c.eval (roots i) = 0) →
    let a := c.coeff 4
    let b := c.coeff 3
    let k := c.eval 0
    let h (s : Phase) : ℝ :=
      let (w, z, p₁, p₂) := s
      p₁ * p₂ + w * p₂ ^ 2 / 2 - w ^ 3 + 2 * w * z + a * (w ^ 2 - z)
        - b * w + c.coeff 2 - k / z
    let f (s : Phase) : ℝ :=
      let (w, z, p₁, p₂) := s
      (-(p₁ ^ 2) - 2 * w * p₁ * p₂ + (z - w ^ 2) * p₂ ^ 2) / 2
        - (-(w ^ 2) * z + z ^ 2 + a * w * z - b * z + c.coeff 1 - k * w / z)
    let timeEnergy (s : Phase) : ℝ := -f s - a / 2 * h s
    let hasCriticalPoint (nonreal : Bool) (E J : ℝ) : Prop :=
      ∃ s : Phase, region nonreal s ∧ h s = E ∧ f s = J ∧
        ¬ Function.Surjective (fderiv ℝ (fun r : Phase => (h r, f r)) s)
    let hasRepeatedRoot (nonreal : Bool) (E J : ℝ) : Prop :=
      let P := Polynomial.C E * Polynomial.X ^ 2 - Polynomial.C J * Polynomial.X - c
      if nonreal then
        let Q := P.map (algebraMap ℝ ℂ)
        ∃ r : ℂ, r.im ≠ 0 ∧ Q.eval r = 0 ∧ Q.derivative.eval r = 0
      else
        ∃ r : ℝ, P.eval r = 0 ∧ P.derivative.eval r = 0
    ∀ (D : Set (ℝ × ℝ)), IsOpen D → IsConnected D →
      ∀ (q u : ℝ × ℝ → ℝ), ContDiffOn ℝ ⊤ q D → ContDiffOn ℝ ⊤ u D →
        ∀ (nonreal singular : Bool) (E J : ℝ),
          (∃ orbit : ℝ × ℝ → Phase, ContDiffOn ℝ ⊤ orbit D ∧
            (singular = true ↔ hasCriticalPoint nonreal E J) ∧
            ∀ y ∈ D,
              let s := orbit y
              region nonreal s ∧ h s = E ∧ f s = J ∧
              HasDerivAt (fun x : ℝ => orbit (y.1, x)) (field h s) y.2 ∧
              HasDerivAt (fun t : ℝ => orbit (t, y.2)) (field timeEnergy s) y.1 ∧
              q y = s.1 - a / 2 ∧ u y = -k / s.2.1 ^ 2) ↔
          (∃ sign : ℝ, (sign = 1 ∨ sign = -1) ∧
            (singular = true ↔ hasRepeatedRoot nonreal E J) ∧
            let w : ℝ × ℝ → ℝ := fun y => q y + a / 2
            let z : ℝ × ℝ → ℝ := fun y => sign * Real.sqrt (-k / u y)
            ∀ y ∈ D,
              let s : Phase := (w y, z y, dx z y - w y * dx q y, dx q y)
              u y < 0 ∧ region nonreal s ∧ h s = E ∧ f s = J ∧
              dt u y = 2 * u y * dx q y + q y * dx u y ∧
              u y = dx (dx q) y + 2 * q y ∧
              dt q y + a / 2 * dx q y = dx z y ∧
              dx (dx z) y = (dx q y) ^ 2 / 2 + w y * dx (dx q) y
                - (-3 * (w y) ^ 2 + 2 * z y + 2 * a * w y - b))
