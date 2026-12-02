import Levine.Quotient.CensusForest

/-! A compressed certificate for the higher ranks. Pivot reduction chooses
one coset per one-dimensional extension. To identify its orbit it suffices
to check the images of the stored basis vectors, since the dimensions have
already been checked. -/

namespace Levine.SpaceCensus

open Anchor Quotient QuotientSymmetry Finset
open scoped BigOperators Classical

def rankCheck : Basis → Bool
  | [] => true
  | w::b => decide (w∉items b) && rankCheck b

theorem rankCheck_sound {b : Basis} (h : rankCheck b=true) :
    Module.finrank Bit (decode b) = b.length := by
  induction b with
  | nil => simp [decode]
  | cons w b ih =>
    obtain ⟨hn,hr⟩ := Bool.and_eq_true_iff.mp h
    have hv : vector w ∉decode b := fun hq => of_decide_eq_true hn ((decode_mem b w).mp hq)
    rw [decode,rank_extend _ _ hv,ih hr,List.length_cons]

theorem basis_mem (b : Basis) {w : Code} (h : w∈b) : vector w∈decode b := by
  induction b with
  | nil => simp at h
  | cons a b ih =>
    rcases List.mem_cons.mp h with rfl | h
    · exact (mem_extend _ _ _).mpr (Or.inr ⟨0,Submodule.zero_mem _,(zero_add _).symm⟩)
    · exact (mem_extend _ _ _).mpr (Or.inl (ih h))

theorem le_of_basis (a : Basis) (U : Space) (h : ∀ w∈a, vector w∈U) : decode a ≤ U := by
  induction a with
  | nil => exact bot_le
  | cons w a ih =>
    apply sup_le (ih (fun v hv => h v (List.mem_cons_of_mem _ hv)))
    exact Submodule.span_le.mpr (Set.singleton_subset_iff.mpr (h w List.mem_cons_self))

structure IndexedWitness where
  target : ℕ
  action : ℕ

def quickChild (targets : List Basis) (actions : List FastAction) (child : Basis) (wit : IndexedWitness) : Bool :=
  match targets[wit.target]?, actions[wit.action]? with
  | some t,some a => t.all (fun w => decide (a.apply w∈items child))
  | _,_ => false

theorem quickChild_sound {d : ℕ} {targets : List Basis} {actions : List FastAction}
    {child : Basis} {wit : IndexedWitness}
    (dims : ∀ t∈targets, Module.finrank Bit (decode t)=d) (dim : Module.finrank Bit (decode child)=d)
    (h : quickChild targets actions child wit=true) : ∃ V∈targets.map decode, Orbit V (decode child) := by
  cases ht : targets[wit.target]? with
  | none => simp [quickChild,ht] at h
  | some t =>
    cases ha : actions[wit.action]? with
    | none => simp [quickChild,ht,ha] at h
    | some A =>
      have hm := List.mem_of_getElem? ht
      refine ⟨decode t,List.mem_map.mpr ⟨t,hm,rfl⟩,basisWord A.moves,
        Submodule.eq_of_le_of_finrank_eq ?_ ((rank_move _ _).trans ((dims t hm).trans dim.symm))⟩
      rw [move_decode]
      apply le_of_basis
      intro x hx
      obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hx
      apply (decode_mem child _).mpr
      rw [← A.apply_eq]
      exact of_decide_eq_true (List.all_eq_true.mp (by simpa only [quickChild,ht,ha] using h) w hw)

structure Pivot where
  word : Code
  index : Fin 11
  deriving DecidableEq

def Pivot.bit (p : Pivot) (w : Code) := w.val.testBit p.index.val

def pivotBasis (p : List Pivot) : Basis := p.map Pivot.word

def pivotCheck (p : List Pivot) : Bool :=
  p.all fun a => p.all fun b => a.bit b.word == decide (a.index=b.index)

private theorem bit_zero_items (i : Fin 11) (b : Basis)
    (h : ∀ v∈b, v.val.testBit i.val=false) (w : Code) (hw : w∈items b) : w.val.testBit i.val=false := by
  induction b generalizing w with
  | nil =>
    obtain rfl : w=0 := Finset.mem_singleton.mp hw
    exact Nat.zero_testBit _
  | cons a b ih =>
    have hs : ∀ v∈b, v.val.testBit i.val=false := fun v hv => h v (List.mem_cons_of_mem _ hv)
    rcases Finset.mem_union.mp hw with h1 | h2
    · exact ih hs _ h1
    · obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp h2
      simp [wordXor,Nat.testBit_xor,ih hs _ hv,h a List.mem_cons_self]

def pivotRank (p : List Pivot) : Bool := pivotCheck p && decide ((p.map Pivot.index).Nodup)

theorem pivotRank_sound {p : List Pivot} (h : pivotRank p=true) : rankCheck (pivotBasis p)=true := by
  obtain ⟨pc,nd⟩ := Bool.and_eq_true_iff.mp h
  have hd : (p.map Pivot.index).Nodup := of_decide_eq_true nd
  have H (a) (ha : a∈p) (b) (hb : b∈p) : a.bit b.word = decide (a.index=b.index) :=
    beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp pc a ha) b hb)
  have main : ∀ q : List Pivot, q⊆p → (q.map Pivot.index).Nodup → rankCheck (pivotBasis q)=true := by
    intro q
    induction q with
    | nil => intros; rfl
    | cons a q ih =>
      intro sub hq
      obtain ⟨hne,hnd⟩ := List.nodup_cons.mp hq
      have hsub : q⊆p := List.Subset.trans (List.subset_cons_self _ _) sub
      have self := H a (sub List.mem_cons_self) a (sub List.mem_cons_self)
      have hz (t) (ht : t∈pivotBasis q) : t.val.testBit a.index.val=false := by
        obtain ⟨v,hv,rfl⟩ := List.mem_map.mp ht
        change a.bit v.word=false
        rw [H a (sub List.mem_cons_self) v (hsub hv)]
        exact decide_eq_false (fun eq => hne (List.mem_map.mpr ⟨v,hv,eq.symm⟩))
      have ha : a.word∉items (pivotBasis q) := by
        intro hm
        have hf := bit_zero_items a.index (pivotBasis q) hz a.word hm
        change a.bit a.word=false at hf
        simp [self] at hf
      change (decide (a.word∉items (pivotBasis q)) && rankCheck (pivotBasis q))=true
      simp [ha,ih hsub hnd]
  exact main p (by intro _ hv; exact hv) hd

def clear (p : Pivot) (w : Code) := if p.bit w then wordXor w p.word else w

def reduce : List Pivot → Code → Code
  | [],w => w
  | p::ps,w => reduce ps (clear p w)

def free (p : List Pivot) (w : Code) : Bool := p.all (fun x => !x.bit w)

private theorem bit_clear (a b : Pivot) (w : Code) (h : a.bit b.word=false) :
    a.bit (clear b w) = a.bit w := by
  by_cases hb : b.bit w=true
  · rw [clear,if_pos hb]
    change (w.val ^^^ b.word.val).testBit a.index.val = _
    rw [Nat.testBit_xor]
    change (a.bit w ^^ a.bit b.word) = _
    rw [h,Bool.xor_false]
  · rw [clear,if_neg hb]

private theorem bit_cleared (a : Pivot) (w : Code) (h : a.bit a.word=true) : a.bit (clear a w)=false := by
  by_cases hw : a.bit w=true
  · rw [clear,if_pos hw]
    change (w.val ^^^ a.word.val).testBit a.index.val = false
    rw [Nat.testBit_xor]
    change (a.bit w ^^ a.bit a.word) = false
    rw [hw,h]; rfl
  · rw [clear,if_neg hw]
    cases he : a.bit w <;> simp_all

private theorem bit_reduce (a : Pivot) (p : List Pivot) (w : Code) (h : ∀ x∈p, a.bit x.word=false) :
    a.bit (reduce p w) = a.bit w := by
  induction p generalizing w with
  | nil => rfl
  | cons b p ih =>
    rw [reduce,ih _ (fun x hx => h x (List.mem_cons_of_mem _ hx)),bit_clear _ _ _ (h b List.mem_cons_self)]

theorem free_reduce (p : List Pivot) (w : Code) (h : pivotCheck p=true) : free p (reduce p w)=true := by
  have hh (a) (ha : a∈p) (b) (hb : b∈p) : a.bit b.word = decide (a.index=b.index) :=
    beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp h a ha) b hb)
  have H : ∀ (q : List Pivot) (w : Code), q⊆p → ∀ a∈q, a.bit (reduce q w)=false := by
    intro q
    induction q with
    | nil => simp
    | cons b q ih =>
      intro w sub a ha
      have hb := sub List.mem_cons_self
      have hq : q⊆p := List.Subset.trans (List.subset_cons_self _ _) sub
      change a.bit (reduce q (clear b w)) = false
      by_cases he : ∃ t∈q, t.index=a.index
      · obtain ⟨t,ht,hidx⟩ := he
        have hz := ih (clear b w) hq t ht
        simpa only [Pivot.bit,hidx] using hz
      · rcases List.mem_cons.mp ha with hab | ha
        · subst a
          have hnone (t) (ht : t∈q) : b.bit t.word=false := by
            rw [hh b hb t (hq ht)]
            exact decide_eq_false (fun ht' => he ⟨t,ht,ht'.symm⟩)
          rw [bit_reduce b q _ hnone,bit_cleared b w (by simp only [hh b hb b hb,decide_true])]
        · exact False.elim (he ⟨a,ha,rfl⟩)
  exact List.all_eq_true.mpr (fun a ha => by simp [H p w (by intro _ hx; exact hx) a ha])

private theorem extend_add_member (U : Space) (x y : Q) (hy : y∈U) : extend U (x+y)=extend U x := by
  have addle (v z : Q) (hz : z=v+y) : extend U z ≤ extend U v := by
    apply sup_le (le_sup_left : U ≤ extend U v)
    apply Submodule.span_le.mpr
    apply Set.singleton_subset_iff.mpr
    rw [hz]
    exact Submodule.add_mem _ ((mem_extend U _ _).mpr (Or.inr ⟨0,U.zero_mem,(zero_add _).symm⟩))
      ((le_sup_left : U ≤ extend U v) hy)
  apply le_antisymm (addle _ _ rfl) (addle _ _ ?_)
  have hyy : y+y=0 := by funext i; exact (by decide : ∀ a : Bit, a+a=0) _
  rw [add_assoc,hyy,add_zero]

theorem reduce_same (p : List Pivot) (w : Code) :
    decode (reduce p w::pivotBasis p) = decode (w::pivotBasis p) := by
  let U := decode (pivotBasis p)
  have H : ∀ (q : List Pivot) (v : Code), q⊆p → extend U (vector (reduce q v))=extend U (vector v) := by
    intro q
    induction q with
    | nil => intros; rfl
    | cons a q ih =>
      intro v hh
      rw [reduce,ih _ (List.Subset.trans (List.subset_cons_self _ _) hh)]
      by_cases hb : a.bit v=true
      · rw [clear,if_pos hb,vector_xor]
        exact extend_add_member U _ _ (basis_mem _ (List.mem_map.mpr ⟨a,hh List.mem_cons_self,rfl⟩))
      · simp [clear,hb]
  exact H p w (by intro _ hx; exact hx)

def cosetLayer (old : List (List Pivot)) (targets : List Basis) (actions : List FastAction)
    (wit : List Pivot → Code → IndexedWitness) : Bool :=
  old.all fun p => pivotCheck p && (List.finRange 2048).all fun w =>
    !free p w || decide (w∈items (pivotBasis p)) || !good (w::pivotBasis p) ||
    quickChild targets actions (w::pivotBasis p) (wit p w)

theorem coset_step {d : ℕ} {old : List (List Pivot)} {targets : List Basis} {actions : List FastAction}
    {wit : List Pivot → Code → IndexedWitness}
    (before : ∀ p∈old, Module.finrank Bit (decode (pivotBasis p))=d)
    (after : ∀ b∈targets, Module.finrank Bit (decode b)=d+1)
    (hc : cosetLayer old targets actions wit=true) :
    Step ((old.map pivotBasis).map decode) (targets.map decode) := by
  intro U hU q hq hgood
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hU
  obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hb
  let w := reduce p (encoded q)
  have he : decode (w::pivotBasis p) = extend (decode (pivotBasis p)) q := by
    rw [reduce_same,decode,vector_encoded]
  have hr : Module.finrank Bit (decode (w::pivotBasis p)) = d+1 := by rw [he,rank_extend _ _ hq,before _ hp]
  have hg : good (w::pivotBasis p)=true := (good_iff _).mpr (he ▸ hgood)
  have hn : w∉items (pivotBasis p) := by
    intro hm
    have hs := extend_inside _ _ ((decode_mem (pivotBasis p) w).mpr hm)
    change extend (decode (pivotBasis p)) (vector w) = _ at hs
    change Module.finrank Bit (extend (decode (pivotBasis p)) (vector w)) = _ at hr
    rw [hs,before _ hp] at hr
    omega
  obtain ⟨piv,hs⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp hc p hp)
  have hw := List.all_eq_true.mp hs w (List.mem_finRange _)
  have hv : free p w = true := free_reduce p _ piv
  have hchild : quickChild targets actions (w::pivotBasis p) (wit p w) = true := by
    simpa only [hv,Bool.not_true,hn,decide_false,hg,Bool.false_or] using hw
  simpa only [he] using quickChild_sound after hr hchild

end Levine.SpaceCensus
