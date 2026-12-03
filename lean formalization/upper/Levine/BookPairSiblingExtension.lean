import Levine.BookPairSiblingRanges

/-! A prefix can be priced on its own hats. When the last arrow uses
a new hat, its two conditional bounds are copied to the larger cube. -/
namespace Levine.BookPair.Sibling
open Anchor CutSpace FiniteGame SevenProduct Finset
open PriceSearch
open private member from Levine.BookPairSiblingRanges
open scoped BigOperators
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

def liftedCaps (m v extra : ℕ) := (Projected.extend 2 m (v:ℤ) extra).toNat

noncomputable section

private theorem copied {m v : ℕ} (small : Small v m) (e : ℕ) :
    Small (liftedCaps m v e) (m+e) ∧
      ∀ (w : Fin (2^(m+e))) (s : Fin 2),
        cap (liftedCaps m v e) w.val s=cap v (w.val%2^m) s := by
  let a (w : Fin (2^(m+e))) (s : Fin 2) : ℕ :=
    Packed.digit v (2*(w.val%2^m)+s.val)
  let f (i : Fin (2^(m+e)*2)) := a i.divNat i.modNat
  have fc (i) : f i≤1048575 := by
    have h := (small_cap small (Fin.ofNat (2^m) i.divNat.val) i.modNat).2
    change (Packed.digit v (2*(i.divNat.val%2^m)+i.modNat.val):ℤ)≤1048575 at h
    change Packed.digit v (2*(i.divNat.val%2^m)+i.modNat.val)≤1048575
    exact_mod_cast h
  have bounded (i) : f i<Block.base := (fc i).trans_lt (by decide)
  have repr : Rectangular.matrix (fun w s => (a w s:ℤ))=(Block.lanes Block.base f:ℤ) :=
    (Rectangular.flat _).symm.trans (Block.vector_lanes f)
  have old : Projected.extend 2 m (v:ℤ) e=Rectangular.matrix (fun w s => (a w s:ℤ)) := by
    simpa only [cap_matrix small] using
      Rectangular.extend_matrix (fun (w : Fin (2^m)) (s : Fin 2) => cap v w.val s) e
  have num : liftedCaps m v e=Block.lanes Block.base f := by
    rw [liftedCaps,old,repr,Int.toNat_natCast]
  have length := Block.lanes_lt f bounded
  have eqdigit (i : Fin (2^(m+e)*2)) : Packed.digit (liftedCaps m v e) i.val=f i := by
    rw [num,Block.digit_lanes f bounded]
  constructor
  · change Rectangular.trunc ((2^(m+e))*2) 1048575 (liftedCaps m v e)=liftedCaps m v e
    apply Int.natCast_inj.mp
    rw [←Packed.decode_vector _ _ (Rectangular.trunc_lt _ _ _ (by decide)),←Packed.decode_vector _ _ (num ▸ length)]
    apply congrArg Packed.vector
    funext i
    apply congrArg Int.ofNat
    rw [Rectangular.trunc,Block.digit_and,←Rectangular.all_lanes,Block.digit_lanes _ (fun _ => by decide),eqdigit]
    change f i &&& (2^20-1)=f i
    rw [Nat.and_two_pow_sub_one_eq_mod,Nat.mod_eq_of_lt (by have := fc i;omega)]
  · intro w s
    let j := finProdFinEquiv (w,s)
    have read := eqdigit j
    obtain ⟨h1,h2⟩ := Prod.ext_iff.mp (finProdFinEquiv.symm_apply_apply (w,s))
    change j.divNat=w at h1
    change j.modNat=s at h2
    change Packed.digit (liftedCaps m v e) (s.val+2*w.val)=a j.divNat j.modNat at read
    rw [h1,h2,Nat.add_comm] at read
    change (Packed.digit (liftedCaps m v e) (2*w.val+s.val):ℤ)=(a w s:ℤ)
    exact_mod_cast read

def Group.lift (g : Group) (e : ℕ) : Group :=
  ⟨g.terms,g.slot,g.price,g.dim+e,liftedCaps g.dim g.caps e⟩

theorem model_lift {D : Diagram} {g : Group} {x : ℕ} (M : Model g D x)
    (sz : Projected.width D.count g.terms≤g.dim) (e : ℕ) (lim : g.dim+e≤16) :
    Model (g.lift e) D x := by
  obtain ⟨small,read⟩ := copied M.capsSmall e
  refine ⟨M.minPrice,lim,small,?_⟩
  intro w c
  let v := Fin.ofNat (2^g.dim) w.val
  change 262144+score D g.terms g.price x (g.dim+e) w c≤cap (liftedCaps g.dim g.caps e) w.val (signClass D.axis g.slot c)
  rw [read]
  have core := (coreWidth D.count g.terms).trans sz
  have word : Fin.ofNat (2^D.count) w.val=Fin.ofNat (2^D.count) v.val := by
    apply Fin.ext
    exact (Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow _ core)).symm
  have ends (t : Projected.Edge) (h : t∈g.terms) : t.2.1<g.dim ∧ t.2.2<g.dim := by
    have k : ∀ {ts : List Projected.Edge},t∈ts → t.2.1<Projected.width D.count ts ∧ t.2.2<Projected.width D.count ts := by
      intro ts mem
      induction ts with
      | nil => simp at mem
      | cons u us ih =>
        rcases List.mem_cons.mp mem with rfl|mem
        · simp only [Projected.width];omega
        · obtain ⟨h1,h2⟩ := ih mem
          simp only [Projected.width]
          omega
    obtain ⟨lh,rh⟩ := k h
    exact ⟨lh.trans_le sz,rh.trans_le sz⟩
  have ones : (g.terms.map fun t => difference w.val (g.dim+e) t.2.1 t.2.2*Projected.phase D.axis t.1 c)=
      g.terms.map fun t => difference v.val g.dim t.2.1 t.2.2*Projected.phase D.axis t.1 c := by
    apply List.map_congr_left
    intro t inc
    obtain ⟨h,k⟩ := ends t inc
    change difference w.val (g.dim+e) t.2.1 t.2.2*_ = difference (w.val%2^g.dim) g.dim t.2.1 t.2.2*_
    simp only [difference,Nat.mod_eq_of_lt h,Nat.mod_eq_of_lt k,
      Nat.mod_eq_of_lt (h.trans_le (Nat.le_add_right ..)),Nat.mod_eq_of_lt (k.trans_le (Nat.le_add_right ..)),
      Nat.testBit_mod_two_pow,h,k,decide_true,Bool.true_and]
  have old := M.dominates v c
  unfold score at old ⊢
  rw [word,ones]
  exact old

def Group.acceptLifted (g : Group) (n : ℕ) (t : NumericTicket) (j k : ℕ) : Bool :=
  let target := Projected.width n t.terms
  decide (g.dim≤target ∧ target≤16) && (g.lift (target-g.dim)).acceptAt n t j k

theorem from_lifted (D : Diagram) (L : PriceLedger) (x n : ℕ) (a : Fin 3) (base : ℤ)
    (hn : D.count=n) (ha : D.axis=a) (hb : base=Projected.baseline n x) (model : Projected.Bounded D x)
    (g : Group) (lo : ℕ) (rows : List ℕ) (valid : g.valid n a base=true)
    (tests : rows.all (fun z => g.acceptLifted n (L.numericTicket ((lo+z/256)%L.ticketCount))
      ((z/16)%16) (z%16))=true) :
    Covers D L lo (marks (rows.map (·/256))) := by
  subst n a base
  obtain ⟨numbers, _⟩ := Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp valid).1
  have sz := (of_decide_eq_true numbers).2.2.2.1
  have M := model_of_valid g D x model valid
  intro i yes
  obtain ⟨z,mem,rfl⟩ := List.mem_map.mp (member yes)
  let t := L.numericTicket ((lo+z/256)%L.ticketCount)
  have ok := List.all_eq_true.mp tests z mem
  change g.acceptLifted D.count t ((z/16)%16) (z%16)=true at ok
  obtain ⟨limits,fee⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨hmin,hmax⟩ := of_decide_eq_true limits
  exact supported_at D t x model _ (model_lift M sz _ (by omega)) _ _ fee

end
end Levine.BookPair.Sibling
