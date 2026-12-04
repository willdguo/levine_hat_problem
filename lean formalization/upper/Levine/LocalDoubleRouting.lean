import Levine.LocalDoubleCut

/-! Each pair of lifted normals can point directly to one price or one minor.
The index is checked on that very pair; the proof of coverage still quantifies
over every lift of every admissible simplex subspace. -/
namespace Levine.LocalDoubleCut
open PhysicalCutMasks

private def index {r : ℕ} (t : Routing) (a : FourSubspaces.Index) (v : Cells r × Cells r) :=
  let pos := (v.1.val/16)*2^r + v.2.val/16
  (t.codes a >>> (t.width * pos)) % 2^t.width

private def checkIndex {r : ℕ} (g : Geometry r) (w : Receipt r) (id p q : ℕ) (v : Cells r × Cells r) :=
  if id % 2 = 0 then
    (w.prices[id/2]?).any (priceAccepts p q v)
  else
    (w.minors[id/2]?).any (fun a => a.accepts (DoubleCutMasks.pairMask g.normal v))

private theorem index_paid {r : ℕ} (g : Geometry r) (w : Receipt r) (id p q : ℕ)
    (v : Cells r × Cells r) (h : checkIndex g w id p q v=true) : paid g w p q v=true := by
  simp only [paid, Bool.or_eq_true]
  unfold checkIndex at h
  split at h
  · left
    cases eq : w.prices[id/2]? with
    | none => simp [eq] at h
    | some t => exact List.any_eq_true.mpr ⟨t,List.mem_of_getElem? eq,by simpa [eq] using h⟩
  · right
    cases eq : w.minors[id/2]? with
    | none => simp [eq] at h
    | some t => exact List.any_eq_true.mpr ⟨t,List.mem_of_getElem? eq,by simpa [eq] using h⟩

def routed {r : ℕ} (g : Geometry r) (L : ℕ) (w : Receipt r) (t : Routing) (a : FourSubspaces.Index) :=
  let p := r+4-(FourSubspaces.basis a).length
  !PhysicalMaskRanks.allowed r L p ||
    (DoubleCutMasks.pairs r (FourSubspaces.basis a)).all
      (fun v => checkIndex g w (index t a v) p (credit r L p) v)

theorem row_of_routed {r : ℕ} (g : Geometry r) (L : ℕ) (w : Receipt r) (t : Routing)
    (a : FourSubspaces.Index) (h : routed g L w t a = true) : row g L w a = true := by
  simp only [routed, Bool.or_eq_true] at h
  simp only [row, Bool.or_eq_true]
  refine h.imp_right ?_
  intro covered
  exact List.all_eq_true.mpr (fun v hv => index_paid g w _ _ _ v (List.all_eq_true.mp covered v hv))

end Levine.LocalDoubleCut
