import Levine.PhysicalCutMaskBatch

/-! A cut satisfies a list of independent equations exactly when it
satisfies each one. The packed incidence column therefore factors into
one short sum for each basis normal. This evaluates a whole family of
masks without constructing its dense incidence matrix. -/
namespace Levine.PhysicalCutMasks
open SevenProduct
open GraphicMinor.Codes (Code)

private theorem packed_append (a b : List ℤ) :
    Packed.packed (a++b)=Packed.packed a+(Packed.wordBase:ℤ)^a.length*Packed.packed b := by
  induction a with
  | nil => simp [Packed.packed]
  | cons z zs ih => simp only [List.cons_append,Packed.packed,List.length_cons,ih,pow_succ];ring

private theorem packed_scale (a : ℤ) (l : List ℤ) :
    Packed.packed (l.map (a * ·))=a*Packed.packed l := by
  induction l with
  | nil => simp [Packed.packed]
  | cons z zs ih => simp only [List.map_cons,Packed.packed,ih];ring

private theorem switch_and (a b x : ℕ) : switch (a &&& b) x = switch a x * switch b x := by
  simp only [switch,Nat.testBit_and]
  cases a.testBit x <;> cases b.testBit x <;> decide

private def indicatorColumn (l : List ℕ) (x : ℕ) := Packed.packed (l.map (fun m => switch m x))

private theorem select_column (m : ℕ) (l : List ℕ) (x : ℕ) :
    indicatorColumn (l.map (m &&& ·)) x=switch m x * indicatorColumn l x := by
  let g (a : ℕ) := switch a x
  have h := packed_scale (switch m x) (l.map g)
  simpa only [indicatorColumn,List.map_map,Function.comp_def,g,switch_and] using h

/-- Geometric sum over the allowed values of one tail. -/
def factor {r : ℕ} (normal : Normal → Code r → ℕ) (s : Normal) (x : ℕ) (base : ℤ) : List (Code r) → ℤ
  | [] => 0
  | u::us => switch (normal s u) x + base*factor normal s x base us

private theorem blocks {r : ℕ} (normal : Normal → Code r → ℕ) (s : Normal) (l : List ℕ)
    (x : ℕ) (us : List (Code r)) :
    indicatorColumn (us.flatMap fun u => l.map (normal s u &&& ·)) x =
      indicatorColumn l x * factor normal s x (Packed.wordBase^l.length) us := by
  induction us with
  | nil => simp [indicatorColumn,Packed.packed,factor]
  | cons u us ih =>
    have append (a b : List ℕ) : indicatorColumn (a++b) x =
        indicatorColumn a x+(Packed.wordBase:ℤ)^a.length*indicatorColumn b x := by
      simp [indicatorColumn,List.map_append,packed_append]
    rw [List.flatMap_cons,append,select_column,ih,List.length_map,factor]
    push_cast
    ring

private theorem length_possible {r : ℕ} (normal : Normal → Code r → ℕ) (ss : List Normal) :
    (possible normal ss).length=(2^r)^ss.length := by
  induction ss with
  | nil => rfl
  | cons s ss ih => simp [possible,List.length_flatMap,ih,pow_succ',Nat.mul_comm]

def factored {r : ℕ} (normal : Normal → Code r → ℕ) (x : Cells r) : List Normal → ℤ
  | [] => 1
  | s::ss => factored normal x ss *
      factor normal s x.val ((Packed.wordBase:ℤ)^((2^r)^ss.length)) (List.finRange (2^r))

private theorem as_column {r : ℕ} (normal : Normal → Code r → ℕ) (x : Cells r) (ss : List Normal) :
    indicatorColumn (possible normal ss) x.val=factored normal x ss := by
  induction ss with
  | nil => simp [possible,factored,indicatorColumn,Packed.packed,switch,Nat.testBit_two_pow_sub_one,x.isLt]
  | cons s ss ih =>
    rw [possible,blocks,ih,length_possible,factored]

theorem factored_incidence {r : ℕ} (normal : Normal → Code r → ℕ) (ss : List Normal) (x : Cells r) :
    factored normal x ss=incidence (possible normal ss).get x := by
  rw [←as_column]
  unfold indicatorColumn incidence Packed.vector
  let q := possible normal ss
  have e := List.map_ofFn q.get (fun m => switch m x.val)
  rw [List.ofFn_get] at e
  exact congrArg Packed.packed e

end Levine.PhysicalCutMasks
