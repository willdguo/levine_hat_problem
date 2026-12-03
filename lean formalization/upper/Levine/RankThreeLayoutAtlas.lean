import Levine.RankThreeEdgeColumns
import Levine.PhysicalExteriorCertificates
import Levine.Quotient.CensusBoolean

/-! A chart uses one exterior price for several cut spaces. The table at a
leaf can propose any price and row. Comparing its actual 128-bit mask to the
queried mask identifies precisely which certified inequality applies. -/
namespace Levine.RankThreePhysical

open Anchor CutSpace FiniteGame PhysicalCutMasks QuotientBridge SpaceCensus

/-- A two-stage lookup table. Each bucket carries its own size and multiplier.
The caller compares the returned entry to its physical mask or star list. -/
structure IndexTable where
  count : ℕ
  buckets : ℕ
  entries : ℕ

private def hash (s x n : ℕ) :=
  (((0x2f45d291ab3c8ee937264226515881b3105ce4ac2b94985d853c49e6748fea9d +
      s*0x381180ef324aa92c3e51d904b1a9d5b8739ce2f641ed89a3b075d61a92ba1b0d) * x) %
      (2^255-19)) % n

/-- Zero denotes a missing entry. Each stored witness has a positive code. -/
def IndexTable.find (s : IndexTable) (x : ℕ) : ℕ :=
  let b := (s.buckets >>> (64*hash 0 x s.count)) % 2^64
  let size := (b >>> 20) % 2^20
  if size = 0 then 0 else
    let pos := b % 2^20 + hash (b >>> 40) x size
    (s.entries >>> (32*pos)) % 2^32

structure MaskPrices where
  price : Exterior.Certificate
  count : ℕ
  masks : ℕ

def MaskPrices.mask (p : MaskPrices) (i : ℕ) := (p.masks >>> (128*i)) % 2^128

def MaskPrices.verified (p : MaskPrices) (columns : Fin 15 → ℤ) :=
  p.price.valid (r := 3) 0 columns &&
    (List.range p.count).all (fun i => decide (0 ≤ p.price.gain (r := 3) (p.mask i)))

private theorem MaskPrices.rejects {k n : ℕ} {i j : Point → Fin n}
    (columns : Fin 15 → ℤ) (reads : ∀ e, columns e = RankThreeMasks.edgeValues k e)
    (p : MaskPrices) (valid : p.verified columns = true) (a : ℕ) (inside : a < p.count)
    (rep : Represents 3 k (p.mask a) i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 3 k))
    (rank : Module.finrank Bit (decode (Archive.basis 3 k)) = 3)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  obtain ⟨base, all⟩ := Bool.and_eq_true_iff.mp valid
  have gain := List.all_eq_true.mp all a (List.mem_range.mpr inside)
  apply p.price.rejects rep image rank (field k) (field_read k) columns
    (fun e => (reads e).trans (RankThreeMasks.edgeValues_read k e)) _ f
  simp only [Exterior.Certificate.valid, Bool.and_eq_true] at base ⊢
  exact ⟨base.1, gain⟩

def priceLookup (table : IndexTable) (count : ℕ) (groups : ℕ → MaskPrices) (m : ℕ) : Bool :=
  let w := table.find m
  let p := groups ((w-1)/1024)
  let pos := (w-1)%1024
  (w != 0 && decide ((w-1)/1024 < count)) && decide (pos < p.count) && (p.mask pos == m)

theorem rejects_of_lookup {k n : ℕ} {i j : Point → Fin n}
    (columns : Fin 15 → ℤ) (reads : ∀ e, columns e = RankThreeMasks.edgeValues k e)
    (count : ℕ) (groups : ℕ → MaskPrices) (verified : ∀ z < count, (groups z).verified columns = true)
    (table : IndexTable) (m : ℕ) (found : priceLookup table count groups m = true)
    (rep : Represents 3 k m i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 3 k))
    (rank : Module.finrank Bit (decode (Archive.basis 3 k)) = 3)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  let w := table.find m
  let z := (w-1)/1024
  let a := (w-1)%1024
  obtain ⟨first, same⟩ := Bool.and_eq_true_iff.mp found
  obtain ⟨bounded, inside⟩ := Bool.and_eq_true_iff.mp first
  have hcount := (Bool.and_eq_true_iff.mp bounded).2
  exact (groups z).rejects columns reads (verified z (of_decide_eq_true hcount)) a (of_decide_eq_true inside)
    ((beq_iff_eq.mp same).symm ▸ rep) image rank f

/-- A sentinel separates lists of different lengths, including lists with
repeated equal stars. -/
def layoutCode : List ℕ → ℕ
  | [] => 1
  | s::ss => s + 32768*layoutCode ss

def signedLookup (table : IndexTable) (rows : ℕ) (raw : ℕ → List ℕ) (s : List ℕ) :=
  let w := table.find (layoutCode s)
  (w != 0 && decide (w-1 < rows)) && (raw (w-1) == s)

theorem signed_lookup {table : IndexTable} {rows : ℕ} {raw : ℕ → List ℕ} {s : List ℕ}
    (found : signedLookup table rows raw s = true) : ∃ a : Fin rows, raw a.val = s := by
  have ⟨first, same⟩ := Bool.and_eq_true_iff.mp found
  exact ⟨⟨_, of_decide_eq_true (Bool.and_eq_true_iff.mp first).2⟩, beq_iff_eq.mp same⟩

end Levine.RankThreePhysical
