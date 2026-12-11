import Mathlib

def wishpool_target_prop : Prop :=
  let moves (rows : List Nat) : List (List Nat) :=
    let rowMoves := (List.range rows.length).map fun rowIndex =>
      rows.take rowIndex ++ rows.drop (rowIndex + 1)
    let columnMoves := (List.range (rows.headD 0)).map fun columnIndex =>
      (rows.map fun row => if columnIndex < row then row - 1 else row).filter
        (fun row => decide (0 < row))
    rowMoves ++ columnMoves
  let mex (values : List Nat) : Nat :=
    (List.range (values.length + 1)).foldr
      (fun candidate least => if values.contains candidate then least else candidate)
      (values.length + 1)
  -- Each legal move removes at least one cell, so the cell count supplies enough fuel.
  let conway : Nat → List Nat → Nat × Nat :=
    Nat.rec (motive := fun _ => List Nat → Nat × Nat)
      (fun _ => (0, 1))
      (fun _ previous rows =>
        if rows.isEmpty then (0, 1)
        else
          let options := (moves rows).map previous
          (mex (options.map Prod.fst), mex (options.map Prod.snd)))
  ∀ rows : List Nat,
    rows.Pairwise (fun a b => b ≤ a) →
    (∀ n ∈ rows, 0 < n) →
    (conway rows.sum rows = (0, 1) ↔
      ∃ r c : Nat,
        0 < r ∧ 0 < c ∧ r % 2 = 0 ∧ c % 2 = 0 ∧
          rows = c :: List.replicate (r - 1) 1)
