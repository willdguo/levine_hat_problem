import Levine.RankThreeLayoutSearch

/-! The search carries the current cut-space mask through every star
insertion. Its population count is evaluated eight bits at a time. -/
namespace Levine.RankThreePhysical

open Anchor CutSpace LowStarSearch SpaceCensus
open GraphicMinor.Codes (Code)
open private widen from Levine.PhysicalLayoutSpan

private def tally (w n : ℕ) := ((List.range n).filter fun a => w.testBit a).length

private def byte (w : ℕ) := (0x8776766576656554766565546554544376656554655454436554544354434332766565546554544365545443544343326554544354434332544343324332322176656554655454436554544354434332655454435443433254434332433232216554544354434332544343324332322154434332433232214332322132212110 >>> (4*(w%256))) % 16

private theorem byte_table : ∀ b : Fin 256, byte b.val = tally b.val 8 := by decide +kernel

private theorem tally_byte (w : ℕ) : byte w = tally w 8 := by
  have eq := byte_table ⟨w%256, Nat.mod_lt _ (by decide)⟩
  have same : ((List.range 8).filter fun a => (w%256).testBit a) =
      (List.range 8).filter (fun a => w.testBit a) := by
    apply List.filter_congr
    intro a ha
    change (w%2^8).testBit a = _
    rw [Nat.testBit_mod_two_pow, decide_eq_true (List.mem_range.mp ha), Bool.true_and]
  simpa only [byte, Nat.mod_mod, tally, same] using eq

private theorem tally_add (w n m : ℕ) : tally w (n+m) =
    tally w n + tally (w >>> n) m := by
  simp only [tally, List.range_add, List.filter_append, List.length_append, List.filter_map,
    List.length_map, Function.comp_def, Nat.testBit_shiftRight]

private def countBytes : ℕ → ℕ → ℕ
  | 0, _ => 0
  | n+1, w => byte w + countBytes n (w >>> 8)

private theorem countBytes_spec (n w : ℕ) : countBytes n w = tally w (8*n) := by
  induction n generalizing w with
  | zero => simp [countBytes, tally]
  | succ n ih => rw [countBytes, tally_byte, ih, show 8*(n+1)=8+8*n by omega, tally_add]

theorem size_bytes (m : ℕ) : countBytes 16 m = size m := by
  rw [countBytes_spec]
  unfold tally size
  rw [show 8*16=128 by decide, ← List.map_coe_finRange 128, List.filter_map, List.length_map]
  rfl

/-- Pairs in a bucket supply both the fifteen-bit star and its location
in the seven-dimensional chart. -/
abbrev Entry := ℕ × Code 7

def extend (v : Code 7) (m : ℕ) := m ||| Packed.shift (widen (by decide) v) m

def descend (slots : ℕ → List Entry) (leaf : ℕ → List ℕ → Bool) :
    ℕ → ℕ → ℕ → ℕ → ℕ → List ℕ → ℕ → Bool
  | 0, _, _, _, _, s, mask => leaf mask s
  | n+1, once, closed, last, lower, s, mask =>
    if closed=32767 then leaf mask s else
      let v := pivot closed
      decide (v<15) && !closed.testBit v && decide ((closed &&& (2^v-1))=2^v-1) &&
        (slots v).all fun a =>
          if (a.1 &&& closed)==0 && (v != last || decide (lower≤a.1)) then
            descend slots leaf n (once ^^^ a.1) (closed ||| (once &&& a.1)) v a.1 (a.1::s) (extend a.2 mask)
          else true

private theorem all_agree {α : Type*} (xs : List α) (p q : α → Bool)
    (h : ∀ a ∈ xs, p a = q a) : xs.all p = xs.all q := by
  induction xs with
  | nil => rfl
  | cons a s ih =>
    simp only [List.all_cons]
    rw [h a List.mem_cons_self, ih (fun t ht => h t (List.mem_cons_of_mem _ ht))]

theorem descend_eq (slots : ℕ → List Entry) (index : ℕ → Code 7)
    (reads : ∀ v a, a∈slots v → a.2 = index a.1) (leaf : ℕ → List ℕ → Bool)
    (n once closed last lower : ℕ) (s : List ℕ) :
    descend slots leaf n once closed last lower s (cutMask (s.map index)) =
      PhysicalPrefixSearch.visit (fun v => (slots v).map Prod.fst) (fun _ _ _ => false)
        (fun t => leaf (cutMask (t.map index)) t) n once closed last lower s := by
  induction n generalizing once closed last lower s with
  | zero => rfl
  | succ n ih =>
    simp only [descend, PhysicalPrefixSearch.visit, Bool.false_eq_true, if_false, List.all_map]
    split
    · rfl
    · congr 1
      apply all_agree
      intro a ha
      dsimp only [Function.comp_apply]
      by_cases active : ((a.1 &&& closed)==0 && (pivot closed != last || decide (lower≤a.1))) = true
      · simp only [active, if_true, reads _ a ha]
        exact ih _ _ _ _ _
      · simp [active]

def fastLeaf (full : Option (Code 7)) (lower : ℕ) (paid : ℕ → Bool) (signed : List ℕ → Bool)
    (m : ℕ) (s : List ℕ) :=
  !fullProjection m || full.any (fun x => m.testBit x.val) ||
    !PhysicalMaskRanks.allowed 3 lower (countBytes 16 m).log2 || paid m || signed s

theorem covers_of_descend (slots : ℕ → List Entry) (index : ℕ → Code 7)
    (reads : ∀ v a, a ∈ slots v → a.2 = index a.1)
    (full : Option (Code 7)) (lower : ℕ) (paid : ℕ → Bool) (signed : List ℕ → Bool)
    (checked : descend slots (fastLeaf full lower paid signed) 30 0 0 15 0 [] 1=true) :
    PhysicalPrefixSearch.visit (fun v => (slots v).map Prod.fst) (fun _ _ _ => false)
      (accepts index full lower paid signed) 30 0 0 15 0 []=true := by
  have eq := descend_eq slots index reads (fastLeaf full lower paid signed) 30 0 0 15 0 []
  simp only [fastLeaf, size_bytes] at eq
  exact eq ▸ checked

end Levine.RankThreePhysical
