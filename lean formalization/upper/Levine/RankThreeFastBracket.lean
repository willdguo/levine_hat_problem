import Levine.LowSignedBracketMachine

/-! The contribution of a single edge is one Boolean plane. Adding it to
the running score only requires propagating that carry through the planes.
Repeated blocks of 1,024 signs also admit a single multiplication. -/
namespace Levine.LowSigned.FastSheets
open GraphPlanes
open Sheets (block column)

set_option exponentiation.threshold 32768

private def increment (c : ℕ) : GraphPlanes.Planes → GraphPlanes.Planes
  | [] => [c]
  | a :: t => (a ^^^ c) :: increment (a &&& c) t

private theorem carry (c : ℕ) (t : GraphPlanes.Planes) :
    addWith t.length [] t c = increment c t := by
  induction t generalizing c with
  | nil => rfl
  | cons a t ih =>
    rw [List.length_cons, addWith, increment]
    simp [low, tail, ih]

private theorem zero (t : GraphPlanes.Planes) : plus [] t = trim t := by
  have aux : trim (increment 0 t) = trim t := by
    induction t with
    | nil => rfl
    | cons a t ih => simp [increment, trim, ih]
  simp only [plus, List.length_nil, Nat.zero_max, carry]
  exact aux

private theorem singleton (a : ℕ) (t : GraphPlanes.Planes) :
    plus [a] t = trim (increment a t) := by
  cases t with
  | nil => simp [plus, addWith, low, trim, increment]
  | cons b t =>
    have mx : max [a].length (b::t).length = t.length+1 := by simp
    rw [plus, mx, addWith, increment]
    simp [low, tail, carry, Nat.xor_comm, Nat.and_comm]

private def addOne (c : ℕ) : Planes → Planes
  | [] => if c=0 then [] else [c]
  | a::t => if c=0 then a::t else (a ^^^ c) :: addOne (a &&& c) t

private theorem nonzero (c : ℕ) (t : Planes) (h : c ≠ 0) : addOne c t ≠ [] := by
  cases t <;> simp [addOne,h]

private theorem once (c : ℕ) (t : Planes) : trim (increment c t) = addOne c (trim t) := by
  induction t generalizing c with
  | nil => simp [increment, trim, addOne]
  | cons a t ih =>
    rw [increment, trim, ih, trim]
    by_cases drop : a=0 ∧ trim t=[]
    · simp [drop.1, drop.2, addOne]
    rw [if_neg drop, addOne]
    by_cases h : c=0
    · have stay (x : Planes) : addOne 0 x=x := by cases x <;> simp [addOne]
      simp [h, stay, drop]
    rw [if_neg h, if_neg]
    rintro ⟨top, bot⟩
    have same : a=c := by
      simpa [Nat.xor_assoc] using congrArg (fun z => z ^^^ c) top
    rw [same, Nat.and_self] at bot
    exact nonzero c _ h bot

private theorem twice (t : Planes) : trim (trim t) = trim t := by
  induction t with
  | nil => rfl
  | cons a t ih =>
    rw [trim]
    split
    · rfl
    · rw [trim, ih, if_neg (by assumption)]

private def score (cut : ℕ) :=
  (List.finRange 15).foldr (fun j t =>
    if cut.testBit j.val then addOne (column j) t else t) []

private theorem score_eq (cut : ℕ) : score cut = Sheets.scores cut := by
  have eq (f : Fin 15 → GraphPlanes.Planes) : List.ofFn f = (List.finRange 15).map f := by
    apply List.ext_getElem
    · simp
    intro i h k
    rw [List.getElem_ofFn, List.getElem_map, List.getElem_finRange]
    rfl
  have doneTrim (xs : List Planes) : trim (xs.foldr plus []) = xs.foldr plus [] := by
    cases xs with
    | nil => rfl
    | cons a xs => exact twice _
  rw [score, Sheets.scores, eq]
  generalize List.finRange 15 = js
  induction js with
  | nil => rfl
  | cons j js ih =>
    rw [List.map_cons, List.foldr_cons, List.foldr_cons, ih]
    cases h : cut.testBit j.val <;> simp only [Bool.false_eq_true, if_false, if_true, singleton,
      zero, once, doneTrim]

private theorem repeat_block (n x : ℕ) :
    block (List.ofFn (fun _ : Fin n => x)) = block (List.ofFn (fun _ : Fin n => 1)) * (x%2^1024) := by
  induction n with
  | zero => simp [block]
  | succ n ih =>
    have step (y : ℕ) : block (List.ofFn (fun _ : Fin (n+1) => y)) = 2^1024 * block (List.ofFn (fun _ : Fin n => y)) + y%2^1024 := by
      rw [List.ofFn_succ]
      rfl
    rw [step, step 1, ih, Nat.add_mul, Nat.mul_assoc, show 1 % 2^1024 = 1 by decide +kernel, Nat.one_mul]

private def replicatePlanes (xs : GraphPlanes.Planes) :=
  xs.map (fun x => block (List.ofFn (fun _ : Fin 16 => 1)) * (x % 2^1024))

private theorem repeat_eq (xs : GraphPlanes.Planes) : replicatePlanes xs = Sheets.repeated xs := by
  unfold replicatePlanes Sheets.repeated
  apply List.map_congr_left
  exact fun x _ => (repeat_block 16 x).symm

def check (cut : ℕ) (low high width : GraphPlanes.Planes) : Bool :=
  let result := score cut
  let all := 2^16384-1
  (leMask all (replicatePlanes low) result == all) &&
    (leMask all result (replicatePlanes high) == all) &&
    (leMask (2^1024-1) high (plus low width) == 2^1024-1)

theorem sound {cut : ℕ} {low high width : GraphPlanes.Planes}
    (h : check cut low high width = true) : Sheets.check cut low high width = true := by
  simpa only [check, Sheets.check, score_eq, repeat_eq] using h

structure Bracket where
  cut : ℕ
  low : Planes
  high : Planes
  width : Planes
  checked : check cut low high width = true

def Bracket.original (b : Bracket) : Sheets.Bracket :=
  ⟨b.cut, b.low, b.high, b.width, sound b.checked⟩

end Levine.LowSigned.FastSheets
