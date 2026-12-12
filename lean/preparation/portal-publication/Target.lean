import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (d N : ℕ), 0 < d →
    let State := Matrix (Fin d) (Fin d) ℂ
    let Vector := Fin d → ℂ
    let inner := fun (x y : Vector) =>
      Finset.univ.sum (fun i : Fin d => star (x i) * y i)
    let expectation := fun (A : State) (x : Vector) =>
      Complex.re (inner x (fun i =>
        Finset.univ.sum (fun j : Fin d => A i j * x j)))
    let density := fun (A : State) =>
      Matrix.IsHermitian A ∧ Matrix.trace A = 1 ∧ ∀ x : Vector, 0 ≤ expectation A x
    ∀ (H : Fin N → State), (∀ n, Matrix.IsHermitian (H n)) →
      let pairCost := fun (x y : Vector) =>
        (1 / 2 : ℝ) * Finset.univ.sum (fun n : Fin N =>
          expectation (H n * H n) x + expectation (H n * H n) y -
            2 * expectation (H n) x * expectation (H n) y)
      let separableSquared := fun (A B : State) =>
        sInf { c : ℝ |
          ∃ (K : ℕ) (p : Fin K → ℝ) (ψ φ : Fin K → Vector),
            (∀ k, 0 ≤ p k) ∧
            Finset.univ.sum p = 1 ∧
            (∀ k, inner (ψ k) (ψ k) = 1) ∧
            (∀ k, inner (φ k) (φ k) = 1) ∧
            (∀ i j : Fin d, A i j = Finset.univ.sum (fun k : Fin K =>
              Complex.ofReal (p k) * ψ k i * star (ψ k j))) ∧
            (∀ i j : Fin d, B i j = Finset.univ.sum (fun k : Fin K =>
              Complex.ofReal (p k) * φ k i * star (φ k j))) ∧
            c = Finset.univ.sum (fun k : Fin K => p k * pairCost (ψ k) (φ k)) }
      let modifiedSeparable := fun (A B : State) =>
        Real.sqrt (separableSquared A B -
          (separableSquared A A + separableSquared B B) / 2)
      ∀ (ρ ω τ : State), density ρ → density ω → density τ →
        modifiedSeparable ρ τ ≤ modifiedSeparable ρ ω + modifiedSeparable ω τ
