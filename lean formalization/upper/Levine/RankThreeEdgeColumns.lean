import Levine.RankThreeSingleMatrix
import Levine.PhysicalCutMaskCoordinates
import Levine.PhysicalCutEdgeColumns

namespace Levine.RankThreeMasks
open CutSpace PhysicalCutMasks QuotientBridge
open GraphicMinor.Codes (Code)
open private axes axes_read from Levine.RankThreeMasks

set_option maxRecDepth 65536
set_option maxHeartbeats 0

private theorem numeric : ∀ b : Code 7,normalWord b=SingleCutMasks.mask axes b := by decide +kernel

theorem word_read : NormalReads (r:=3) normalWord := by
  intro a x
  rw [numeric]
  exact stripe_normals (r:=3) axes axes_read a x

def edgeBits (k : ℕ) := edgeColumn (r:=3) normalWord (field k)

theorem edgeBits_read (k : ℕ) (e : Fin 15) (x : Cells 3) :
    (edgeBits k e).testBit x.val=decide (RankSeven.Ambient.packed 3 k (GraphicMinor.Codes.vector x) (numbered e)≠0) :=
  edgeColumn_read normalWord word_read (field k) (field_read k) e x

def edgeValues (k : ℕ) := packedEdgeColumn (r:=3) matrix (field k)

theorem edgeValues_read (k : ℕ) (e : Fin 15) :
    edgeValues k e=SevenProduct.Packed.vector (fun x => indicator ((field (r:=3) k x).testBit e.val)) :=
  packedEdgeColumn_read normalWord word_read matrix matrix_read (field k) (field_read k) e

end Levine.RankThreeMasks
