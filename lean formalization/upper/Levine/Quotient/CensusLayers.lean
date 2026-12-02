import Levine.Quotient.CensusCosts
import Levine.Quotient.CensusActions

/-! The finite input for one census row consists of a parent basis and one
orbit witness per admissible one-dimensional extension. A 2,048-bit integer
checks that the witnesses cover every required coset simultaneously. -/

namespace Levine.SpaceCensus.CensusLayers

open Anchor Quotient SpaceCensus Finset
open Packed PackedActions
open scoped Classical

def rowList (size : ℕ) (rows : ℕ → Basis) : List Basis := (List.range size).map rows

private theorem row_mem {size i : ℕ} (rows : ℕ → Basis) (h : i < size) : rows i∈rowList size rows :=
  List.mem_map.mpr ⟨i,List.mem_range.mpr h,rfl⟩

def pivots (b : Basis) : List Pivot := b.map (fun w => ⟨w,⟨w.val.log2%11,Nat.mod_lt _ (by decide)⟩⟩)

@[simp] theorem pivot_rows (b : Basis) : pivotBasis (pivots b)=b := by
  induction b with
  | nil => rfl
  | cons w b ih => exact congrArg (List.cons w) ih

def unpackBasis (d packed : ℕ) : Basis := (List.range d).map (digit packed)

@[simp] theorem unpack_length (d packed : ℕ) : (unpackBasis d packed).length=d := by simp [unpackBasis]

def location (k : ℕ) : Code := ⟨k%2048,Nat.mod_lt _ (by decide)⟩
def actionIndex (k : ℕ) := k/2048%32768
def targetIndex (k : ℕ) := k/67108864

def marks : List ℕ → ℕ
  | [] => 1
  | k::ks => 2^(location k).val ||| marks ks

theorem mark_spec (ks : List ℕ) (w : Code) :
    (marks ks).testBit w.val=true ↔ w=0 ∨ ∃ k∈ks, location k=w := by
  induction ks with
  | nil =>
    constructor
    · intro h
      exact Or.inl (Fin.ext (Nat.testBit_one_eq_true_iff_self_eq_zero.mp h))
    · rintro (rfl | ⟨_,hn,_⟩)
      · rfl
      · cases hn
  | cons k ks ih =>
    simp only [marks,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_two_pow,decide_eq_true_eq,ih,List.mem_cons]
    constructor
    · rintro (h | h | ⟨j,hj,he⟩)
      · exact Or.inr ⟨k,Or.inl rfl,Fin.ext (by omega)⟩
      · exact Or.inl h
      · exact Or.inr ⟨j,Or.inr hj,he⟩
    · rintro (h | ⟨j,rfl | hj,hj'⟩)
      · exact Or.inr (Or.inl h)
      · exact Or.inl (by rw [hj'])
      · exact Or.inr (Or.inr ⟨j,hj,hj'⟩)

def fits (atlas : ℕ → PackedActions.Map) (nAtlas : ℕ) (targets : ℕ → Basis) (nTargets : ℕ)
    (members : ℕ) (k : ℕ) : Bool :=
  decide (targetIndex k < nTargets ∧ actionIndex k < nAtlas) &&
    (targets (targetIndex k)).all (fun v => let x := (atlas (actionIndex k)).apply v
      members.testBit x.val || members.testBit (wordXor x (location k)).val)

private theorem fit_sound (atlas : ℕ → PackedActions.Map) (nAtlas : ℕ)
    (hA : ∀ i < nAtlas, ∃ s, Carries (atlas i) s) (targets : ℕ → Basis) (nTargets d : ℕ)
    (hT : ∀ i < nTargets, Module.finrank Bit (decode (targets i))=d)
    (b : Basis) (k : ℕ) (hc : Module.finrank Bit (decode (location k::b))=d)
    (h : fits atlas nAtlas targets nTargets (members b) k=true) :
    ∃ U∈(rowList nTargets targets).map decode, Orbit U (decode (location k::b)) := by
  obtain ⟨hb,hs⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨ht,ha⟩ : targetIndex k < nTargets ∧ actionIndex k < nAtlas := of_decide_eq_true hb
  obtain ⟨s,hm⟩ := hA _ ha
  let t := targets (targetIndex k)
  refine ⟨decode t,List.mem_map.mpr ⟨t,row_mem targets ht,rfl⟩,basisWord s,
    Submodule.eq_of_le_of_finrank_eq ?_ ((rank_move _ _).trans ((hT _ ht).trans hc.symm))⟩
  rw [move_decode]
  apply le_of_basis
  intro x hx
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hx
  have he := List.all_eq_true.mp hs v hv
  simp only [realized hm,Bool.or_eq_true,members_bit] at he
  apply (decode_mem _ _).mpr
  rw [items,Finset.mem_union]
  rcases he with h0 | h1
  · exact Or.inl h0
  · apply Or.inr
    exact Finset.mem_image.mpr ⟨wordXor (symWord s v) (location k),h1,by simp [word_assoc]⟩

def rowOK (atlas : ℕ → PackedActions.Map) (nAtlas : ℕ) (targets : ℕ → Basis) (nTargets : ℕ)
    (b : Basis) (m : ℕ) (ws : List ℕ) : Bool :=
  let p := pivots b
  let mask := eligible p
  pivotRank p && (m == members b) && ((mask &&& marks ws) == mask) &&
    ws.all (fits atlas nAtlas targets nTargets m)

theorem layer_step (d : ℕ) (atlas : ℕ → PackedActions.Map) (nAtlas : ℕ)
    (hA : ∀ i < nAtlas, ∃ s, Carries (atlas i) s)
    (parents targets : ℕ → Basis) (nParents nTargets : ℕ)
    (pdim : ∀ i < nParents, Module.finrank Bit (decode (parents i))=d)
    (tdim : ∀ i < nTargets, Module.finrank Bit (decode (targets i))=d+1)
    (masks : ℕ → ℕ) (wits : ℕ → List ℕ)
    (h : ∀ i < nParents, rowOK atlas nAtlas targets nTargets (parents i) (masks i) (wits i)=true) :
    Step ((rowList nParents parents).map decode) ((rowList nTargets targets).map decode) := by
  intro U hU q hq hg
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hU
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hb
  have iok := List.mem_range.mp hi
  let p := pivots (parents i)
  let w := reduce p (encoded q)
  obtain ⟨hm,he⟩ := Bool.and_eq_true_iff.mp (h i iok)
  obtain ⟨hm,cover⟩ := Bool.and_eq_true_iff.mp hm
  obtain ⟨hpr,hmembers⟩ := Bool.and_eq_true_iff.mp hm
  have hpiv := (Bool.and_eq_true_iff.mp hpr).1
  have ep : pivotBasis p=parents i := pivot_rows _
  have hr : rankCheck (parents i)=true := ep ▸ pivotRank_sound hpr
  have hw : decode (w::parents i)=extend (decode (parents i)) q := by
    change decode (reduce p (encoded q)::parents i)=_
    rw [← ep,reduce_same,decode,vector_encoded]
  have hdim : Module.finrank Bit (decode (w::parents i))=d+1 := by rw [hw,rank_extend _ _ hq,pdim _ iok]
  have hn : w∉items (parents i) := by
    intro hmem
    have hs := extend_inside _ _ ((decode_mem _ _).mpr hmem)
    change Module.finrank Bit (extend (decode (parents i)) (vector w))=d+1 at hdim
    rw [hs,pdim _ iok] at hdim
    omega
  have h0 : w≠0 := by
    intro hz
    apply hn
    apply (decode_mem _ _).mp
    rw [hz,vector_zero]
    exact Submodule.zero_mem _
  have eligible_here : (eligible p).testBit w.val=true := eligible_bit (by rw [ep]; exact hr)
    (by rwa [ep]) (free_reduce p _ hpiv) ((good_iff _).mpr (by rwa [ep,hw]))
  have equality : eligible p &&& marks (wits i) = eligible p := beq_iff_eq.mp cover
  have withWitness := congrArg (fun n : ℕ => n.testBit w.val) equality
  simp only [Nat.testBit_and,eligible_here,Bool.true_and] at withWitness
  obtain ⟨k,hk,heq⟩ := (mark_spec _ _).mp withWitness |>.resolve_left h0
  have hfit := List.all_eq_true.mp he k hk
  rw [beq_iff_eq.mp hmembers] at hfit
  simpa only [heq,hw] using fit_sound atlas nAtlas hA targets nTargets (d+1) tdim (parents i) k (heq ▸ hdim) hfit

end Levine.SpaceCensus.CensusLayers
