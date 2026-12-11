import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 2 ≤ n →
    let Label := Fin n × Fin n
    let LocalOperator := Matrix (Fin n) (Fin n) ℂ
    ∀ (state : Label → Label → ℂ),
      (∀ label coord : Label,
        (if label.1 = label.2 then coord.1 = coord.2
         else coord = label ∨ coord = (label.2, label.1)) ∨ state label coord = 0) →
      (∀ label other : Label,
        Finset.univ.sum (fun coord : Label => star (state label coord) * state other coord) =
          (if label = other then 1 else 0)) →
      -- Common depth and width encode finite Kraus trees by padding.
      let scores : Set ℝ := {score | ∃ (depth width : ℕ), 0 < width ∧
        ∃ (isAlice : (round : Fin depth) → (Fin round.val → Fin width) → Bool)
          (kraus : (round : Fin depth) → (Fin round.val → Fin width) →
            Fin width → LocalOperator)
          (guess : (Fin depth → Fin width) → Label),
          (∀ (round : Fin depth) (history : Fin round.val → Fin width),
            Finset.univ.sum (fun outcome : Fin width =>
              (kraus round history outcome).conjTranspose * kraus round history outcome) = 1) ∧
          score =
            let productFor (party : Bool) (branch : Fin depth → Fin width) : LocalOperator :=
              -- Matrices act on column vectors with the latest factor on the left.
              ((List.ofFn (fun round : Fin depth =>
                let history (earlier : Fin round.val) : Fin width :=
                  branch ⟨earlier.val, Nat.lt_trans earlier.isLt round.isLt⟩
                if isAlice round history = party then kraus round history (branch round)
                else (1 : LocalOperator))).reverse).prod
            (1 / (n : ℝ)^2) *
              Finset.univ.sum (fun branch : Fin depth → Fin width =>
                let left := productFor true branch
                let right := productFor false branch
                let label := guess branch
                Finset.univ.sum (fun output : Label =>
                  Complex.normSq (Finset.univ.sum (fun input : Label =>
                    left output.1 input.1 * right output.2 input.2 * state label input))))}
      (1 / 2 : ℝ) ≤ sSup scores
