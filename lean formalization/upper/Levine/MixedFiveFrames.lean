import Levine.MixedSearch
import Levine.MixedFastLayout

/-! To exclude a candidate old frame, a single zero direction or a
single incorrect intersection of two edges suffices. The surviving
frames require the signed endpoint and price tests. -/

namespace Levine.Mixed.Five

open Anchor CutSpace OldProfile Terminal
open SevenProduct (Triple preferred oldCode tripleValid meet Square swapEnds)

abbrev Frames := List (Slot × Triple)

private def oldEdges : Fin 7 → Fin 7 × Fin 7 :=
  ![(0,3),(1,3),(0,1),(3,5),(0,5),(1,5),(0,1)]

private theorem old_edges : ∀ i, oldEdges i=(coreScreen 0).edge ((preferred 8).slot i) := by decide

def markOK (c : Fin 10) (frames : Frames) (t : Triple) (tag : ℕ) : Bool :=
  if tag<7 then oldCode t (Fin.ofNat 7 tag)==0 else
  if tag<56 then
    let i := Fin.ofNat 7 (tag-7)
    let j := Fin.ofNat 7 ((tag-7)/7)
    meet (tripleEdges c t i) (tripleEdges c t j) != meet (oldEdges i) (oldEdges j)
  else frames.any (fun p => p.2==t)

def block (c : Fin 10) (frames : Frames) (mark : Triple → ℕ) (a : Fin 64) : Bool :=
  (List.finRange 64).all fun j =>
    let t := Fin.ofNat 4096 (64*a.val+j.val)
    markOK c frames t (mark t)

theorem mark_all {c : Fin 10} {frames : Frames} {mark : Triple → ℕ}
    (checks : ∀ a,block c frames mark a=true) (t : Triple) : markOK c frames t (mark t)=true := by
  let a : Fin 64 := ⟨t.val/64,by omega⟩
  let j : Fin 64 := ⟨t.val%64,Nat.mod_lt _ (by decide)⟩
  have h := List.all_eq_true.mp (checks a) j (List.mem_finRange j)
  have eq : Fin.ofNat 4096 (64*a.val+j.val)=t := by
    apply Fin.ext
    change (64*(t.val/64)+t.val%64)%4096=t.val
    omega
  change markOK c frames (Fin.ofNat 4096 (64*a.val+j.val)) _=true at h
  simpa only [eq] using h

def normalOK (frames : Frames) : Bool :=
  frames.all fun e => (List.finRange 15).all fun l => !fits e.2 l || l==e.1

theorem mem_frames {c : Fin 10} {frames : Frames} {l : Slot} {t : Triple} (tag : ℕ)
    (check : markOK c frames t tag=true) (norm : normalOK frames=true)
    (valid : tripleValid t=true) (ht : fits t l=true) (same : sameShape c 8 t) : (l,t)∈frames := by
  unfold markOK at check
  split at check
  · have nz := List.all_eq_true.mp valid (Fin.ofNat 7 tag) (List.mem_finRange _)
    exact ((bne_iff_ne.mp nz) (beq_iff_eq.mp check)).elim
  · split at check
    · simp only [old_edges] at check
      exact ((bne_iff_ne.mp check) (same _ _)).elim
    · obtain ⟨⟨s,z⟩,mem,eq⟩ := List.any_eq_true.mp check
      obtain rfl : z=t := beq_iff_eq.mp eq
      have hl := List.all_eq_true.mp (List.all_eq_true.mp norm (s,z) mem) l (List.mem_finRange _)
      have id : l=s := by simpa only [ht,Bool.not_true,Bool.false_or,beq_iff_eq] using hl
      simpa only [id] using mem

private def oldPairs (c : Fin 10) (t : Triple) (s : Square) (rev : Bool) :=
  (List.finRange 7).flatMap fun i =>
    let a := swapEnds (rev != SevenHat.oddDot s.val (i.val+1)) (oldEdges i)
    let b := tripleEdges c t i
    [(b.1,a.1),(b.2,a.2)]

private theorem old_pairs (c : Fin 10) (t : Triple) (s : Square) (r : Bool) :
    oldPairs c t s r=constraints c 8 t s r := by simp only [oldPairs,constraints,old_edges]

def route (c : Fin 10) (list : List Layout) (e : Slot × Triple) : Bool :=
  ([false,true] : List Bool).all fun rev => (List.finRange 8).all fun s =>
    let p := oldPairs c e.2 s rev
    !Consistent p || (completions p).all fun w =>
      list.contains (fastNormalized c (preferred 8) (frame e.2 e.1) s rev (assignment (coreScreen c).size w))

def routes (c : Fin 10) (frames : Frames) (list : List Layout) : Bool := frames.all (route c list)

theorem price_all {c : Fin 10} (left : ∀ k l,(c,k,l)∈CoreGeometry.possible → k=8)
    {frames : Frames} {list : List Layout} (mark : Triple → ℕ)
    (verify : ∀ t,markOK c frames t (mark t)=true) (norm : normalOK frames=true)
    (cases : routes c frames list=true) (prices : ∀ v∈list,v.failsJoint) : PriceAll c := by
  intro k l allowed t valid fits shape s rev consistent w h
  obtain rfl : k=8 := left _ _ allowed
  have frame := mem_frames (mark t) (verify t) norm valid fits shape
  have label := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp cases (l,t) frame)
    rev (by cases rev <;> simp)) s (List.mem_finRange _)
  simp only [old_pairs,consistent,Bool.not_true,Bool.false_or,fast_normalized] at label
  exact prices _ (List.contains_iff_mem.mp (List.all_eq_true.mp label w h))

end Levine.Mixed.Five
