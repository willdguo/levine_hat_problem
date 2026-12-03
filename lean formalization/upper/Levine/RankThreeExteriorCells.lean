import Levine.RankThreeEdgeColumns
import Levine.PhysicalExteriorCertificates
import Levine.Quotient.Archive.Dims3

namespace Levine.RankThreeMasks
open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalCutMasks

set_option maxRecDepth 65536
set_option maxHeartbeats 0

structure ExteriorInput where
  chart : ℕ
  normal : GraphicMinor.Codes.Code 7
  price : Exterior.Certificate

def ExteriorInput.valid (c : ExteriorInput) := c.price.valid (r:=3) (singleMask c.normal) (edgeValues c.chart)

abbrev ExteriorCell := {c : ExteriorInput // c.valid=true}

theorem exteriorCell_rejects (c : ExteriorCell) {n : ℕ} {i j : Point → Fin n}
    (rep : Represents 3 c.val.chart (singleMask c.val.normal) i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 3 c.val.chart))
    (rank : Module.finrank Bit (decode (Archive.basis 3 c.val.chart))=3)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f :=
  c.val.price.rejects rep image rank (field c.val.chart) (field_read c.val.chart)
    (edgeValues c.val.chart) (edgeValues_read c.val.chart) c.property f

end Levine.RankThreeMasks
