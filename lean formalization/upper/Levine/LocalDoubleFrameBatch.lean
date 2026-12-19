import Levine.LocalDoubleFrameSearch

/-! Check all the proposed contractions of an image against the same
roster in a single calculation. Each contraction receives one block of
bits indexed by lifts of the image. -/

namespace Levine.LocalDoubleCut.Contraction.Batch

open Anchor CutSpace QuotientBridge PhysicalCutMasks RankSeven.Ambient
open GraphicMinor LocalDoubleCut.Grid SpaceCensus
open GraphicMinor.Codes (Code vector word)
open private full bit_full union union_bit occurs occurs_bit from Levine.LocalDoubleFullMasks

set_option maxHeartbeats 550000

variable {q d k n : ℕ} {i j : Point → Fin n} {ss : List Label} {x : Code d}

private def stack {α : Type} (d : ℕ) (f : α → ℕ) : List α → ℕ
  | [] => 0
  | t :: ts => (f t &&& full d) ||| (stack d f ts <<< (2^d))

private theorem stack_get {α : Type} (f : α → ℕ) (ts : List α) (x : Code d)
    (a : ℕ) (h : a < ts.length) :
    (stack d f ts).testBit (x.val + 2^d*a) = (f ts[a]).testBit x.val := by
  have small := x.isLt
  induction ts generalizing a with
  | nil => simp at h
  | cons t ts ih =>
    cases a with
    | zero =>
      simp only [stack,Nat.mul_zero,Nat.add_zero,Nat.testBit_or,Nat.testBit_and,bit_full,
        Nat.testBit_shiftLeft, Nat.not_le.mpr small,decide_false,Bool.false_and,
        Bool.and_true,Bool.or_false,List.getElem_cons_zero]
    | succ a =>
      have lt : a < ts.length := Nat.lt_of_succ_lt_succ h
      have eq : x.val + 2^d*(a+1) = x.val + 2^d*a + 2^d := by rw [Nat.mul_succ, Nat.add_assoc]
      rw [stack,eq,Nat.testBit_or,Nat.testBit_and,Nat.testBit_shiftLeft,
          decide_eq_true (Nat.le_add_left _ _),Nat.add_sub_cancel,ih a lt]
      simp [full,Nat.testBit_two_pow_sub_one]

private def intersect (d : ℕ) : ℕ → ℕ → ℕ
  | 0, _ => full d
  | m+1, bits => bits &&& intersect d m (bits >>> (2^d))

private theorem all_blocks (m bits : ℕ) (x : Code d)
    (ok : ∀ a < m, bits.testBit (x.val + 2^d*a) = true) :
    (intersect d m bits).testBit x.val = true := by
  induction m generalizing bits with
  | zero => exact bit_full x
  | succ m ih =>
    have first := ok 0 (Nat.zero_lt_succ _)
    simp only [Nat.mul_zero,Nat.add_zero] at first
    rw [intersect,Nat.testBit_and,first,Bool.true_and]
    apply ih
    intro a ha
    rw [Nat.testBit_shiftRight]
    have next := ok (a+1) (Nat.succ_lt_succ ha)
    rw [Nat.mul_succ,←Nat.add_assoc] at next
    rw [Nat.add_comm]
    exact next

private def excluded (ts : List (Frame q d)) (m : ℕ) :=
  union (fun s : Code 4 =>
    if m.testBit s.val then 0 else stack d (fun t => occurs t.table s) ts) (List.finRange 16)

private def allowed (ts : List (Frame q d)) (m : ℕ) :=
  (2^(2^d*ts.length)-1) ^^^ excluded ts m

def keep (ts : List (Frame q d)) :=
  intersect d ts.length (union (allowed ts) Full.Roster.masks)

private theorem within (x : Code d) {a len : ℕ} (ha : a < len) :
    x.val + 2^d*a < 2^d*len := by
  have bound : 2^d * (a+1) ≤ 2^d * len := Nat.mul_le_mul_left _ ha
  rw [Nat.mul_succ] at bound
  rw [Nat.add_comm]
  exact Nat.lt_of_lt_of_le (Nat.add_lt_add_left x.isLt _) bound

private theorem allowed_bit {ts : List (Frame q d)} (a : ℕ) (ha : a < ts.length) (m : ℕ)
    (hit : ∀ e, m.testBit (ts[a].table.column x e).val = true) :
    (allowed ts m).testBit (x.val + 2^d*a) = true := by
  rw [allowed,Nat.testBit_xor,Nat.testBit_two_pow_sub_one,decide_eq_true (within x ha)]
  suffices miss : (excluded ts m).testBit (x.val + 2^d*a) ≠ true by
    rw [Bool.eq_false_iff.mpr miss]; rfl
  intro bad
  unfold excluded at bad
  obtain ⟨s,_,yes⟩ := (union_bit _ _ _).mp bad
  split at yes
  · simp at yes
  · rename_i absent
    rw [stack_get _ ts x a ha] at yes
    obtain ⟨e,he⟩ := occurs_bit ts[a].table s x yes
    exact absent (he ▸ hit e)

private theorem stacked {ts : List (Frame q d)} (ms : List ℕ)
    (each : ∀ t ∈ ts, ∃ m ∈ ms, ∀ e, m.testBit (t.table.column x e).val = true) :
    (intersect d ts.length (union (allowed ts) ms)).testBit x.val = true := by
  refine all_blocks ts.length (union (allowed ts) ms) x ?_
  intro a ha
  obtain ⟨m,mem,hit⟩ := each ts[a] (List.getElem_mem ha)
  exact (union_bit (allowed ts) ms _).mpr ⟨m,mem,allowed_bit a ha m hit⟩

theorem keep_bit {ts : List (Frame q d)}
    (ok : ts.all (Frame.valid k ss) = true)
    (model : Models (physicalSpace (r:=4) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 4 k))
    (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 4+q) :
    (keep ts).testBit x.val = true := by
  refine stacked (ts:=ts) (x:=x) Full.Roster.masks ?_
  intro t ht
  have test := List.all_eq_true.mp ok t ht
  obtain ⟨m,mem,hit⟩ := graphic (fun b => numbered (t.pivots b)) dim
    (Frame.read test model chart)
  refine ⟨m,mem,fun e => ?_⟩
  simpa only [Codes.word_vector] using hit e

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven LocalDoubleCut.Grid
open PhysicalCutMasks ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse
open GraphicMinor.Codes (Code vector fromNat)
open private used from Levine.ChartWalshCombined
open private force force_eq from Levine.ChartWalshSparse

open private scan scan_sound from Levine.LocalDoubleFull
open Full (gather gather_bit)
open SpaceCensus

def remaining (rot : List (Move (4+4))) (ts : List (Frame q d)) (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := gather d (Bundle.union rot e.scheme prices)
  keep ts ^^^ (keep ts &&& paid)

def test (rot : List (Move (4+4))) (k : ℕ) (ts : List (Frame q d)) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  decide ((4+4)-(FourSubspaces.basis p).length = 4+q) &&
    ts.all (Frame.valid k e.scheme.basis) && e.scheme.valid 4 p &&
    scan (fun a => force (Basic.reduced 4 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (remaining rot ts e w)

theorem resolved {rot : List (Move (4+4))} (ok : Rotates (r:=4) rot)
    (patterns : Patterns 4) (ts : List (Frame q d)) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index)
    (yes : test rot k ts e w guard p = true) : Star.Resolved 4 k w guard p := by
  intro n i j distinct _ chart rank T image
  obtain ⟨inputs,checks⟩ := Bool.and_eq_true_iff.mp yes
  obtain ⟨both,sv⟩ := Bool.and_eq_true_iff.mp inputs
  obtain ⟨size,tv⟩ := Bool.and_eq_true_iff.mp both
  obtain ⟨x,hx⟩ := index_of_valid image sv
  have full := Ambient.covers i j chart rank
  have dim := Star.rank_eq chart rank image
  rw [of_decide_eq_true size] at dim
  have live := keep_bit tv hx chart dim
  let cs := e.indices.filterMap (fun i => w.prices[i]?)
  cases hit : (Bundle.union rot e.scheme cs).testBit (32*x.val+31) with
  | true =>
    obtain ⟨c,hc,h⟩ := used rot e.scheme cs _ hit
    obtain ⟨a,_,mem⟩ := List.mem_filterMap.mp hc
    exact Or.inl ⟨c,List.mem_of_getElem? mem,nonnegative ok full image sv x hx c h⟩
  | false =>
    refine Or.inr ⟨e.address x.val,maskAt 4 e.scheme x,
      maskAt_iff patterns full image sv x hx,?_⟩
    have bit : (remaining rot ts e w).testBit x.val = true := by
      rw [remaining,Nat.testBit_xor,Nat.testBit_and,gather_bit,live]
      change (true ^^ (true && (Bundle.union rot e.scheme cs).testBit (32*x.val+31))) = true
      rw [hit]
      rfl
    have checked := scan_sound _ _ _ _ checks x.val x.isLt bit
    simpa only [Nat.zero_add,force_eq,Basic.reduced_eq patterns,
      show fromNat d x.val = x from Fin.ext (Nat.mod_eq_of_lt x.isLt)] using checked

end Levine.LocalDoubleCut.Contraction.Batch
