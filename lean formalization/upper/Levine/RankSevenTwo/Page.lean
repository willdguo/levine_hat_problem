import Levine.PhysicalMinorPacked
import Levine.RankSevenLiftBatch.Blocks
import Levine.RankSevenLiftBatch.Hybrid
import Levine.RankSevenTwo.Bank

/-! Each image has a table of exceptions and a proposed minor or
remaining mask for each one. The hash function only proposes a slot.
A minor is validated against the physical mask. A retained mask must
match every one of its 2048 bits. -/
namespace Levine.RankSeven.Two
open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks
open PhysicalMinorReceipt ChartWalsh LiftBatch

structure Page where
  positions : CensusTable.Tree (List ℕ)
  bins : ℕ
  seeds : ℕ
  size : ℕ
  entries : CensusTable.Tree ℕ
  remaining : List ℕ

namespace Page

/-- The first direction in a lift is at the end of the prefix list. -/
def index (cs : List ℕ) : List ℕ → ℕ
  | [] => 0
  | a::as => index cs as * cs.length + cs.idxOf a

def exceptional (q : Page) (p : FourSubspaces.Index) (path : List ℕ) :=
  q.positions.get (index (choices p) path)

def lookup (q : Page) (m : ℕ) :=
  let bucket := m % 2305843009213693951 % q.bins
  let seed := (q.seeds >>> (16*bucket)) % 65536
  let slot := (m % 2305843009213693921 + seed * (1 + m % 2305843009213693907 % (q.size-1))) % q.size
  (q.entries.get (slot/16) >>> (96*(slot%16))) % (2^96)

def unpack (count v : ℕ) : Witness 7 :=
  let edge := fun (j : ℕ) => (⟨((v >>> (45+4*j)) % 16) % 15, Nat.mod_lt _ (by decide)⟩ : Fin 15)
  ⟨fun j => ⟨(v >>> (1+11*j.val)) % 2048, Nat.mod_lt _ (by decide)⟩,
   fun j => edge j.val, (List.range (count-4)).map (fun i => edge (i+4))⟩

def check (q : Page) (count m : ℕ) : Bool :=
  let code := q.lookup m
  if code.testBit 0 then q.remaining[code/2]? == some m
  else (unpack count code).packedTest (field 2) (Witness.chartColumns 7 2) m

theorem mem_of_check (q : Page) {m n : ℕ} {i j : Point → Fin n}
    (rep : Represents 7 2 m i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 7 2))
    (count : ℕ) (ok : q.check count m = true) : m ∈ q.remaining := by
  unfold check at ok
  dsimp only at ok
  split at ok
  · exact List.mem_of_getElem? (beq_iff_eq.mp ok)
  · have rank := Archive.dim_of_rank (Archive.dims7 2 (Nat.zero_le _) (by decide))
    exact (Witness.impossible rep image rank _ ok).elim

def numeric (q : Page) (p : FourSubspaces.Index) (depth : ℕ) :=
  Exceptions.blocks p (Exceptions.numerical (prices (p.val == 66)) p (q.exceptional p) (7-depth)) depth []

def residual (q : Page) (p : FourSubspaces.Index) (count depth : ℕ) :=
  Exceptions.blocks p (Exceptions.residual p (q.exceptional p)
    (atLeaf p (q.check count)) (7-depth)) depth []

theorem verified (q : Page) (p : FourSubspaces.Index) (count depth : ℕ) (le : depth ≤ 7)
    (first : q.numeric p depth = true) (rest : q.residual p count depth = true) :
    hybrid (prices (p.val == 66)) p (q.check count) = true := by
  have ok := Exceptions.split_blocks (prices (p.val == 66)) p (q.exceptional p) (atLeaf p (q.check count))
    (7-depth) depth [] first rest
  rw [Nat.sub_add_cancel le] at ok
  exact ok

end Page
end Levine.RankSeven.Two
