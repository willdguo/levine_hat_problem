import Levine.RankThreeCircuitCharts

/-! For the recursive graph search, check the predecoded slot table once,
then use it for every visited state. The table is an untrusted literal:
the check compares the entire array with the original packed-word lookup. -/
namespace Levine.RankThreeMasks
open Anchor CutSpace QuotientBridge PhysicalCutMasks PhysicalStarCircuits SpaceCensus
open GraphicMinor.Codes (Code vector)

private theorem mapped_family {r : ℕ} (field : Code (r+4) → ℕ) (rows : Slots r) :
    (fun e => (rows.map (List.map field))[e]?.getD []) = bySlot field rows := by
  funext e
  simp only [bySlot, bucket, Array.getElem?_map]
  cases rows[e]? <;> rfl

def CellData.cachedVerified (c : CellData) (cube : Cube) (rel : ℕ → Relation)
    (edge : ℕ → List (Fin 15)) (layout : ℕ → List ℕ)
    (family : Array (List ℕ)) : Bool :=
  let tests := c.tests.map rel
  let ds := c.gaps.map (fun a => (⟨edge a.1,a.2⟩ : Deficiency 3))
  let m := singleMask c.normal
  let p := allowedBits 3 m (forbidden 3 cube.columnAt tests)
  ((((tests.all (fun w => w.valid m cube.columnAt) && tagged cube.word c.slots) &&
    ((p &&& present c.slots)==p)) && ds.all (fun d => d.valid m cube.word)) &&
    (family == c.slots.map (List.map cube.word))) &&
    LowStarSearch.visit (fun e => family[e]?.getD []) (accepts ds (c.layouts.map layout)) 30 0 0 15 0 []

theorem CellData.verified_of_cached (c : CellData) (cube : Cube) (rel : ℕ → Relation)
    (edge : ℕ → List (Fin 15)) (layout : ℕ → List ℕ)
    (family : Array (List ℕ))
    (ok : c.cachedVerified cube rel edge layout family = true) :
    c.verified cube rel edge layout = true := by
  simp only [CellData.cachedVerified, CellData.verified, Bool.and_eq_true, beq_iff_eq] at ok ⊢
  obtain ⟨⟨base, eq⟩, pass⟩ := ok
  refine ⟨base, ?_⟩
  rw [eq, mapped_family] at pass
  exact pass

end Levine.RankThreeMasks

namespace Levine.RankThreeCircuitCharts
open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks RankThreeMasks PhysicalStarCircuits
open GraphicMinor.Codes (Code)
open private Cell.data Cell.check Receipt.row Receipt.extra relation edgeList from Levine.RankThreeCircuitCharts

private def checkedCells (cube : Cube) (layout : ℕ → List ℕ) :
    List Cell → List (Array (List ℕ)) → Bool
  | [], [] => true
  | c::cs, family::fs =>
      (Cell.data c).cachedVerified cube relation edgeList layout family &&
        checkedCells cube layout cs fs
  | _, _ => false

private theorem checkedCells_sound (cube : Cube) (layout : ℕ → List ℕ)
    (cells : List Cell) (families : List (Array (List ℕ)))
    (ok : checkedCells cube layout cells families = true) :
    cells.all (fun c => Cell.check c cube layout) = true := by
  induction cells generalizing families with
  | nil => rfl
  | cons c cs ih =>
    cases families with
    | nil => simp [checkedCells] at ok
    | cons family fs =>
      have h := Bool.and_eq_true_iff.mp ok
      exact Bool.and_eq_true_iff.mpr ⟨(Cell.data c).verified_of_cached cube relation edgeList layout family h.1,
        ih fs h.2⟩

def Receipt.testCached (p : Receipt) (families : List (Array (List ℕ))) : Bool :=
  (Receipt.row p).testWith (Receipt.extra p) && checkedCells p.cube.val (fun _ => []) p.cells families

theorem Receipt.test_of_cached (p : Receipt) (families : List (Array (List ℕ)))
    (ok : p.testCached families = true) : p.test = true := by
  obtain ⟨price,cells⟩ := Bool.and_eq_true_iff.mp ok
  exact Bool.and_eq_true_iff.mpr ⟨price,checkedCells_sound _ _ _ _ cells⟩

end Levine.RankThreeCircuitCharts
