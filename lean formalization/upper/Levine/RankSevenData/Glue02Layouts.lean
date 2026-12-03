import Levine.RankSevenData.Core02Layouts
import Levine.RankSevenData.GlueBasis

namespace Levine.RankSeven.Data.Core02.CoordinateData

open Anchor CutSpace Quotient GraphicMinor RankEight.Fourier SpaceCensus LowSigned GlueBasis
set_option maxRecDepth 16384
set_option maxHeartbeats 5000000

namespace R00
private def outside : Fin 7→Fin 15 := ![2,4,5,6,8,9,12]
private def old : Fin 4 ↪ Fin (layout 0).count := ⟨![1,2,3,4],by decide⟩
private def paths : Fin 4→MarkedCycles.Witness := ![⟨8,8⟩,⟨4,4⟩,⟨68,10⟩,⟨16,11⟩]
private def E (j : Fin 7) := GlueChart.slot 2 (outside j)
private def A (j : Fin 4) := vector (paths j).frequency
private def uax : Fin 7→Code := ![16,32,64,128,256,512,1024]
private def vax : Fin 4→Code := ![1498,1252,1891,1457]
private def U := GlueBasis.read (fun j=>vector (uax j))
private def V := GlueBasis.read (fun j=>vector (vax j))
private theorem back : ∀ i : Fin 11,synth E (U (coordinate i))+synth A (V (coordinate i))=(coordinate i : Q) := by decide +kernel
private theorem extAxis : ∀ i : Fin 7,U (synth E (coordinate i))=coordinate i := by decide +kernel
private theorem oldAxis : ∀ i : Fin 4,U (synth A (coordinate i))=0 := by decide +kernel
def certificate : GluePhysical.Stencil 2 7 4 (layout 0) ArchiveCore02.loc where
  outside := outside
  positions := old
  root := 0
  separate := by decide
  paths := paths
  projections := by decide +kernel
  connects := by decide +kernel
  spans := (inverse E A U V back extAxis oldAxis).1
  unique := (inverse E A U V back extAxis oldAxis).2
end R00

end Levine.RankSeven.Data.Core02.CoordinateData
