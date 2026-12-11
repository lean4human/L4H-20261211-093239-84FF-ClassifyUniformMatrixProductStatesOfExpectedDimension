import Mathlib

def wishpool_target_prop : Prop :=
  ∀ D d N : ℕ, 0 < D → 0 < d → 0 < N →
    let Word := Fin N → Fin d
    let Entry := Fin d × Fin D × Fin D
    let traceCoordinates : (Fin d → Matrix (Fin D) (Fin D) ℂ) → Word → ℂ :=
      fun M w => ((List.ofFn fun k => M (w k)).prod).trace
    let cyclicDimension := Module.finrank ℂ
      ((LinearMap.funLeft ℂ ℂ (fun w : Word => w ∘ finRotate N)).fixedSubmodule)
    let expected : ℕ := min ((d - 1) * D ^ 2 + 1) cyclicDimension
    let tracePolynomial : Word → MvPolynomial Entry ℤ :=
      fun w =>
        ((List.ofFn fun k =>
          (Matrix.of (fun a b : Fin D => MvPolynomial.X (w k, a, b)) :
            Matrix (Fin D) (Fin D) (MvPolynomial Entry ℤ))).prod).trace
    let cyclicCount : ℕ := (Finset.sum (Nat.divisors N) fun k =>
      Nat.totient k * d ^ (N / k)) / N
    let minorSize : ℕ := min ((d - 1) * D ^ 2 + 1) cyclicCount
    let bound := minorSize * (N - 1)
    let jacobianEntry : (Entry → Fin (bound + 1)) → Word → Entry → ℤ :=
      fun x w e => MvPolynomial.eval (fun f : Entry => ((x f).val : ℤ))
        (MvPolynomial.pderiv e (tracePolynomial w))
    let squareSum : ℤ :=
      Finset.sum (Finset.univ : Finset (Entry → Fin (bound + 1))) fun x =>
        Finset.sum (Finset.univ : Finset (Fin minorSize → Word)) fun rows =>
          Finset.sum (Finset.univ : Finset (Fin minorSize → Entry)) fun cols =>
            (Matrix.det (Matrix.of fun i j : Fin minorSize =>
              jacobianEntry x (rows i) (cols j))) ^ 2
    (ringKrullDim (MvPolynomial Word ℂ ⧸
      MvPolynomial.vanishingIdeal ℂ (Set.range traceCoordinates)) =
        (expected : WithBot ENat)) ↔ 0 < squareSum
