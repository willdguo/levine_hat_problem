import Levine.PhysicalLayoutSpan
import Levine.PhysicalCutMaskBatch
import Levine.RankThreeLayoutFast
import Levine.LayoutClosure

/-! A chart of dimension at most eleven admits an exhaustive search by
vertex stars. At a leaf the span is the exact cut space in the original
graph. The stars are retained separately for tests that depend on the
ordering of the endpoints. -/
namespace Levine.MiddleLayoutCoverage

open Anchor CutSpace FiniteGame QuotientBridge PhysicalCutMasks SpaceCensus PhysicalChartRanks
open GraphicMinor.Codes (Code vector word)
open RankSeven.Ambient (packed tail join)
open private stars_actual from Levine.PhysicalCutMaskStars
open private high_allowed from Levine.PhysicalMaskRanks
open private countBytes tally countBytes_spec from Levine.RankThreeLayoutFast

def fullProjection (r m : ℕ) :=
  (List.finRange (2^r)).all fun z => ((m >>> (16*z.val)) % 65536) != 0

private theorem tail_word {r : ℕ} (x : Code (r+4)) :
    (word (tail (vector x))).val = x.val / 16 := by
  let z : Code r := ⟨x.val/16, by
    apply (Nat.div_lt_iff_lt_mul (by decide : 0 < 16)).mpr
    simpa only [pow_add] using x.isLt⟩
  have reads : vector z = tail (vector x) := by
    funext j
    change (if (x.val/16).testBit j.val then (1 : Bit) else 0) =
      (if x.val.testBit (4+j.val) then 1 else 0)
    rw [show x.val/16=x.val >>> 4 by rw [Nat.shiftRight_eq_div_pow], Nat.testBit_shiftRight]
  exact congrArg Fin.val (reads ▸ GraphicMinor.Codes.word_vector z)

private theorem block {r m : ℕ} (x : Code (r+4)) (active : m.testBit x.val = true) :
    (m >>> (16*(x.val/16))) % 65536 ≠ 0 := by
  intro h
  have b := congrArg (fun z : ℕ => z.testBit (x.val%16)) h
  change ((m >>> (16*(x.val/16))) % 2^16).testBit (x.val%16) = _ at b
  rw [Nat.testBit_mod_two_pow, decide_eq_true (Nat.mod_lt _ (by decide : 0 < 16)),
    Bool.true_and, Nat.testBit_shiftRight] at b
  rw [show 16*(x.val/16)+x.val%16=x.val by omega, active] at b
  simp at b

theorem projects {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r) :
    fullProjection r m = true := by
  apply List.all_eq_true.mpr
  intro z _
  let T := RankSeven.Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  have target : join 0 (vector z) ∈ T ⊔ LinearMap.range (RankSeven.Ambient.formal r) := by
    rw [show T ⊔ _ = ⊤ from RankSeven.Ambient.covers i j image rank]
    trivial
  obtain ⟨u,hu,_,⟨a,rfl⟩,eq⟩ := Submodule.mem_sup.mp target
  have t := congrArg (tail (r:=r)) eq
  change tail u + tail (join a 0) = tail (join 0 (vector z)) at t
  rw [RankSeven.Ambient.tail_join,add_zero,RankSeven.Ambient.tail_join] at t
  let x := word u
  have hx : vector x = u := GraphicMinor.Codes.vector_word _
  have active := (rep x).mpr (hx.symm ▸ hu)
  have coord : x.val/16 = z.val := by rw [←tail_word,hx,t,GraphicMinor.Codes.word_vector]
  exact bne_iff_ne.mpr (coord ▸ block x active)

def card (r m : ℕ) := countBytes (2^(r+1)) m

private theorem card_members (r m : ℕ) : Fintype.card (Members r m) = card r m := by
  rw [card,countBytes_spec,show 8*2^(r+1)=2^(r+4) by
    rw [show r+4=(r+1)+3 by omega,pow_add (2:ℕ) (r+1) 3]
    exact Nat.mul_comm ..]
  unfold tally
  rw [←List.map_coe_finRange (2^(r+4)),List.filter_map,List.length_map]
  rw [Fintype.card_subtype, ←List.toFinset_card_of_nodup ((List.nodup_finRange _).filter _),
    List.toFinset_filter,List.toFinset_finRange]
  apply congrArg Finset.card
  ext x
  simp

private theorem allowed {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (distinct : ∀ v, i v ≠ j v) (odd : ArchivePhysical.IsOdd i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r) (lower : ℕ)
    (enough : (lower : ℤ) ≤ mass (decode (Archive.basis r k)))
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) :
    PhysicalMaskRanks.allowed r lower (card r m).log2 = true := by
  classical
  have c := Fintype.card_congr (cuts rep image rank)
  rw [card_members,Module.card_eq_pow_finrank (K:=Bit),show Fintype.card Bit=2 by decide] at c
  rw [c,Nat.log2_two_pow]
  exact high_allowed i j distinct odd image rank lower enough f high

def partition {r : ℕ} (field : Cells r → ℕ) (slots : ℕ → List ℕ) :=
  (List.finRange (2^(r+4))).all fun x => (List.range 15).all fun v =>
    !(field x).testBit v || ((field x &&& (2^v-1)) != 0) || (slots v).contains (field x)

def accept {r : ℕ} (full : Option (Cells r)) (lower : ℕ) (paid : ℕ → Bool)
    (signed : List ℕ → Bool) (m : ℕ) (s : List ℕ) :=
  !fullProjection r m || full.any (fun x => m.testBit x.val) ||
    !PhysicalMaskRanks.allowed r lower (card r m).log2 || paid m || signed s

theorem chart {r k : ℕ} (narrow : r+4 ≤ 11)
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (word : Cells r → ℕ) (index : ℕ → Cells r)
    (read : ∀ x, GradientMask.signBits (word x) = packed r k (vector x))
    (small : ∀ x, word x < 2^15) (inverse : ∀ x, index (word x) = x)
    (slots : ℕ → List ℕ) (covers : partition word slots = true)
    (full : Option (Cells r)) (allEdges : ∀ x, full = some x → word x = 32767)
    (lower : ℕ) (enough : (lower : ℤ) ≤ mass (decode (Archive.basis r k)))
    (paid : ℕ → Bool) (signed : List ℕ → Bool)
    (unsignedProof : ∀ m, paid m = true → ∀ {n : ℕ} {i j : Point → Fin n},
      Represents r k m i j → LinearMap.range (projected i j) = decode (Archive.basis r k) →
      ∀ f : Word n → Four →ₗ[Bit] Bit, ¬GraphRelabel.High i j f)
    (signedProof : ∀ s, signed s = true → ∀ {n : ℕ} {i j : Point → Fin n},
      LowStarChart.Pattern i j s → LinearMap.range (projected i j) = decode (Archive.basis r k) →
      ∀ f : Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f →
      VisibleCensus.Listed i j)
    (table : ℕ) (safe : LayoutClosure.Sound ((List.finRange (2^(r+4))).map word) table)
    (searched : PhysicalPrefixSearch.visit slots (LayoutClosure.halt table)
      (fun s => accept full lower paid signed (PhysicalLayoutSpan.cutMask narrow (s.map index)) s)
      30 0 0 15 0 [] = true) : Checked (Archive.basis r k) := by
  intro n i j distinct odd image f high
  obtain ⟨_,m,_,rep⟩ := actual i j (direct r) (direct_columns r) image rank
  let words := (List.finRange (2^(r+4))).map word
  have tags (a : Fin n) : ∃ t ∈ words, ∀ v : Fin 15, t.testBit v.val =
      (decide (a = i (numbered v)) != decide (a = j (numbered v))) := by
    obtain ⟨t,ht,correct⟩ := stars_actual rep image rank word read a
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp ht
    exact ⟨word x,List.mem_map_of_mem (List.mem_finRange x),correct⟩
  have inBucket (t : ℕ) (ht : t∈words) (v : ℕ) (hv : v<15)
      (hit : t.testBit v=true) (floor : t &&& (2^v-1)=0) : t∈slots v := by
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ht
    have yes := List.all_eq_true.mp (List.all_eq_true.mp covers x hx) v (List.mem_range.mpr hv)
    simpa [hit,floor] using yes
  obtain ⟨s,yes,members,⟨pattern⟩⟩ := LayoutClosure.physical i j distinct words
    (fun t ht => by obtain ⟨x,_,rfl⟩ := List.mem_map.mp ht; exact small x) tags slots inBucket table safe _ searched
  have back : (s.map index).map word = s := by
    rw [List.map_map]
    calc _ = s.map id := List.map_congr_left (fun t ht => by
           obtain ⟨x,_,rfl⟩ := List.mem_map.mp (members t ht)
           exact congrArg word (inverse x))
         _ = s := List.map_id s
  have represented := PhysicalLayoutSpan.represents narrow (s.map index) word read (back.symm ▸ pattern) rank
  simp only [accept,Bool.or_eq_true,Bool.not_eq_true'] at yes
  rcases yes with (((proj | bi) | dim) | charge) | leaf
  · have h := proj.symm.trans (projects represented image rank)
    contradiction
  · obtain ⟨x,hx,active⟩ := (Option.any_eq_true _ _).mp bi
    exact (RankThreePhysical.no_full represented odd x active ((read x).symm.trans (congrArg _ (allEdges x hx)))).elim
  · have h := dim.symm.trans (allowed represented distinct odd image rank lower enough f high)
    contradiction
  · exact (unsignedProof _ charge represented image f high).elim
  · exact signedProof s leaf pattern image f high

end Levine.MiddleLayoutCoverage
