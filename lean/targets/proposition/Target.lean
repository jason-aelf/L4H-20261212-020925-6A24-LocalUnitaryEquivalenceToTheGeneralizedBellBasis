import Mathlib

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d →
    let bell : (Fin d × Fin d) → Fin d → Fin d → ℂ :=
      fun k a b =>
        if b.val = (a.val + k.1.val) % d then
          (Complex.ofReal (Real.sqrt (d : ℝ)))⁻¹ *
            Complex.exp
              (Complex.I * (2 * Complex.ofReal Real.pi / (d : ℂ)) *
                (a.val : ℂ) * (k.2.val : ℂ))
        else 0
    let isUnitary : Matrix (Fin d) (Fin d) ℂ → Prop :=
      fun U => Matrix.conjTranspose U * U = 1
    ∀ basis : (Fin d × Fin d) → Fin d → Fin d → ℂ,
      (∀ i j, Finset.univ.sum (fun a =>
        Finset.univ.sum (fun b => star (basis i a b) * basis j a b)) =
        (if i = j then 1 else 0)) →
      (∀ i a otherRow, Finset.univ.sum (fun b => basis i a b * star (basis i otherRow b)) =
        (if a = otherRow then (d : ℂ)⁻¹ else 0)) →
      ∃ (U V : Matrix (Fin d) (Fin d) ℂ)
        (relabel : Equiv.Perm (Fin d × Fin d)) (phase : (Fin d × Fin d) → ℂ),
        isUnitary U ∧ isUnitary V ∧
          (∀ i, Complex.normSq (phase i) = 1) ∧
          ∀ i a b, Finset.univ.sum (fun x =>
            Finset.univ.sum (fun y => U a x * V b y * basis i x y)) =
            phase i * bell (relabel i) a b
