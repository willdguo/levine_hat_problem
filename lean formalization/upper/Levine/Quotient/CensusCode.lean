import Levine.Quotient.Census
import Levine.Quotient.RankOne

/-! Executable finite checks for the quotient-space census. A list of
eleven-bit vectors denotes its linear span. The extension check ranges over
all 2048 vectors for each stored basis. -/

namespace Levine.SpaceCensus

open Anchor Quotient QuotientBridge QuotientRankOne QuotientSymmetry Finset
open scoped BigOperators Classical

abbrev Code := Fin 2048
abbrev Basis := List Code
abbrev Generator := Fin 4

def vector (w : Code) : Q := unpack w.val
def wordXor (a b : Code) : Code := ⟨a.val ^^^ b.val, Nat.xor_lt_two_pow (n:=11) a.isLt b.isLt⟩

private theorem encoded_lt {n : ℕ} (q : Cube n) : encode q < 2^n := by
  induction n with
  | zero => simp [encode]
  | succ n ih =>
    have h := encode_cons (q 0) (Fin.tail q)
    rw [Fin.cons_self_tail] at h
    rw [h,pow_succ]
    specialize ih (Fin.tail q)
    split <;> omega

def encoded (q : Q) : Code := ⟨encode q, encoded_lt q⟩

theorem vector_encoded (q : Q) : vector (encoded q) = q := by
  funext j
  simp only [vector,unpack,encoded,encode_testBit]
  exact (by decide : ∀ b : Bit, (if decide (b≠0) then (1:Bit) else 0) = b) _

theorem encoded_vector (w : Code) : encoded (vector w) = w := by
  apply Fin.ext
  apply Nat.eq_of_testBit_eq
  intro j
  by_cases h : j<11
  · have H := encode_testBit (vector w) ⟨j,h⟩
    change (encode (vector w)).testBit j = w.val.testBit j
    rw [H]
    simp only [vector,unpack]
    exact (by decide : ∀ b : Bool, decide ((if b then (1:Bit) else 0)≠0)=b) _
  · have hlt : 2048 ≤ 2^j := Nat.pow_le_pow_right (n:=2) (by decide) (by omega : 11≤j)
    rw [Nat.testBit_lt_two_pow ((encoded (vector w)).isLt.trans_le hlt),Nat.testBit_lt_two_pow (w.isLt.trans_le hlt)]

def wordEquiv : Code ≃ Q := ⟨vector,encoded,encoded_vector,vector_encoded⟩

theorem vector_zero : vector 0 = 0 := by funext j; simp [vector,unpack]
theorem vector_xor (a b : Code) : vector (wordXor a b) = vector a + vector b := by
  funext j
  simp only [vector,wordXor,unpack,Nat.testBit_xor,Pi.add_apply]
  cases a.val.testBit j.val <;> cases b.val.testBit j.val <;> decide

theorem leader_vector (w : Code) : leader (vector w) = (leaderNat w.val : ℤ) := by
  have h : encode (vector w) = w.val := congrArg Fin.val (encoded_vector w)
  unfold Quotient.leader
  rw [h]

def items : Basis → Finset Code
  | [] => {0}
  | a::b => items b ∪ (items b).image (fun w => wordXor w a)

def decode : Basis → Space
  | [] => ⊥
  | a::b => extend (decode b) (vector a)

theorem decode_mem (b : Basis) (w : Code) : vector w ∈ decode b ↔ w∈items b := by
  induction b generalizing w with
  | nil =>
    simp only [decode,items,Submodule.mem_bot,mem_singleton]
    rw [← vector_zero]
    exact wordEquiv.injective.eq_iff
  | cons a b ih =>
    rw [decode,mem_extend,items,mem_union]
    simp only [mem_image]
    constructor
    · rintro (h | ⟨q,hq,he⟩)
      · exact Or.inl ((ih w).mp h)
      · have hq' : encoded q ∈ items b := (ih _).mp (by simpa only [vector_encoded] using hq)
        refine Or.inr ⟨encoded q,hq',wordEquiv.injective ?_⟩
        change vector (wordXor (encoded q) a) = vector w
        rw [vector_xor,vector_encoded,he]
    · rintro (h | ⟨s,hs,rfl⟩)
      · exact Or.inl ((ih w).mpr h)
      · exact Or.inr ⟨vector s,(ih s).mpr hs,vector_xor _ _⟩

def cost (b : Basis) : ℕ := ∑ w ∈ items b, leaderNat w.val
def good (b : Basis) : Bool := decide (2*cost b < 7*(items b).card)

private def membersEquiv (b : Basis) : {w : Code // w∈items b} ≃ decode b where
  toFun w := ⟨vector w.val,(decode_mem b w.val).mpr w.2⟩
  invFun q := ⟨encoded q.val,(decode_mem b _).mp (by rw [vector_encoded]; exact q.2)⟩
  left_inv w := Subtype.ext (encoded_vector w.val)
  right_inv q := Subtype.ext (vector_encoded q.val)

theorem good_iff (b : Basis) : good b = true ↔ Admissible (decode b) := by
  have hsum : mass (decode b) = ↑(cost b) := by
    rw [mass,← (membersEquiv b).sum_comp (fun q : decode b => leader q.val)]
    change (∑ q : {w : Code // w∈items b}, leader (vector q.val)) = _
    simp only [leader_vector,cost,Nat.cast_sum]
    exact (Finset.sum_subtype (items b) (fun _ => Iff.rfl) (fun w => (leaderNat w.val : ℤ))).symm
  have hc : Nat.card (decode b) = (items b).card := by
    rw [← Nat.card_congr (membersEquiv b),Nat.card_eq_fintype_card,Fintype.card_coe]
  rw [good,decide_eq_true_eq,Admissible,hsum,hc]
  exact_mod_cast Iff.rfl

def symStep (g : Generator) (w : Code) : Code :=
  ⟨QuotientOrbitData.step g w.val % 2048,Nat.mod_lt _ (by decide)⟩

theorem vector_step (g : Generator) (w : Code) : vector (symStep g w) = action (generator g) (vector w) := by
  change unpack (QuotientOrbitData.step g w.val % 2048) = action (generator g) (unpack w.val)
  rw [step_spec g w.val]
  funext j
  change (if (QuotientOrbitData.step g w.val % 2^11).testBit j.val then (1:Bit) else 0) = _
  rw [Nat.testBit_mod_two_pow,decide_eq_true j.isLt,Bool.true_and]
  rfl

def symWord : List Generator → Code → Code
  | [],w => w
  | g::gs,w => symWord gs (symStep g w)

def basisWord : List Generator → BasisChange
  | [] => LinearEquiv.refl Bit Four
  | g::gs => (basisWord gs).trans (generator g)

theorem vector_word (s : List Generator) (w : Code) :
    vector (symWord s w) = action (basisWord s) (vector w) := by
  induction s generalizing w with
  | nil => exact (action_refl _).symm
  | cons g gs ih =>
    rw [symWord,ih,vector_step,action_comp]; rfl

def sameAfter (s : List Generator) (source target : Basis) : Bool :=
  decide ((items source).image (symWord s) = items target)

theorem sameAfter_sound {s : List Generator} {a b : Basis} (h : sameAfter s a b = true) :
    Orbit (decode a) (decode b) := by
  refine ⟨basisWord s,?_⟩
  have he := of_decide_eq_true h
  ext q
  constructor
  · rintro ⟨u,hu,rfl⟩
    have H : encoded u ∈ items a := (decode_mem a _).mp (by rw [vector_encoded]; exact hu)
    have h' : symWord s (encoded u) ∈ items b := he ▸ mem_image_of_mem (symWord s) H
    simpa only [vector_word,vector_encoded] using (decode_mem b _).mpr h'
  · intro hq
    have H := (decode_mem b (encoded q)).mp (by rw [vector_encoded]; exact hq)
    rw [← he] at H
    obtain ⟨u,hu,he'⟩ := mem_image.mp H
    exact ⟨vector u,(decode_mem a u).mpr hu,(vector_word s u).symm.trans ((congrArg vector he').trans (vector_encoded q))⟩

structure Witness where
  target : ℕ
  moves : List Generator

def checkChild (targets : List Basis) (child : Basis) (wit : Witness) : Bool :=
  match targets[wit.target]? with
  | none => false
  | some b => sameAfter wit.moves b child

theorem checkChild_sound {targets : List Basis} {child : Basis} {wit : Witness}
    (h : checkChild targets child wit=true) : ∃ V∈targets.map decode, Orbit V (decode child) := by
  cases he : targets[wit.target]? with
  | none => simp [checkChild,he] at h
  | some b =>
    exact ⟨decode b,List.mem_map.mpr ⟨b,List.mem_of_getElem? he,rfl⟩,
      sameAfter_sound (by simpa [checkChild,he] using h)⟩

def checkLayer (old next : List Basis) (wit : Basis → Code → Witness) : Bool :=
  old.all fun b => (List.finRange 2048).all fun w =>
    decide (w∈items b) || !good (w::b) || checkChild next (w::b) (wit b w)

theorem checked_step {old next : List Basis} {wit : Basis → Code → Witness}
    (h : checkLayer old next wit = true) : Step (old.map decode) (next.map decode) := by
  rintro _ hbold q hq ha
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hbold
  let w := encoded q
  have hw : vector w=q := vector_encoded q
  have hn : w∉items b := fun h => hq (hw ▸ (decode_mem b w).mpr h)
  have hg : good (w::b) = true := (good_iff _).mpr (by simpa only [decode,hw] using ha)
  have h' := List.all_eq_true.mp (List.all_eq_true.mp h b hb) w (List.mem_finRange _)
  have hchild : checkChild next (w::b) (wit b w) = true := by simpa only [hn,decide_false,hg,Bool.not_true,Bool.false_or] using h'
  simpa only [decode,hw] using checkChild_sound hchild

/-- This executable alternative stores every qualifying extension. Standard
orbit witnesses can replace a layer with a smaller list via `checkLayer`. -/
def nextAll (old : List Basis) : List Basis :=
  old.flatMap fun b => ((List.finRange 2048).filter fun w => decide (w∉items b) && good (w::b)).map (·::b)

theorem nextAll_step (old : List Basis) : Step (old.map decode) ((nextAll old).map decode) := by
  rintro _ hbold q hq ha
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hbold
  let w := encoded q
  have hw : vector w=q := vector_encoded q
  have hn : w∉items b := fun h => hq (hw ▸ (decode_mem b w).mpr h)
  have hg : good (w::b) = true := (good_iff _).mpr (by simpa only [decode,hw] using ha)
  refine ⟨decode (w::b),List.mem_map.mpr ⟨_,List.mem_flatMap.mpr ⟨b,hb,List.mem_map.mpr ⟨w,?_,rfl⟩⟩,rfl⟩,?_⟩
  · exact List.mem_filter.mpr ⟨List.mem_finRange _,by simp [hn,hg]⟩
  · simpa only [decode,hw] using orbit_refl (extend (decode b) q)

def allLayers : ℕ → List Basis
  | 0 => [[]]
  | d+1 => nextAll (allLayers d)

theorem allLayers_cover (d : ℕ) : Covers d ((allLayers d).map decode) := by
  induction d with
  | zero => exact base_cover
  | succ d ih => exact layer_sound ih (nextAll_step _)

end Levine.SpaceCensus
