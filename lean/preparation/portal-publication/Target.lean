import Mathlib.Data.List.Sublists

def wishpool_target_prop : Prop :=
  let rec ordered (compare : Nat → Nat → Bool) (current : Nat) (tail : List Nat) : Bool :=
    match tail with
    | [] => true
    | following :: rest => compare current following && ordered compare following rest
  let rec push (x : Nat) (stack : List Nat) : List Nat × List Nat :=
    match stack with
    | [] => ([], [x])
    | top :: rest =>
      if ordered (fun a b => decide (a < b)) x stack ||
         ordered (fun a b => decide (b < a)) x stack then
        ([], x :: stack)
      else
        let (popped, nextStack) := push x rest
        (top :: popped, nextStack)
  let t : List Nat → List Nat := fun input =>
    let result := input.foldl (fun (state : List Nat × List Nat) x =>
      let (popped, nextStack) := push x state.2
      (state.1 ++ popped, nextStack)) ([], [])
    result.1 ++ result.2
  ∀ n : Nat, 3 ≤ n → n % 2 = 1 →
    let identity := (List.range n).map Nat.succ
    let bound := 2 * n - 3
    let firstHit := fun (pi : List Nat) (j : Nat) =>
      (t^[j]) pi = identity ∧ ∀ i : Nat, i < j → (t^[i]) pi ≠ identity
    (∀ pi : List Nat, pi.Perm identity →
      ∃ j : Nat, j ≤ bound ∧ firstHit pi j) ∧
    (∃ pi : List Nat, pi.Perm identity ∧ firstHit pi bound)
