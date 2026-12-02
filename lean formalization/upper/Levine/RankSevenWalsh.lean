import Levine.RankSevenAmbient
import Levine.Quotient.CensusPacked

/-! A bit-sliced Walsh transform. A pair of nonnegative tables records
the positive and negative terms separately, so the butterfly computation
uses ordinary addition with no modular overflow. Each natural-number
bit plane represents all 2,048 input words simultaneously. -/

namespace Levine.RankSeven.Walsh

open Anchor Quotient QuotientBridge GraphicMinor SpaceCensus Finset
open SpaceCensus.Packed
open scoped BigOperators

def butterfly {d : ℕ} (j : Fin d) (f : Cube d→ℤ) (z : Cube d) :=
  f (z+coordinate j)+character (z j)*f z

def applyAxes {d : ℕ} (js : List (Fin d)) (f : Cube d→ℤ) := js.foldr butterfly f

private theorem cons_succ {d : ℕ} (b : Bit) (x : Cube d) (j : Fin d) :
    Fin.cons b x+coordinate j.succ=Fin.cons b (x+coordinate j) := by
  funext p
  refine Fin.cases ?_ (fun k=>?_) p <;> simp [coordinate,Pi.single_apply]

private theorem cons_zero {d : ℕ} (b : Bit) (x : Cube d) :
    Fin.cons b x+coordinate 0=Fin.cons (b+1) x := by
  funext p
  refine Fin.cases ?_ (fun k=>?_) p <;> simp [coordinate]

private theorem tail_axes {d : ℕ} (js : List (Fin d)) (f : Cube (d+1)→ℤ) (b : Bit) (x : Cube d) :
    applyAxes (js.map Fin.succ) f (Fin.cons b x)=applyAxes js (fun u=>f (Fin.cons b u)) x := by
  induction js generalizing x with
  | nil => rfl
  | cons i js ih =>
    change applyAxes (js.map Fin.succ) f (Fin.cons b x+coordinate i.succ)+
      character ((Fin.cons b x : Cube (d+1)) i.succ)*applyAxes (js.map Fin.succ) f (Fin.cons b x)=_
    rw [cons_succ,ih,ih,Fin.cons_succ];rfl

theorem axes_correct {d : ℕ} (f : Cube d→ℤ) (z : Cube d) :
    applyAxes (List.finRange d) f z=coefficient f z := by
  induction d with
  | zero =>
    change f z=_
    have only (q : Cube 0) : q=z := Subsingleton.elim _ _
    simp [coefficient,dot,only]
  | succ d ih =>
    obtain ⟨⟨b,x⟩,hz⟩ := (Fin.consEquiv (fun _ : Fin (d+1)=>Bit)).surjective z
    change Fin.cons b x=z at hz;subst z
    rw [List.finRange_succ,coefficient_cons]
    change applyAxes (List.map Fin.succ (List.finRange d)) f (Fin.cons b x+coordinate 0)+
      character ((Fin.cons b x : Cube (d+1)) 0)*applyAxes (List.map Fin.succ (List.finRange d)) f (Fin.cons b x)=_
    rw [cons_zero,tail_axes,tail_axes,ih,ih,Fin.cons_zero]
    rcases bit_cases b with rfl|rfl
    · simp [add_comm]
    · rw [show (1:Bit)+1=0 by decide]

def select (flag a b : ℕ) := (flag &&& a) ||| ((flag ^^^ fullMask) &&& b)

theorem select_at (flag a b : ℕ) (w : Code) :
    (select flag a b).testBit w.val=(if flag.testBit w.val then a.testBit w.val else b.testBit w.val) := by
  simp only [select,Nat.testBit_or,Nat.testBit_and,Nat.testBit_xor,at_fullMask]
  cases flag.testBit w.val <;> simp

def mix (flag : ℕ) (a b : List ℕ) := List.zipWith (select flag) a b

theorem mix_value (flag : ℕ) (a b : List ℕ) (w : Code) (eq : a.length=b.length) :
    value (mix flag a b) w=if flag.testBit w.val then value a w else value b w := by
  induction a generalizing b with
  | nil => cases b <;> simp_all [value,mix]
  | cons a as ih =>
    cases b with
    | nil => simp at eq
    | cons b bs =>
      simp only [List.length_cons,Nat.succ.injEq] at eq
      change bitVal ((select flag a b).testBit w.val)+2*value (mix flag as bs) w=_
      rw [select_at,ih bs eq]
      cases flag.testBit w.val <;> rfl

private theorem add_length (a b : List ℕ) (c : ℕ) (h : a.length=b.length) :
    (addPlanes a b c).length=a.length+1 := by
  induction a generalizing b c with
  | nil => cases b <;> simp_all [addPlanes]
  | cons a as ih =>
    cases b with
    | nil => simp at h
    | cons b bs => simp only [List.length_cons,Nat.succ.injEq] at h; simp [addPlanes,ih _ _ h]

abbrev Tables := List ℕ × List ℕ
def valid (p : Tables) := p.1.length=p.2.length

def advance (j : Fin 11) (p : Tables) : Tables :=
  let m := highMask j.val
  (addPlanes (p.1.map (swap j)) (mix m p.2 p.1) 0,
   addPlanes (p.2.map (swap j)) (mix m p.1 p.2) 0)

theorem valid_advance (j : Fin 11) (p : Tables) (hp : valid p) : valid (advance j p) := by
  change p.1.length=p.2.length at hp
  have first : (p.1.map (swap j)).length=(mix (highMask j.val) p.2 p.1).length := by simp [mix,hp]
  have second : (p.2.map (swap j)).length=(mix (highMask j.val) p.1 p.2).length := by simp [mix,hp]
  simp only [valid,advance,add_length _ _ _ first,add_length _ _ _ second,List.length_map,hp]

private theorem value_swap (j : Fin 11) (a : List ℕ) (w : Code) :
    value (a.map (swap j)) w=value a (wordXor w (Packed.unit j)) := by
  induction a with
  | nil => rfl
  | cons h t ih => simp only [List.map_cons,value,swap_bit,ih]

private theorem unit_vector : ∀ j : Fin 11,vector (Packed.unit j)=coordinate j := by decide

private theorem encode_flip (j : Fin 11) (x : Q) :
    wordXor (encoded x) (Packed.unit j)=encoded (x+coordinate j) := by
  apply wordEquiv.injective
  change vector (wordXor _ _)=vector _
  rw [vector_xor,vector_encoded,vector_encoded,unit_vector]

def readAt (p : Tables) (x : Q) := (value p.1 (encoded x):ℤ)-value p.2 (encoded x)

theorem advance_correct (j : Fin 11) (p : Tables) (hp : valid p) (x : Q) :
    readAt (advance j p) x=butterfly j (readAt p) x := by
  change p.1.length=p.2.length at hp
  have first : (p.1.map (swap j)).length=(mix (highMask j.val) p.2 p.1).length := by simp [mix,hp]
  have second : (p.2.map (swap j)).length=(mix (highMask j.val) p.1 p.2).length := by simp [mix,hp]
  have hb : (highMask j.val).testBit (encoded x).val=decide (x j≠0) :=
    (high_bit j (encoded x)).trans (encode_testBit x j)
  simp only [readAt,advance,butterfly,add_value _ _ _ _ first,add_value _ _ _ _ second,
    mix_value _ _ _ _ hp,mix_value _ _ _ _ hp.symm,value_swap,encode_flip,hb,Nat.zero_testBit,bitVal,add_zero]
  by_cases hx:x j=0 <;> simp [hx,character] <;> ring

def transform (p : Tables) := (List.finRange 11).foldr advance p

theorem transform_correct (p : Tables) (hp : valid p) (z : Q) :
    readAt (transform p) z=coefficient (readAt p) z := by
  have h (js : List (Fin 11)) : valid (js.foldr advance p) ∧
      ∀ x,readAt (js.foldr advance p) x=applyAxes js (readAt p) x := by
    induction js with
    | nil => exact ⟨hp,fun _=>rfl⟩
    | cons j js ih =>
      refine ⟨valid_advance _ _ ih.1,fun x=>?_⟩
      change readAt (advance j (js.foldr advance p)) x=butterfly j (applyAxes js (readAt p)) x
      rw [advance_correct _ _ ih.1]
      simp only [butterfly,ih.2]
  exact ((h (List.finRange 11)).2 z).trans (axes_correct _ _)

end Levine.RankSeven.Walsh
