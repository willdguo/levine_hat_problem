import Std
import Lean.Elab.Tactic.Omega

/-! First finite lemmas for the Levine hat game. These do not establish
    the upper bound or identify finite and measurable strategy values. -/

namespace Levine.CyclicLower

def hat (word i : Nat) : Int := if word.testBit i then 1 else -1

def mixed (word : Nat) : Bool := word != 0 && word != 7

def clockwise (word : Nat) : Nat :=
  if word.testBit 0 && !word.testBit 1 then 0
  else if word.testBit 1 && !word.testBit 2 then 1 else 2

def counterclockwise (word : Nat) : Nat :=
  if word.testBit 0 && !word.testBit 2 then 0
  else if word.testBit 1 && !word.testBit 0 then 1 else 2

def bothMixedTerm (x y : Nat) : Int :=
  if mixed x && mixed y
  then hat x (counterclockwise y) * hat y (clockwise x)
  else 0

/-- The signed mixed/mixed contribution from the first pair of triples is 24/64. -/
theorem bothMixedNumerator :
    ((List.range 8).flatMap fun x =>
      (List.range 8).map fun y => bothMixedTerm x y).sum = 24 := by
  decide

/-- Exactly four of the sixty-four pairs are monochromatic on both sides. -/
theorem bothMonochromeCount :
    ((List.range 8).flatMap fun x =>
      (List.range 8).filter fun y => !mixed x && !mixed y).length = 4 := by
  decide

/-- Algebraic recurrence for the proposed truncated strategy, scaled by 16^m.
    Its identification with the strategy payoff is a separate lemma. -/
def cyclicNumerator : Nat → Int
  | 0 => 0
  | m + 1 => 6 * (16 : Int)^m + cyclicNumerator m

theorem cyclicNumerator_closed (m : Nat) :
    5 * cyclicNumerator m = 2 * ((16 : Int)^m - 1) := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [cyclicNumerator, Int.pow_succ, Int.mul_comm ((16 : Int)^m) 16]
    omega

/-- Arithmetic of the final contraction for a common denominator.
    The family and supremum arguments that supply these hypotheses are separate. -/
theorem correlationOfContraction (u d : Int)
    (lower : 2 * d ≤ 5 * u) (upper : 20 * u ≤ 6 * d + 5 * u) :
    5 * u = 2 * d := by
  omega

end Levine.CyclicLower

namespace Levine.CyclicLower

/-- A finite stack consists of full three-bit words and a fresh fallback bit. -/
def Stack : Nat → Type
  | 0 => Bool
  | m + 1 => Fin 8 × Stack m

/-- A choice is either one of the first three coordinates or a choice in the tail. -/
def Choice : Nat → Type
  | 0 => Unit
  | m + 1 => Fin 3 ⊕ Choice m

private theorem clockwise_lt (w : Nat) : clockwise w < 3 := by
  unfold clockwise
  split
  · decide
  · split <;> decide

private theorem counterclockwise_lt (w : Nat) : counterclockwise w < 3 := by
  unfold counterclockwise
  split
  · decide
  · split <;> decide

/-- The player sees the other stack; choose the indicated cyclic transition in
    the first mixed word, or continue to the tail. -/
def select (reverse : Bool) : (m : Nat) → Stack m → Choice m
  | 0, _ => ()
  | m + 1, (w, tail) =>
    if mixed w.val then
      .inl ⟨if reverse then counterclockwise w.val else clockwise w.val, by
        cases reverse
        · exact clockwise_lt w.val
        · exact counterclockwise_lt w.val⟩
    else .inr (select reverse m tail)

def readHat : (m : Nat) → Stack m → Choice m → Int
  | 0, bit, _ => if (show Bool from bit) then 1 else -1
  | _ + 1, (w, _), .inl i => hat w.val i.val
  | m + 1, (_, tail), .inr i => readHat m tail i

def signedPayoff (m : Nat) (x y : Stack m) : Int :=
  readHat m x (select true m y) * readHat m y (select false m x)

/-- The complete first-block payoff for fixed signs selected in the two tails. -/
def blockPayoff (p q : Int) (x y : Nat) : Int :=
  (if mixed y then hat x (counterclockwise y) else p) *
  (if mixed x then hat y (clockwise x) else q)

def blockSum (p q : Int) : Int :=
  ((List.range 8).flatMap fun x =>
    (List.range 8).map fun y => blockPayoff p q x y).sum

/-- Includes the cancellation of both cases with exactly one monochrome word. -/
theorem blockSum_eq (p q : Int) (hp : p = -1 ∨ p = 1) (hq : q = -1 ∨ q = 1) :
    blockSum p q = 24 + 4 * p * q := by
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> decide

/-- The census uses the same payoff as the actual strategy on a pair of stacks. -/
theorem signedPayoff_succ (m : Nat) (x y : Fin 8) (xs ys : Stack m) :
    signedPayoff (m + 1) (x, xs) (y, ys) =
      blockPayoff (readHat m xs (select true m ys))
        (readHat m ys (select false m xs)) x.val y.val := by
  unfold signedPayoff blockPayoff
  by_cases hx : mixed x.val = true <;> by_cases hy : mixed y.val = true <;>
    simp [select, readHat, hx, hy]

end Levine.CyclicLower
namespace Levine.CyclicLower

private def headPairs : List (Fin 8 × Fin 8) :=
  (List.finRange 8).flatMap fun x => (List.finRange 8).map fun y => (x, y)

/-- Enumeration of the two stacks, ordered by the pair of tails first. -/
def stackPairs : (m : Nat) → List (Stack m × Stack m)
  | 0 => [(false, false), (false, true), (true, false), (true, true)]
  | m + 1 => (stackPairs m).flatMap fun (xs, ys) =>
      headPairs.map fun (x, y) => ((x, xs), (y, ys))

private theorem headPairs_length : headPairs.length = 64 := by decide

private theorem sum_append_int (xs ys : List Int) :
    (xs ++ ys).sum = xs.sum + ys.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.add_assoc]

private theorem sum_flatMap_int {α β : Type} (xs : List α) (f : α → List β)
    (g : β → Int) :
    ((xs.flatMap f).map g).sum = (xs.map fun x => ((f x).map g).sum).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [List.flatMap_cons, List.map_append, sum_append_int, ih]

private theorem length_flatMap_const {α β : Type} (xs : List α) (f : α → List β)
    (c : Nat) (h : ∀ x, (f x).length = c) :
    (xs.flatMap f).length = c * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [List.flatMap_cons, h, ih, Nat.mul_succ, Nat.add_comm]

private theorem affine_sum {α : Type} (xs : List α) (f : α → Int) (a b : Int) :
    (xs.map fun x => a + b * f x).sum =
      a * (xs.length : Int) + b * (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Int.natCast_succ,
      Int.mul_add, Int.mul_one, ih]
    omega

theorem stackPairs_length (m : Nat) : (stackPairs m).length = 4 * 64 ^ m := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [stackPairs, length_flatMap_const _ _ 64 (fun x => by
      rcases x with ⟨xs, ys⟩
      simp [headPairs_length]), ih, Nat.pow_succ]
    ac_rfl

private theorem readHat_isSign (m : Nat) (x : Stack m) (c : Choice m) :
    readHat m x c = -1 ∨ readHat m x c = 1 := by
  induction m with
  | zero =>
    change (if (show Bool from x) then (1 : Int) else -1) = -1 ∨
      (if (show Bool from x) then (1 : Int) else -1) = 1
    split <;> decide
  | succ m ih =>
    change Fin 8 × Stack m at x
    change Fin 3 ⊕ Choice m at c
    rcases x with ⟨w, xs⟩
    cases c with
    | inl i => simp only [readHat, hat]; split <;> decide
    | inr i => exact ih xs i

private theorem headPairs_sum (p q : Int) (hp : p = -1 ∨ p = 1)
    (hq : q = -1 ∨ q = 1) :
    (headPairs.map fun xy => blockPayoff p q xy.1.val xy.2.val).sum = 24 + 4 * p * q := by
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> decide

def rawPayoff (m : Nat) : Int :=
  ((stackPairs m).map fun xy => signedPayoff m xy.1 xy.2).sum

theorem rawPayoff_zero : rawPayoff 0 = 0 := by decide

/-- Unnormalized correlation of the actual finite strategy satisfies the block recurrence. -/
theorem rawPayoff_succ (m : Nat) :
    rawPayoff (m + 1) = 24 * ((stackPairs m).length : Int) + 4 * rawPayoff m := by
  unfold rawPayoff
  rw [stackPairs, sum_flatMap_int]
  rw [← affine_sum (stackPairs m) (fun xy => signedPayoff m xy.1 xy.2) 24 4]
  congr 1
  apply List.map_congr_left
  intro xy _
  rcases xy with ⟨xs, ys⟩
  simp only [List.map_map, Function.comp_def, signedPayoff_succ]
  rw [headPairs_sum _ _ (readHat_isSign _ _ _) (readHat_isSign _ _ _)]
  simp only [signedPayoff, Int.mul_assoc]

end Levine.CyclicLower


namespace Levine.CyclicLower

private theorem headPairs_nodup : headPairs.Nodup := by decide

private theorem mem_headPairs (xy : Fin 8 × Fin 8) : xy ∈ headPairs := by
  have h : (List.finRange 8).length = 8 := by decide
  have mem (i : Fin 8) : i ∈ List.finRange 8 := by
    have hi : i.val < (List.finRange 8).length := by rw [h]; exact i.isLt
    simpa using List.getElem_mem (l := List.finRange 8) hi
  exact List.mem_flatMap.mpr ⟨xy.1, mem xy.1, List.mem_map.mpr ⟨xy.2, mem xy.2, rfl⟩⟩

theorem stackPairs_nodup (m : Nat) : (stackPairs m).Nodup := by
  induction m with
  | zero => simp [stackPairs, Stack, List.Nodup]
  | succ m ih =>
    rw [stackPairs, List.Nodup, List.pairwise_flatMap]
    constructor
    · intro tails _
      apply List.Pairwise.map _ _ headPairs_nodup
      intro a b h hab
      apply h
      exact congrArg (fun x : Stack (m+1) × Stack (m+1) =>
        ((show Fin 8 × Stack m from x.1).1, (show Fin 8 × Stack m from x.2).1)) hab
    · apply ih.imp
      intro a b h x hx y hy hxy
      rcases List.mem_map.mp hx with ⟨_, _, rfl⟩
      rcases List.mem_map.mp hy with ⟨_, _, rfl⟩
      apply h
      exact congrArg (fun p : Stack (m+1) × Stack (m+1) =>
        ((show Fin 8 × Stack m from p.1).2, (show Fin 8 × Stack m from p.2).2)) hxy

theorem mem_stackPairs (m : Nat) (x y : Stack m) : (x,y) ∈ stackPairs m := by
  induction m with
  | zero =>
    change Bool at x y
    cases x <;> cases y <;> simp [stackPairs, Stack]
  | succ m ih =>
    change Fin 8 × Stack m at x y
    rcases x with ⟨x, xs⟩
    rcases y with ⟨y, ys⟩
    exact List.mem_flatMap.mpr
      ⟨(xs, ys), ih xs ys, List.mem_map.mpr ⟨(x,y), mem_headPairs (x,y), rfl⟩⟩

end Levine.CyclicLower

namespace Levine.CyclicLower

private def tailA (m : Nat) (x y : Stack m) : Int := readHat m x (select true m y)
private def tailB (m : Nat) (x y : Stack m) : Int := readHat m y (select false m x)

private theorem tailA_succ (m : Nat) (x y : Fin 8) (xs ys : Stack m) :
    tailA (m + 1) (x, xs) (y, ys) =
      if mixed y.val then hat x.val (counterclockwise y.val) else tailA m xs ys := by
  unfold tailA
  split <;> simp_all [readHat, select]

private theorem tailB_succ (m : Nat) (x y : Fin 8) (xs ys : Stack m) :
    tailB (m + 1) (x, xs) (y, ys) =
      if mixed x.val then hat y.val (clockwise x.val) else tailB m xs ys := by
  unfold tailB
  split <;> simp_all [readHat, select]

private theorem headPairs_sumA (p : Int) (hp : p = -1 ∨ p = 1) :
    (headPairs.map fun xy =>
      if mixed xy.2.val then hat xy.1.val (counterclockwise xy.2.val) else p).sum = 16 * p := by
  rcases hp with rfl | rfl <;> decide

private theorem headPairs_sumB (q : Int) (hq : q = -1 ∨ q = 1) :
    (headPairs.map fun xy =>
      if mixed xy.1.val then hat xy.2.val (clockwise xy.1.val) else q).sum = 16 * q := by
  rcases hq with rfl | rfl <;> decide

private theorem sumA_zero (m : Nat) :
    ((stackPairs m).map fun xy => tailA m xy.1 xy.2).sum = 0 := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [stackPairs, sum_flatMap_int]
    have h :
        ((stackPairs m).map fun xy =>
          (headPairs.map fun h => tailA (m+1) (h.1, xy.1) (h.2, xy.2)).sum) =
        ((stackPairs m).map fun xy => 0 + 16 * tailA m xy.1 xy.2) := by
      apply List.map_congr_left
      intro xy _
      simp only [tailA_succ, Int.zero_add]
      exact headPairs_sumA _ (readHat_isSign _ _ _)
    simp only [List.map_map, Function.comp_def]
    rw [h, affine_sum, ih]
    simp

private theorem sumB_zero (m : Nat) :
    ((stackPairs m).map fun xy => tailB m xy.1 xy.2).sum = 0 := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [stackPairs, sum_flatMap_int]
    have h :
        ((stackPairs m).map fun xy =>
          (headPairs.map fun h => tailB (m+1) (h.1, xy.1) (h.2, xy.2)).sum) =
        ((stackPairs m).map fun xy => 0 + 16 * tailB m xy.1 xy.2) := by
      apply List.map_congr_left
      intro xy _
      simp only [tailB_succ, Int.zero_add]
      exact headPairs_sumB _ (readHat_isSign _ _ _)
    simp only [List.map_map, Function.comp_def]
    rw [h, affine_sum, ih]
    simp

def winBit (m : Nat) (x y : Stack m) : Int :=
  if tailA m x y = 1 ∧ tailB m x y = 1 then 1 else 0

/-- Number of pairs of equally likely finite stacks on which both players win. -/
def winCount (m : Nat) : Int :=
  ((stackPairs m).map fun xy => winBit m xy.1 xy.2).sum

private theorem win_arith (a b : Int) (ha : a = -1 ∨ a = 1)
    (hb : b = -1 ∨ b = 1) :
    4 * (if a = 1 ∧ b = 1 then 1 else 0 : Int) = 1 + a + b + a * b := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> decide

private theorem wins_sum_aux (m : Nat) (ps : List (Stack m × Stack m)) :
    4 * (ps.map fun xy => winBit m xy.1 xy.2).sum =
      (ps.length : Int) + (ps.map fun xy => tailA m xy.1 xy.2).sum
        + (ps.map fun xy => tailB m xy.1 xy.2).sum
        + (ps.map fun xy => signedPayoff m xy.1 xy.2).sum := by
  induction ps with
  | nil => simp
  | cons xy ps ih =>
    have h := win_arith (tailA m xy.1 xy.2) (tailB m xy.1 xy.2)
      (readHat_isSign _ _ _) (readHat_isSign _ _ _)
    change 4 * winBit m xy.1 xy.2 =
      1 + tailA m xy.1 xy.2 + tailB m xy.1 xy.2 + signedPayoff m xy.1 xy.2 at h
    simp only [List.map_cons, List.sum_cons, List.length_cons, Int.natCast_succ, Int.mul_add]
    omega

theorem winCount_eq (m : Nat) :
    4 * winCount m = ((stackPairs m).length : Int) + rawPayoff m := by
  simpa only [winCount, rawPayoff, sumA_zero, sumB_zero, Int.add_zero] using
    wins_sum_aux m (stackPairs m)

end Levine.CyclicLower

namespace Levine.CyclicLower

theorem rawPayoff_closed (m : Nat) :
    5 * rawPayoff m = 8 * ((64 : Int)^m - (4 : Int)^m) := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [rawPayoff_succ, stackPairs_length, Int.natCast_mul, Int.natCast_pow]
    change 5 * (24 * (4 * (64 : Int)^m) + 4 * rawPayoff m) = _
    rw [Int.pow_succ, Int.pow_succ]
    omega

/-- Exact finite winning probability, expressed by cross-multiplying its count:
    winCount / (4 * 64^m) = 7/20 - 1/(10 * 16^m). -/
theorem winCount_closed (m : Nat) :
    5 * winCount m = 7 * (64 : Int)^m - 2 * (4 : Int)^m := by
  have h := winCount_eq m
  rw [stackPairs_length, Int.natCast_mul, Int.natCast_pow] at h
  change 4 * winCount m = 4 * (64 : Int)^m + rawPayoff m at h
  have h' := rawPayoff_closed m
  omega

end Levine.CyclicLower
