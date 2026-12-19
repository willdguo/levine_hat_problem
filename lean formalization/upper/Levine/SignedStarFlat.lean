import Levine.SignedStarPairs
import Levine.BookPairPacketTree

/-! Many layouts of one chart use the same cut profiles. A shared book
gives each used profile a short index, a cut label and a uniform cap.
We check this dictionary against the supplied profile bank once.

For a given layout we translate just the selected cut tables. On each
remaining cut the cap is an upper bound at every orientation, including
the one that a full translation would choose. The conclusion uses the
original paired checker, including its tests of all exceptional prices. -/

namespace Levine.SignedStarTerminal
open LowSigned LowUnsigned GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open RankThreeLowModel
open private mirror paidPairs from Levine.RankThreeSparsePairs
open private rotated force force_eq translate translate_eq sumPairs sumPairs_eq from Levine.RankThreeSparseFast
open private balanced_value from Levine.LowSignedUniformArithmetic

set_option exponentiation.threshold 4096
set_option maxRecDepth 65536
set_option maxHeartbeats 1400000

namespace Flat
abbrev Ticket := ℕ × ℕ

structure Book where
  count : ℕ
  headers : ℕ
  lanes : BookPair.PriceSearch.PacketTree

/-- Each header encodes a source tag, a cut label, a cap and the number
of planes. Each plane has one bit at each of the 1,024 orientations. -/
def Book.header (b : Book) (i : ℕ) := b.headers >>> (38*i)
def Book.tag (b : Book) (i : ℕ) := b.header i % 65536
def Book.cut (b : Book) (i : ℕ) := (b.header i >>> 16) % 32768
def Book.cap (b : Book) (i : ℕ) := (b.header i >>> 31) % 16
def Book.table (b : Book) (i : ℕ) :=
  let n := (b.header i >>> 35) % 8
  let packed := b.lanes.get i
  (List.range n).map fun j => (packed >>> (1024*j)) % (2^1024)

def active (mask : ℕ) (p : Ticket) := mask.testBit p.2
def cost (b : Book) (mask : ℕ) (p : Ticket) := if active mask p then 0 else b.cap p.1

def exact (b : Book) (L : Layout) (p : Ticket) :=
  force (GradientSyndrome.key (L.negAt p.2)).val fun x =>
    force p.1 fun c => (b.table c).map (fun y => translate x y 11)

def budget (L : Layout) (b : Book) (mask exception : ℕ) (half : List Ticket) :=
  let cap := 2*(half.map (cost b mask)).sum
  let goal := 6*2^L.count
  let exact := 0 :: sumPairs L.count ((half.filter (active mask)).map (exact b L))
  decide (cap ≤ goal) &&
    (((below exact (goal-cap+1) ||| exception) &&& nativeMask) == nativeMask)

def run (r : Row) (b : Book) (mask : ℕ) :=
  let tags := r.tags.toList
  let xs := tags.zipIdx
  let half := xs.take (xs.length/2)
  let labels := tags.map b.cut
  ((labels == (cuts r.stars).toList && tags.all (fun i => decide (i < b.count))) &&
    (xs == half ++ half.reverse.map (mirror r.layout))) &&
    budget r.layout b mask r.exception half

end Flat
def Data.flatCheck (d : Data) (b : Flat.Book) (prices : ℕ → MatrixProfile) (mask : ℕ) :=
  shapeOK d.row.layout d.row.stars &&
  Flat.run d.row b mask &&
  d.row.special.all (fun v => (prices v.2).raw.fits d.row.layout v.1) &&
  d.row.terminal.all (fun z => decide ((d.row.number, z.val) ∈ d.links)) &&
  d.targets.all fun p => decide (RawPhysical.target p.2.val = ⟨p.1.val, d.row.stars⟩)
namespace Flat

def Book.profile (b : Book) (source : ℕ → Profile) (i : ℕ) := source (b.tag i)

/-- The source profile supplies the proof. The book proposes a cheaper
representation of the same table and a bound for unselected words. -/
def Book.valid (b : Book) (source : ℕ → Profile) : Bool :=
  (List.range b.count).all fun i =>
    let p := b.profile source i
    (p.cut == b.cut i) && (p.table == b.table i) &&
    ((below p.table (b.cap i+1) &&& nativeMask) == nativeMask)

variable {b : Book} {source : ℕ → Profile}

private theorem entry (ok : b.valid source = true) {i : ℕ} (h : i < b.count) :
    ((b.profile source i).cut = b.cut i ∧ (b.profile source i).table = b.table i) ∧
    (below (b.profile source i).table (b.cap i+1) &&& nativeMask) = nativeMask := by
  simpa only [Bool.and_eq_true, beq_iff_eq] using
    List.all_eq_true.mp ok i (List.mem_range.mpr h)

private theorem one (ok : b.valid source = true) (L : Layout)
    {p : Ticket} (hp : p.1 < b.count) (z : Fin 1024) :
    value (rotated L (b.profile source) p) (code z) ≤ b.cap p.1 := by
  let s := GradientSyndrome.key (L.negAt p.2)
  let a := xorIndex z s
  have bit := congrArg (fun n : ℕ => n.testBit a.val) (entry ok hp).2
  have inside : nativeMask.testBit a.val = true :=
    (Nat.testBit_two_pow_sub_one 1024 a.val).trans (decide_eq_true a.isLt)
  simp only [Nat.testBit_and, inside, Bool.and_true] at bit
  have price := (below_spec _ _ (code a)).mp bit
  have eq : rotated L (b.profile source) p =
      (b.profile source p.1).table.map (shift (code s)) := by
    simp only [rotated, force_eq]
    apply congrArg (fun f => List.map f (b.profile source p.1).table)
    funext m
    exact translate_eq (code s) m 11
  rw [eq, value_shift]
  exact Nat.le_of_lt_succ price

private theorem bound (ok : b.valid source = true) (L : Layout) (mask : ℕ)
    (xs : List Ticket) (tags : ∀ p ∈ xs, p.1 < b.count) (z : Fin 1024) :
    value (paidPairs L (b.profile source) xs) (code z) ≤
    value (0 :: sumPairs L.count ((xs.filter (active mask)).map (exact b L))) (code z) +
      2*(xs.map (cost b mask)).sum := by
  let f := fun p => value (rotated L (b.profile source) p) (code z)
  let g := fun p => value (exact b L p) (code z)
  have aux : (xs.map f).sum ≤ ((xs.filter (active mask)).map g).sum +
      (xs.map (cost b mask)).sum := by
    induction xs with
    | nil => simp
    | cons p tail ih =>
      have hp := tags p List.mem_cons_self
      specialize ih (fun x hx => tags x (List.mem_cons_of_mem _ hx))
      cases pick : active mask p with
      | false =>
        have price : f p ≤ b.cap p.1 := one ok L hp z
        simp only [List.filter_cons, pick, Bool.false_eq_true, if_false,
          List.map_cons, List.sum_cons, cost]
        omega
      | true =>
        have same : f p = g p := by
          simp only [f, g, rotated, exact, force_eq, (entry ok hp).1.2]
        simp only [List.filter_cons, pick, if_true, List.map_cons, List.sum_cons, cost]
        omega
  simp only [paidPairs, value, sumPairs_eq, balanced_value, List.map_map, Function.comp_def,
    Nat.zero_testBit, bitVal, Nat.zero_add]
  dsimp only [f,g] at aux
  omega

private theorem paid (ok : b.valid source = true) (L : Layout) (mask exception : ℕ)
    (xs : List Ticket) (tags : ∀ p ∈ xs, p.1 < b.count)
    (pass : budget L b mask exception xs = true) :
    (((below (paidPairs L (b.profile source) xs) (6*2^L.count+1) ||| exception) &&&
      nativeMask) == nativeMask) = true := by
  simp only [budget, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at pass
  obtain ⟨cap,paid⟩ := pass
  apply beq_iff_eq.mpr
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_and]
  by_cases h : i < 1024
  · have nz : nativeMask.testBit i = true :=
      (Nat.testBit_two_pow_sub_one 1024 i).trans (decide_eq_true h)
    have bit := congrArg (fun m : ℕ => m.testBit i) paid
    simp only [Nat.testBit_and, nz, Bool.and_true, Nat.testBit_or, Bool.or_eq_true] at bit ⊢
    rcases bit with yes | yes
    · left
      let z : Fin 1024 := ⟨i,h⟩
      apply (below_spec _ _ (code z)).mpr
      have enough := (below_spec _ _ (code z)).mp yes
      have le := bound ok L mask xs tags z
      omega
    · exact Or.inr yes
  · have off : nativeMask.testBit i = false :=
      (Nat.testBit_two_pow_sub_one 1024 i).trans (decide_eq_false h)
    simp [off]

theorem accepted (ok : b.valid source = true) (r : Row) (mask : ℕ)
    (pass : run r b mask = true) : paired r (b.profile source) = true := by
  simp only [run, paired, Bool.and_eq_true] at pass ⊢
  obtain ⟨⟨⟨labels,small⟩,pairs⟩,done⟩ := pass
  have tags (i : ℕ) (hi : i ∈ r.tags.toList) : i < b.count :=
    of_decide_eq_true (List.all_eq_true.mp small i hi)
  have eq : (r.tags.toList.map fun i => (b.profile source i).cut) =
      r.tags.toList.map b.cut :=
    List.map_congr_left (fun i hi => (entry ok (tags i hi)).1.1)
  rw [eq]
  refine ⟨⟨⟨labels, ?_⟩, pairs⟩, paid ok _ _ _ _ ?_ done⟩
  · apply List.all_eq_true.mpr
    intro c hc
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hc
    exact decide_eq_true (Nat.mod_lt _ (show 0 < 32768 by decide))
  · intro p hp
    have all := List.mem_of_mem_take hp
    have hm := List.mem_map_of_mem (f := Prod.fst) all
    rw [List.zipIdx_map_fst] at hm
    exact tags _ hm

end Flat

theorem Data.flat {d : Data} {b : Flat.Book} {source : ℕ → Profile} {prices : ℕ → MatrixProfile}
    (valid : b.valid source = true) (mask : ℕ)
    (ok : d.flatCheck b prices mask = true) :
    d.check (b.profile source) prices = true := by
  apply Data.checked
  simp only [Data.flatCheck, Data.pairedCheck, Bool.and_eq_true] at ok ⊢
  obtain ⟨⟨⟨⟨shape, run⟩, special⟩, ends⟩, targets⟩ := ok
  exact ⟨⟨⟨⟨shape, Flat.accepted valid _ _ run⟩, special⟩, ends⟩, targets⟩


end Levine.SignedStarTerminal
