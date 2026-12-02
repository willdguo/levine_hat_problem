import Levine.LowUnsignedMoveMachine
import Levine.GraphRankOneShapes

/-! A checked move records the permutation of the formal coordinates
and the injection of the target hats into the source hats. The formal
basis change is a word in four verified generators of GL(4,2). -/
namespace Levine.LowUnsigned

open Anchor CutSpace GraphRankOne QuotientBridge QuotientSymmetry

set_option maxRecDepth 8192
set_option maxHeartbeats 2000000

private def switchData (g : Fin 4) : ℕ × ℕ × ℕ × ℕ :=
  match g.val with
  | 0 => (19660,4369,8738,1)
  | 1 => (25057,1542,6168,2)
  | 2 => (30727,120,1920,4)
  | _ => (6553,8738,17476,1)

private theorem mask_form (g : Fin 4) (z : ℕ) :
    maskStep g z=shiftGroup z (switchData g).1 (switchData g).2.1
      (switchData g).2.2.1 (switchData g).2.2.2 := by
  fin_cases g <;> rfl

private theorem coordinate_rule : ∀ (g : Fin 4) (v : Fin 15),
    let p := (slotStep g v).val
    let fixed := (switchData g).1
    let low := (switchData g).2.1
    let high := (switchData g).2.2.1
    let d := (switchData g).2.2.2
    let a := fixed.testBit v.val
    let b := decide (d≤v.val) && low.testBit (v.val-d)
    let c := high.testBit (d+v.val)
    (a || b || c)=true ∧ (a=true → v.val=p) ∧
      (b=true → v.val-d=p) ∧ (c=true → d+v.val=p) := by decide +kernel

private theorem select_bit (Z : ℕ → Bool) (p i j k : ℕ) (a b c : Bool)
    (ok : (a || b || c)=true ∧ (a=true → i=p) ∧ (b=true → j=p) ∧ (c=true → k=p)) :
    ((a && Z i) || (b && Z j) || (c && Z k))=Z p := by
  rcases ok with ⟨one,first,second,third⟩
  cases a <;> cases b <;> cases c <;> simp_all

private theorem step_bit (g : Fin 4) (z : ℕ) (v : Fin 15) :
    (maskStep g z).testBit v.val=z.testBit (slotStep g v).val := by
  rw [mask_form]
  let f := (switchData g).1
  let l := (switchData g).2.1
  let h := (switchData g).2.2.1
  let d := (switchData g).2.2.2
  change (shiftGroup z f l h d).testBit v.val=_
  rw [shiftGroup,Nat.testBit_or,Nat.testBit_or,Nat.testBit_shiftLeft,Nat.testBit_shiftRight,
    Nat.testBit_and,Nat.testBit_and,Nat.testBit_and]
  calc
    _ = ((f.testBit v.val && z.testBit v.val) ||
      ((decide (d≤v.val) && l.testBit (v.val-d)) && z.testBit (v.val-d)) ||
      (h.testBit (d+v.val) && z.testBit (d+v.val))) := by ac_rfl
    _ = z.testBit (slotStep g v).val := select_bit z.testBit _ _ _ _ _ _ _ (coordinate_rule g v)

private theorem word_bit (w : List (Fin 4)) (z : ℕ) (v : Fin 15) :
    (maskWord w z).testBit v.val=z.testBit (slotWord w v).val := by
  induction w generalizing z with
  | nil => rfl
  | cons g gs ih =>
    rw [maskWord,ih,step_bit]
    rfl

/-- The checked incidences determine a formal basis change and a hat injection. -/
def transport_of_move {w : List (Fin 4)} {hatNames : ℕ} {s t : List ℕ}
    (checked : moveOK w hatNames s t=true) : Transport s t := by
  obtain ⟨top,masks⟩ := Bool.and_eq_true_iff.mp checked
  obtain ⟨bounds,distinct⟩ := Bool.and_eq_true_iff.mp top
  let inds (a : Fin t.length) := name hatNames a.val
  have valid (a : Fin t.length) : inds a<s.length := by
    exact of_decide_eq_true (List.all_eq_true.mp bounds _
      (List.mem_map_of_mem (List.mem_range.mpr a.isLt)))
  have indexed : List.ofFn inds=(List.range t.length).map (name hatNames) := by
    rw [List.ofFn_eq_map,←List.map_coe_finRange t.length,List.map_map]
    rfl
  have inj : Function.Injective inds :=
    List.nodup_ofFn.mp (indexed.symm ▸ of_decide_eq_true distinct)
  let e : Fin t.length ↪ Fin s.length :=
    ⟨fun a => ⟨inds a,valid a⟩,fun _ _ h => inj (congrArg Fin.val h)⟩
  refine ⟨basisWord w,e,fun a v hv => ?_⟩
  have h := beq_iff_eq.mp (List.all_eq_true.mp masks a (List.mem_finRange a))
  change t.get a=maskWord w (s[inds a]?.getD 0) at h
  rw [List.getElem?_eq_getElem (valid a),Option.getD_some] at h
  rw [h,word_bit] at hv
  rw [←slot_word w v,Equiv.symm_apply_apply]
  exact hv

end Levine.LowUnsigned
