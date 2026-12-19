import Levine.LocalDoubleRosterSparse
import Levine.LocalDoubleFrameSearch
import Levine.LocalDoubleFive
import Levine.LocalDoubleFivePage
import Levine.LocalDoubleSix
import Levine.LocalDoubleSixPage

/-! The sparse roster is interchangeable with the original search.
The columns and prices are unchanged, including the contraction loops
and the branch for a zero pivot. -/
namespace Levine.LocalDoubleCut

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel
open GraphicMinor.Codes (Code fromNat)
open private scan from Levine.LocalDoubleFull
open private force from Levine.ChartWalshSparse
open private full from Levine.LocalDoubleFullMasks

namespace Contraction

open private occurs from Levine.LocalDoubleFullMasks
open private fits from Levine.LocalDoubleFrames

variable {q d : ℕ}

private def sparseRetain (d : ℕ) : List (Frame q d) → ℕ
  | [] => 2^(2^d)-1
  | t::ts => Full.Roster.sparse (full d) (occurs t.table) &&& sparseRetain d ts

private theorem sparseRetain_eq (d : ℕ) (ts : List (Frame q d)) :
    sparseRetain d ts = retain d ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    rw [sparseRetain,retain,Full.Roster.sparse_false,ih]
    rfl

def sparseRemaining (rot : List (Move (4+4))) (ts : List (Frame q d)) (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := Full.gather d (Bundle.union rot e.scheme prices)
  sparseRetain d ts ^^^ (sparseRetain d ts &&& paid)

def sparseTest (rot : List (Move (4+4))) (k : ℕ) (ts : List (Frame q d)) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  decide ((4+4)-(FourSubspaces.basis p).length = 4+q) &&
    ts.all (Frame.valid k e.scheme.basis) && e.scheme.valid 4 p &&
    scan (fun a => force (Basic.reduced 4 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (sparseRemaining rot ts e w)


theorem test_of_sparse {rot : List (Move (4+4))} {k : ℕ} {ts : List (Frame q d)}
    {e : Entry d} {w : Plan} {guard : ℕ → ℕ → Bool} {p : FourSubspaces.Index}
    (ok : sparseTest rot k ts e w guard p = true) : test rot k ts e w guard p = true := by
  simpa only [sparseTest,sparseRemaining,sparseRetain_eq,test,remaining] using ok

end Contraction

namespace Five

open private Full.union from Levine.LocalDoubleFullMasks
open private occurs bad conflict loops from Levine.LocalDoubleFiveMasks

variable {d : ℕ}

private def sparseBad (d : ℕ) (v : Matrix) (p : Pivot) :=
  let ok := Full.Roster.sparse (full d) (occurs d v p)
  v p.1 p.2 &&& (full d ^^^ ok)

private theorem sparseBad_eq (d : ℕ) (v : Matrix) : sparseBad d v = bad d v := by
  funext p
  simp only [sparseBad,Full.Roster.sparse_eq,bad,conflict]
  rfl

def sparsePermitted (d : ℕ) (v : Matrix) (ps : List Pivot) :=
  full d ^^^ (loops d v ||| Full.union (sparseBad d v) ps)

theorem sparsePermitted_eq (d : ℕ) (v : Matrix) (ps : List Pivot) :
    sparsePermitted d v ps = permitted d v ps := by
  rw [sparsePermitted,sparseBad_eq]
  rfl

def sparseRemaining (rot : List (Move (4+4))) (t : Table d) (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := Full.gather d (Bundle.union rot e.scheme prices)
  let live := sparsePermitted d t.planes t.pivots
  live ^^^ (live &&& paid)

def sparseTest (rot : List (Move (4+4))) (k : ℕ) (t : Table d) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  t.valid k e.scheme.basis && e.scheme.valid 4 p &&
    decide (4+4-(FourSubspaces.basis p).length = 5) &&
    scan (fun a => force (Basic.reduced 4 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (sparseRemaining rot t e w)

theorem test_of_sparse {rot : List (Move (4+4))} {k : ℕ} {t : Table d}
    {e : Entry d} {w : Plan} {guard : ℕ → ℕ → Bool} {p : FourSubspaces.Index}
    (ok : sparseTest rot k t e w guard p = true) : test rot k t e w guard p = true := by
  simpa only [sparseTest,sparseRemaining,sparsePermitted_eq,test,remaining] using ok

namespace Page

def sparseRemaining (rot : List (Move (4+4))) (t : Full.Table 5 20) (l : Pages.Layout 20 16)
    (sc : Scheme 20) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot) (y : Code 4) :=
  let cs := (bank y.val).filterMap (fun j => w.prices[j]?)
  let paid := Full.gather 16 (Pages.union 5 rot l sc y cs)
  let keep := sparsePermitted 16 (table t l y).planes (ps y.val)
  keep ^^^ (keep &&& paid)

def sparseTest (rot : List (Move (4+4))) (t : Full.Table 5 20) (l : Pages.Layout 20 16)
    (sc : Scheme 20) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y : ℕ) :=
  scan (Pages.inspect 5 l sc guard addr y) 16 0
    (sparseRemaining rot t l sc w bank ps (fromNat 4 y))

theorem covered_of_sparse {rot : List (Move (4+4))} {t : Full.Table 5 20}
    {l : Pages.Layout 20 16} {sc : Scheme 20} {w : Plan} {bank : ℕ → List ℕ}
    {ps : ℕ → List Pivot} {guard : ℕ → ℕ → Bool} {addr : ℕ → ℕ → ℕ}
    (ok : Segment (sparseTest rot t l sc w bank ps guard addr) 0 16) :
    Segment (test rot t l sc w bank ps guard addr) 0 16 := by
  intro y lo hi
  simpa only [sparseTest,sparseRemaining,sparsePermitted_eq,test,remaining] using ok y lo hi

end Page

end Five

namespace Six

open OneExtra (Table Matrix)
open private Full.union from Levine.LocalDoubleFullMasks
open private occurs bad conflict loops detBits from Levine.LocalDoubleSixMasks

variable {d : ℕ}

private def sparseBad (d : ℕ) (v : Matrix 6) (p : Pivot) :=
  let ok := Full.Roster.sparse (full d) (occurs d v p)
  detBits v p.1 p.2 &&& (full d ^^^ ok)

private theorem sparseBad_eq (d : ℕ) (v : Matrix 6) : sparseBad d v = bad d v := by
  funext p
  simp only [sparseBad,Full.Roster.sparse_eq,bad,conflict]
  rfl

def sparsePermitted (d : ℕ) (v : Matrix 6) (ps : List Pivot) :=
  full d ^^^ (loops d v ||| Full.union (sparseBad d v) ps)

theorem sparsePermitted_eq (d : ℕ) (v : Matrix 6) (ps : List Pivot) :
    sparsePermitted d v ps = permitted d v ps := by
  rw [sparsePermitted,sparseBad_eq]
  rfl

def sparseRemaining (rot : List (Move (5+4))) (t : Table 5 d) (ps : List Pivot) (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := Full.gather d (Bundle.union rot e.scheme prices)
  let live := sparsePermitted d t.planes ps
  live ^^^ (live &&& paid)

def sparseTest (rot : List (Move (5+4))) (k : ℕ) (t : Table 5 d) (ps : List Pivot) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  t.valid k e.scheme.basis && e.scheme.valid 5 p &&
    decide (5+4-(FourSubspaces.basis p).length = 6) &&
    scan (fun a => force (Basic.reduced 5 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (sparseRemaining rot t ps e w)

theorem test_of_sparse {rot : List (Move (5+4))} {k : ℕ} {t : OneExtra.Table 5 d} {ps : List Pivot}
    {e : Entry d} {w : Plan} {guard : ℕ → ℕ → Bool} {p : FourSubspaces.Index}
    (ok : sparseTest rot k t ps e w guard p = true) : test rot k t ps e w guard p = true := by
  simpa only [sparseTest,sparseRemaining,sparsePermitted_eq,test,remaining] using ok

namespace Page

def sparseRemaining (rot : List (Move (4+4))) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot) (y : Code 8) :=
  let cs := (bank y.val).filterMap (fun j => w.prices[j]?)
  let paid := Full.gather 16 (Pages.union 6 rot l sc y cs)
  let keep := sparsePermitted 16 (planes t l y) (ps y.val)
  keep ^^^ (keep &&& paid)

def sparseTest (rot : List (Move (4+4))) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y : ℕ) :=
  scan (Pages.inspect 6 l sc guard addr y) 16 0
    (sparseRemaining rot t l sc w bank ps (fromNat 8 y))

theorem covered_of_sparse {rot : List (Move (4+4))} {t : Full.Table 6 24}
    {l : Pages.Layout 24 16} {sc : Scheme 24} {w : Plan} {bank : ℕ → List ℕ}
    {ps : ℕ → List Pivot} {guard : ℕ → ℕ → Bool} {addr : ℕ → ℕ → ℕ}
    (ok : Segment (sparseTest rot t l sc w bank ps guard addr) 0 256) :
    Segment (test rot t l sc w bank ps guard addr) 0 256 := by
  intro y lo hi
  simpa only [sparseTest,sparseRemaining,sparsePermitted_eq,test,remaining] using ok y lo hi

end Page

end Six

end Levine.LocalDoubleCut
