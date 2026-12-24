import Levine.ChartWalshStarPacked
import Levine.ChartWalshImageCases

/-! Cache the small per-price Walsh transform and the rotation into
syndrome-major order. Both are checked by exact equality once, before
expanding the packed tables for the many different images. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.RotatedCache
open PhysicalCutMasks.Exterior LocalDoubleCut.Grid ChartWalsh ChartWalsh.Lanes
open SevenProduct.Packed (digit marker)
open private run from Levine.LocalDoubleGrid
open private scan from Levine.LocalDoubleGridTest
open private force from Levine.ChartWalshSparse
variable {r d : ℕ}
structure Data where
  good : Bool
  raw : ℕ
  rotated : ℕ
  deriving DecidableEq

def compute (rot : List (Move (r+4))) (c : Certificate) : Data :=
  ⟨fits r c, slim r c, run rot (slim r c)⟩

def route (q : Route d) (s : Label) (c : Data) :=
  if q.blocks.isEmpty then tile 5 (digit c.raw s.val) d else
    run q.moves (tile (5+r) (c.rotated >>> (32*(2^r*s.val))) (d-r))

def resultCached (r : ℕ) (sc : Scheme d) (c : Data) :=
  if c.good then aggregate d
    (sc.routes.map fun q => route (r:=r) q (labelSum sc.basis q.blocks) c) else 0

theorem result_eq (rot : List (Move (r+4))) (sc : Scheme d) (c : Certificate) :
    resultCached r sc (compute rot c) = result rot sc c := by
  rfl

def unionCached (r : ℕ) (sc : Scheme d) : List Data → ℕ
  | [] => 0
  | c::cs => resultCached r sc c ||| unionCached r sc cs

theorem union_eq (rot : List (Move (r+4))) (sc : Scheme d) (cs : List Certificate) :
    unionCached r sc (cs.map (compute rot)) = union rot sc cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp only [List.map_cons, unionCached, union, result_eq, ih]

def baseCache (rot : List (Move (r+4))) (w : Plan) := w.prices.map (compute rot)
def poolCache (rot : List (Move (r+4))) (pool : Star.Pool) :=
  pool.entries.map fun z => (z.1, compute rot z.2.table)

def extend (base : List Data) (pool : List (ℕ × Data)) (p : FourSubspaces.Index) :=
  base ++ pool.filterMap fun z =>
    if (FourSubspaces.basis p).length = z.1 then some z.2 else none

private theorem extend_eq (rot : List (Move (r+4))) (w : Plan)
    (pool : Star.Pool) (p : FourSubspaces.Index) :
    extend (baseCache rot w) (poolCache rot pool) p =
      (pool.extend w p).prices.map (compute rot) := by
  simp only [extend, baseCache, poolCache, Star.Pool.extend, List.map_append]
  congr 1
  induction pool.entries with
  | nil => rfl
  | cons z zs ih =>
    simp only [List.map_cons, List.filterMap_cons]
    by_cases h : (FourSubspaces.basis p).length = z.1
    · simpa [h, Function.comp_def] using ih
    · simp [h, ih]

private theorem selected_eq (f : Certificate → Data) (cs : List Certificate)
    (indices : List ℕ) :
    indices.filterMap (fun i => (cs.map f)[i]?) =
      (indices.filterMap fun i => cs[i]?).map f := by
  induction indices with
  | nil => rfl
  | cons i is ih =>
    simp only [List.filterMap_cons, List.getElem?_map]
    cases cs[i]? <;> simp_all

def testCached (rot : List (Move (r+4))) (w : Plan) (pool : Star.Pool)
    (base : List Data) (extra : List (ℕ × Data))
    (guard : ℕ → ℕ → Bool) (g : Guide) (bank : Star.Bank) (p : FourSubspaces.Index) :=
  match (bank p).2 with
  | none => Quick.test r (pool.extend w p) guard g p
  | some e =>
    let allBits := tile 5 marker (bank p).1
    let cs := e.indices.filterMap fun i => (extend base extra p)[i]?
    e.scheme.valid r p &&
      scan (fun j => force (Sparse.Basic.reduced r e.scheme (GraphicMinor.Codes.fromNat (bank p).1 j))
        (guard (e.address j))) (bank p).1 0 (allBits ^^^ (unionCached r e.scheme cs &&& allBits))

theorem test_eq (rot : List (Move (r+4))) (w : Plan) (pool : Star.Pool)
    (base : List Data) (extra : List (ℕ × Data))
    (hb : base = baseCache rot w) (he : extra = poolCache rot pool)
    (guard : ℕ → ℕ → Bool) (g : Guide) (bank : Star.Bank) (p : FourSubspaces.Index) :
    testCached rot w pool base extra guard g bank p = Star.test rot w pool guard g bank p := by
  subst base extra
  cases eq : (bank p).2 <;>
    simp only [testCached, Star.test, Sparse.Basic.test, eq, extend_eq, selected_eq, union_eq]

theorem checkedAt {rot : List (Move (r+4))} {w : Plan} {pool : Star.Pool}
    {base : List Data} {extra : List (ℕ × Data)}
    (hb : base = baseCache rot w) (he : extra = poolCache rot pool)
    {guard : ℕ → ℕ → Bool} {g : Guide} {bank : Star.Bank} {p : FourSubspaces.Index}
    (h : testCached rot w pool base extra guard g bank p = true) :
    Star.test rot w pool guard g bank p = true := by
  rwa [test_eq rot w pool base extra hb he guard g bank p] at h

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.RotatedCache
