import Levine.RankThreeEdgeColumns
import Levine.PhysicalStarCircuitTables

/-! A chart shares its numerical table of cut words and incidence
columns across all hyperplanes. A row then records the circuits,
possible vertices, rank witnesses, and surviving physical layouts. -/
namespace Levine.RankThreeMasks
open Anchor CutSpace QuotientBridge PhysicalCutMasks PhysicalStarCircuits SpaceCensus
open GraphicMinor.Codes (Code vector)
open RankSeven.Ambient (packed)

set_option maxRecDepth 65536
set_option maxHeartbeats 0

structure Cube where
  chart : ℕ
  words : ℕ
  columns : Array ℕ

def Cube.word (c : Cube) (x : Code 7) : ℕ := (c.words >>> (16*x.val))%65536

def Cube.columnAt (c : Cube) (e : Fin 15) := c.columns[e.val]?.getD 0

def Cube.valid (c : Cube) :=
  ((c.word 0==0) &&
    (List.finRange 128).all (fun x => c.word x == field (r:=3) c.chart x)) &&
    (List.finRange 15).all (fun e => c.columnAt e == edgeBits c.chart e)

abbrev GoodCube := {c : Cube // c.valid=true}

theorem cube_words (c : GoodCube) (x : Code 7) : c.val.word x=field (r:=3) c.val.chart x :=
  beq_iff_eq.mp (List.all_eq_true.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp c.property).1).2 x
    (List.mem_finRange x))

theorem cube_zero (c : GoodCube) : c.val.word 0=0 :=
  beq_iff_eq.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp c.property).1).1

theorem cube_read (c : GoodCube) (x : Code 7) : GradientMask.signBits (c.val.word x)=packed 3 c.val.chart (vector x) := by
  rw [cube_words,field_read]

theorem cube_column (c : GoodCube) (e : Fin 15) (x : Code 7) :
    (c.val.columnAt e).testBit x.val=decide (packed 3 c.val.chart (vector x) (numbered e)≠0) := by
  rw [beq_iff_eq.mp (List.all_eq_true.mp (Bool.and_eq_true_iff.mp c.property).2 e (List.mem_finRange e)),
    edgeBits_read]

structure CellData where
  normal : Code 7
  tests : List ℕ
  slots : Slots 3
  gaps : List (ℕ × Code 7)
  layouts : List ℕ

def CellData.verified (c : CellData) (cube : Cube) (rel : ℕ → Relation)
    (edge : ℕ → List (Fin 15)) (layout : ℕ → List ℕ) : Bool :=
  let tests := c.tests.map rel
  let ds := c.gaps.map (fun a => (⟨edge a.1,a.2⟩ : Deficiency 3))
  let m := singleMask c.normal
  let p := allowedBits 3 m (forbidden 3 cube.columnAt tests)
  (((tests.all (fun w => w.valid m cube.columnAt) && tagged cube.word c.slots) &&
    ((p &&& present c.slots)==p)) && ds.all (fun d => d.valid m cube.word)) &&
    LowStarSearch.visit (bySlot cube.word c.slots) (accepts ds (c.layouts.map layout)) 30 0 0 15 0 []

theorem cell_patterns (c : CellData) (cube : GoodCube) (rel : ℕ → Relation)
    (edge : ℕ → List (Fin 15)) (layout : ℕ → List ℕ) (ok : c.verified cube.val rel edge layout=true)
    {n : ℕ} {i j : Point → Fin n} (distinct : ∀ v,i v≠j v)
    (rep : Represents 3 cube.val.chart (singleMask c.normal) i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 3 cube.val.chart))
    (rank : Module.finrank Bit (decode (Archive.basis 3 cube.val.chart))=3) :
    ∃ s∈c.layouts.map layout,Nonempty (LowStarChart.Pattern i j s) := by
  simp only [CellData.verified,Bool.and_eq_true,beq_iff_eq] at ok
  rcases ok with ⟨⟨⟨⟨tests,tags⟩,kept⟩,gaps⟩,pass⟩
  have small : singleMask c.normal<2^(2^7) := by
    exact lt_of_le_of_lt Nat.and_le_right (by decide : 2^(2^7)-1 < 2^(2^7))
  apply enumerated rep small distinct image rank cube.val.word (cube_zero cube) (cube_read cube)
    (fun x => (cube_words cube x).symm ▸ field_small _ x) cube.val.columnAt (cube_column cube)
    _ tests c.slots tags kept _ gaps _ pass

end Levine.RankThreeMasks
