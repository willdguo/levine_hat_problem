import Levine.LowUnsignedPriceMachine
import Levine.LowUnsignedGeometry
import Levine.LowSigned

/-! The price first bounds the intersection of any realized cut with
each of the sixteen hyperplanes. The unsigned graph inequality then
applies to every ordering of the fifteen edges and every decoder. -/
namespace Levine.LowUnsigned

open Anchor CutSpace FiniteGame GraphPrice QuotientBridge Terminal Finset
open LowSigned (Layout)
open scoped BigOperators

set_option maxHeartbeats 1200000
set_option maxRecDepth 16384

private theorem simplex_read : ∀ (t : Fin 16) (u : Fin 15),
    (LowSigned.simplex t.val).testBit u.val=SevenHat.oddDot t.val (u.val+1) := by decide +kernel

private theorem slice_bit (m : ℕ) (g : Fin 4) (u : Fin 15) :
    ((digit m g.val) <<< (4*g.val)).testBit u.val =
      if u.val/4=g.val then m.testBit u.val else false := by
  simp only [digit,show (16:ℕ)=2^4 by decide,Nat.testBit_shiftLeft,Nat.testBit_mod_two_pow,
    Nat.testBit_shiftRight]
  by_cases same : u.val/4=g.val
  · have le : 4*g.val≤u.val := by omega
    have lt : u.val-4*g.val<4 := by omega
    simp [same,le,lt,Nat.add_sub_of_le le]
  · by_cases le : 4*g.val≤u.val
    · have outside : ¬u.val-4*g.val<4 := by omega
      simp [same,le,outside]
    · simp [same,le]

private theorem Price.cost_exact (p : Price) (valid : p.valid=true) (m : ℕ) :
    p.cost m=p.direct m := by
  obtain ⟨_,parts⟩ := Bool.and_eq_true_iff.mp valid
  have sub (g : Fin 4) : p.part g.val (digit m g.val) = p.direct (digit m g.val <<< (4*g.val)) := by
    exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp parts g (List.mem_finRange g))
      (⟨digit m g.val,Nat.mod_lt _ (by decide)⟩ : Fin 16) (List.mem_finRange _))
  have part (g : ℕ) (hg : g<4) : p.part g (digit m g)=p.direct (digit m g <<< (4*g)) :=
    sub ⟨g,hg⟩
  rw [Price.cost,part 0 (by decide),part 1 (by decide),part 2 (by decide),part 3 (by decide)]
  simp only [Price.direct,List.sum_ofFn,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro u _
  have slice (g : ℕ) (hg : g<4) : ((digit m g) <<< (4*g)).testBit u.val =
      if u.val/4=g then m.testBit u.val else false := slice_bit m ⟨g,hg⟩ u
  rw [slice 0 (by decide),slice 1 (by decide),slice 2 (by decide),slice 3 (by decide)]
  have hu := u.isLt
  have h : u.val/4=0 ∨ u.val/4=1 ∨ u.val/4=2 ∨ u.val/4=3 := by omega
  rcases h with h|h|h|h <;> simp [h]

private def row (L : Layout) (p : Price) : Row L.count :=
  ⟨fun u => (L.hat L.first u,L.hat L.second u),p.normal,p.edge⟩

private theorem row_correct (L : Layout) (p : Price) (valid : p.valid=true) :
    0<(row L p).normalSum ∧ (row L p).correct := by
  obtain ⟨top,_⟩ := Bool.and_eq_true_iff.mp valid
  obtain ⟨pos,edges⟩ := Bool.and_eq_true_iff.mp top
  constructor
  · simpa only [row,Row.normalSum,Price.mass,List.sum_ofFn] using (of_decide_eq_true pos : 0<p.mass)
  · intro v
    change (∑ t,if SevenHat.inside t v then p.normal t else 0)=p.edge v
    rw [beq_iff_eq.mp (List.all_eq_true.mp edges v (List.mem_finRange v)),Price.expected,List.sum_ofFn]
    apply Finset.sum_congr rfl
    intro t _
    have eq := simplex_read ⟨t.val+1,by omega⟩ v
    simp only [SevenHat.inside,eq]

private theorem unsigned_hits (L : Layout) (p : Price) (x : Word L.count) (t : Fin 16) :
    (row L p).hits x t=p.direct (L.crossing x &&& LowSigned.simplex t.val) := by
  simp only [Row.hits,row,Price.direct,List.sum_ofFn]
  apply Finset.sum_congr rfl
  intro u _
  simp only [Nat.testBit_and,LowSigned.Layout.crossing,LowSigned.bits_read,simplex_read]
  cases x (L.hat L.first u) <;> cases x (L.hat L.second u) <;>
    cases SevenHat.oddDot t.val (u.val+1) <;> simp

private theorem realized_endpoints (L : Layout) (p : Price) (stars : List ℕ) (shape : ShapeFacts L stars)
    (z : Fin 1024) {n : ℕ} {i j : Point → Fin n} (real : (Signature.mk z.val stars).Realizes i j) :
    ∃ e : Fin L.count ↪ Fin n, (row L p).realized e i j (LowSigned.backward z.val) := by
  have zero : ∀ u : Fin 15,CensusOrientation.representative 0 u=false := by decide +kernel
  have reads : L.Reads stars := by
    refine ⟨shape.length,fun u => ?_⟩
    simpa only [record_ends,zero,Bool.false_eq_true,if_false] using shape.endpoints u
  exact L.matches_of_signature z stars reads real

/-- The visible-word price pays for all sixteen hyperplanes on each cut.
Its physical consequence holds for every orientation and every decoder. -/
theorem rejects_on_stars (L : Layout) (p : Price) (pv : p.valid=true)
    (stars : List ℕ) (shape : ShapeFacts L stars) (z : Fin 1024) (cap : Fin (2^L.count) → ℕ)
    (upper : ∀ (a : Fin (2^L.count)) (t : Fin 16),p.cost (L.cutAt a.val &&& LowSigned.simplex t.val)≤cap a)
    (budget : 5*(∑ a,cap a)≤16*(2^L.count)*p.mass) {n : ℕ} {i j : Point → Fin n}
    (real : (Signature.mk z.val stars).Realizes i j) (f : Word n → Four →ₗ[Bit] Bit) :
    ¬GraphRelabel.High i j f := by
  obtain ⟨pos,correct⟩ := row_correct L p pv
  obtain ⟨e,arrows⟩ := realized_endpoints L p stars shape z real
  let capWord (x : Word L.count) := cap (visible L.count x)
  apply not_high_of_unsigned (row L p) pos correct capWord _ _ e i j _ arrows f
  · intro x t
    let a := visible L.count x
    have cutoff : L.cutAt a.val=L.crossing x :=
      congrArg L.crossing (funext (GraphPrice.binary_bit x))
    have bound := upper a t
    rw [p.cost_exact pv,cutoff] at bound
    rw [unsigned_hits]
    exact bound
  · have total := (visible L.count).symm.sum_comp capWord
    simp only [capWord,Equiv.apply_symm_apply] at total
    have count : wordCount L.count=2^L.count := by
      simpa only [Fintype.card_fin] using Fintype.card_congr (visible L.count)
    rw [←total,count]
    have mass : (row L p).normalSum=p.mass := by
      simp only [row,Row.normalSum,Price.mass,List.sum_ofFn]
    rw [mass]
    simpa only [mul_assoc,mul_comm p.mass (2^L.count)] using budget

theorem rejects_of_checks (r : Fin 5732) (used : paid r=true) (z : Fin 1024)
    (pv : (price (selected r)).valid=true) (sh : ShapeFacts (layout r) (canonical r))
    (cv : ∀ c : Fin 3616,(cutBound c).valid=true) (checked : rowOK r=true)
    {n : ℕ} {i j : Point → Fin n} (real : (Signature.mk z.val (canonical r)).Realizes i j)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  let L := layout r
  let p := price (selected r)
  let c (a : Fin (2^L.count)) := cutBound (boundAt r a.val)
  have measured (a : Fin (2^L.count)) : (c a).bank=selected r ∧ (c a).cut=L.cutAt a.val := by
    rw [rowOK,if_pos used] at checked
    have h := List.all_eq_true.mp (Bool.and_eq_true_iff.mp checked).1 a (List.mem_finRange a)
    simpa only [Bool.and_eq_true_iff,beq_iff_eq] using h
  have budget : 5*(∑ a : Fin (2^L.count),(c a).ceiling)≤16*(2^L.count)*p.mass := by
    rw [rowOK,if_pos used] at checked
    simpa only [List.sum_ofFn] using of_decide_eq_true (Bool.and_eq_true_iff.mp checked).2
  apply rejects_on_stars L p pv (canonical r) sh z (fun a => (c a).ceiling) _ budget real f
  intro a t
  have bound := of_decide_eq_true (List.all_eq_true.mp (cv (boundAt r a.val)) t (List.mem_finRange t))
  change (price (c a).bank).cost ((c a).cut &&& LowSigned.simplex t.val)≤(c a).ceiling at bound
  rw [(measured a).1,(measured a).2] at bound
  exact bound

end Levine.LowUnsigned
