import Levine.RankSevenData.Core15Layouts
import Levine.RankSevenData.GlueBasis

namespace Levine.RankSeven.Data.Core15.CoordinateData

open Anchor CutSpace Quotient GraphicMinor RankEight.Fourier SpaceCensus LowSigned GlueBasis
set_option maxRecDepth 16384
set_option maxHeartbeats 5000000

namespace R00
private def outside : Fin 6→Fin 15 := ![2,4,6,8,10,12]
private def old : Fin 5 ↪ Fin (layout 0).count := ⟨![1,2,3,4,5],by decide⟩
private def paths : Fin 5→MarkedCycles.Witness := ![⟨12,258⟩,⟨4,4⟩,⟨6,6⟩,⟨16,8⟩,⟨17,9⟩]
private def E (j : Fin 6) := GlueChart.slot 15 (outside j)
private def A (j : Fin 5) := vector (paths j).frequency
private def uax : Fin 6→Code := ![16,32,64,128,512,1024]
private def vax : Fin 5→Code := ![256,1846,850,121,1777]
private def U := GlueBasis.read (fun j=>vector (uax j))
private def V := GlueBasis.read (fun j=>vector (vax j))
private theorem back : ∀ i : Fin 11,synth E (U (coordinate i))+synth A (V (coordinate i))=(coordinate i : Q) := by decide +kernel
private theorem extAxis : ∀ i : Fin 6,U (synth E (coordinate i))=coordinate i := by decide +kernel
private theorem oldAxis : ∀ i : Fin 5,U (synth A (coordinate i))=0 := by decide +kernel
def certificate : GluePhysical.Stencil 15 6 5 (layout 0) ArchiveCore15.loc where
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

namespace R01
private def outside : Fin 6→Fin 15 := ![2,4,6,8,10,12]
private def old : Fin 5 ↪ Fin (layout 1).count := ⟨![1,2,3,4,5],by decide⟩
private def paths : Fin 5→MarkedCycles.Witness := ![⟨12,258⟩,⟨4,4⟩,⟨16,8⟩,⟨6,6⟩,⟨272,7⟩]
private def E (j : Fin 6) := GlueChart.slot 15 (outside j)
private def A (j : Fin 5) := vector (paths j).frequency
private def uax : Fin 6→Code := ![16,32,64,128,512,1024]
private def vax : Fin 5→Code := ![256,1846,1672,1443,1777]
private def U := GlueBasis.read (fun j=>vector (uax j))
private def V := GlueBasis.read (fun j=>vector (vax j))
private theorem back : ∀ i : Fin 11,synth E (U (coordinate i))+synth A (V (coordinate i))=(coordinate i : Q) := by decide +kernel
private theorem extAxis : ∀ i : Fin 6,U (synth E (coordinate i))=coordinate i := by decide +kernel
private theorem oldAxis : ∀ i : Fin 5,U (synth A (coordinate i))=0 := by decide +kernel
def certificate : GluePhysical.Stencil 15 6 5 (layout 1) ArchiveCore15.loc where
  outside := outside
  positions := old
  root := 0
  separate := by decide
  paths := paths
  projections := by decide +kernel
  connects := by decide +kernel
  spans := (inverse E A U V back extAxis oldAxis).1
  unique := (inverse E A U V back extAxis oldAxis).2
end R01

namespace R02
private def outside : Fin 6→Fin 15 := ![2,4,6,8,10,12]
private def old : Fin 5 ↪ Fin (layout 2).count := ⟨![1,2,3,4,5],by decide⟩
private def paths : Fin 5→MarkedCycles.Witness := ![⟨36,270⟩,⟨16,8⟩,⟨132,10⟩,⟨4,4⟩,⟨5,5⟩]
private def E (j : Fin 6) := GlueChart.slot 15 (outside j)
private def A (j : Fin 5) := vector (paths j).frequency
private def uax : Fin 6→Code := ![16,32,64,128,512,1024]
private def vax : Fin 5→Code := ![256,1242,850,917,1777]
private def U := GlueBasis.read (fun j=>vector (uax j))
private def V := GlueBasis.read (fun j=>vector (vax j))
private theorem back : ∀ i : Fin 11,synth E (U (coordinate i))+synth A (V (coordinate i))=(coordinate i : Q) := by decide +kernel
private theorem extAxis : ∀ i : Fin 6,U (synth E (coordinate i))=coordinate i := by decide +kernel
private theorem oldAxis : ∀ i : Fin 5,U (synth A (coordinate i))=0 := by decide +kernel
def certificate : GluePhysical.Stencil 15 6 5 (layout 2) ArchiveCore15.loc where
  outside := outside
  positions := old
  root := 0
  separate := by decide
  paths := paths
  projections := by decide +kernel
  connects := by decide +kernel
  spans := (inverse E A U V back extAxis oldAxis).1
  unique := (inverse E A U V back extAxis oldAxis).2
end R02

namespace R03
private def outside : Fin 6→Fin 15 := ![2,4,6,8,10,12]
private def old : Fin 5 ↪ Fin (layout 3).count := ⟨![1,2,3,4,5],by decide⟩
private def paths : Fin 5→MarkedCycles.Witness := ![⟨36,270⟩,⟨16,8⟩,⟨4,4⟩,⟨132,10⟩,⟨260,11⟩]
private def E (j : Fin 6) := GlueChart.slot 15 (outside j)
private def A (j : Fin 5) := vector (paths j).frequency
private def uax : Fin 6→Code := ![16,32,64,128,512,1024]
private def vax : Fin 5→Code := ![256,1242,1380,1443,1777]
private def U := GlueBasis.read (fun j=>vector (uax j))
private def V := GlueBasis.read (fun j=>vector (vax j))
private theorem back : ∀ i : Fin 11,synth E (U (coordinate i))+synth A (V (coordinate i))=(coordinate i : Q) := by decide +kernel
private theorem extAxis : ∀ i : Fin 6,U (synth E (coordinate i))=coordinate i := by decide +kernel
private theorem oldAxis : ∀ i : Fin 5,U (synth A (coordinate i))=0 := by decide +kernel
def certificate : GluePhysical.Stencil 15 6 5 (layout 3) ArchiveCore15.loc where
  outside := outside
  positions := old
  root := 0
  separate := by decide
  paths := paths
  projections := by decide +kernel
  connects := by decide +kernel
  spans := (inverse E A U V back extAxis oldAxis).1
  unique := (inverse E A U V back extAxis oldAxis).2
end R03

namespace R04
private def outside : Fin 6→Fin 15 := ![2,4,6,8,10,12]
private def old : Fin 5 ↪ Fin (layout 4).count := ⟨![1,2,3,4,5],by decide⟩
private def paths : Fin 5→MarkedCycles.Witness := ![⟨36,270⟩,⟨4,4⟩,⟨6,6⟩,⟨16,8⟩,⟨17,9⟩]
private def E (j : Fin 6) := GlueChart.slot 15 (outside j)
private def A (j : Fin 5) := vector (paths j).frequency
private def uax : Fin 6→Code := ![16,32,64,128,512,1024]
private def vax : Fin 5→Code := ![256,1590,850,377,1777]
private def U := GlueBasis.read (fun j=>vector (uax j))
private def V := GlueBasis.read (fun j=>vector (vax j))
private theorem back : ∀ i : Fin 11,synth E (U (coordinate i))+synth A (V (coordinate i))=(coordinate i : Q) := by decide +kernel
private theorem extAxis : ∀ i : Fin 6,U (synth E (coordinate i))=coordinate i := by decide +kernel
private theorem oldAxis : ∀ i : Fin 5,U (synth A (coordinate i))=0 := by decide +kernel
def certificate : GluePhysical.Stencil 15 6 5 (layout 4) ArchiveCore15.loc where
  outside := outside
  positions := old
  root := 0
  separate := by decide
  paths := paths
  projections := by decide +kernel
  connects := by decide +kernel
  spans := (inverse E A U V back extAxis oldAxis).1
  unique := (inverse E A U V back extAxis oldAxis).2
end R04

namespace R05
private def outside : Fin 6→Fin 15 := ![2,4,6,8,10,12]
private def old : Fin 5 ↪ Fin (layout 5).count := ⟨![1,2,3,4,5],by decide⟩
private def paths : Fin 5→MarkedCycles.Witness := ![⟨36,270⟩,⟨4,4⟩,⟨16,8⟩,⟨6,6⟩,⟨272,7⟩]
private def E (j : Fin 6) := GlueChart.slot 15 (outside j)
private def A (j : Fin 5) := vector (paths j).frequency
private def uax : Fin 6→Code := ![16,32,64,128,512,1024]
private def vax : Fin 5→Code := ![256,1590,1928,1443,1777]
private def U := GlueBasis.read (fun j=>vector (uax j))
private def V := GlueBasis.read (fun j=>vector (vax j))
private theorem back : ∀ i : Fin 11,synth E (U (coordinate i))+synth A (V (coordinate i))=(coordinate i : Q) := by decide +kernel
private theorem extAxis : ∀ i : Fin 6,U (synth E (coordinate i))=coordinate i := by decide +kernel
private theorem oldAxis : ∀ i : Fin 5,U (synth A (coordinate i))=0 := by decide +kernel
def certificate : GluePhysical.Stencil 15 6 5 (layout 5) ArchiveCore15.loc where
  outside := outside
  positions := old
  root := 0
  separate := by decide
  paths := paths
  projections := by decide +kernel
  connects := by decide +kernel
  spans := (inverse E A U V back extAxis oldAxis).1
  unique := (inverse E A U V back extAxis oldAxis).2
end R05

namespace R06
private def outside : Fin 6→Fin 15 := ![2,4,6,8,10,12]
private def old : Fin 5 ↪ Fin (layout 6).count := ⟨![1,2,3,4,5],by decide⟩
private def paths : Fin 5→MarkedCycles.Witness := ![⟨12,258⟩,⟨16,8⟩,⟨132,10⟩,⟨4,4⟩,⟨5,5⟩]
private def E (j : Fin 6) := GlueChart.slot 15 (outside j)
private def A (j : Fin 5) := vector (paths j).frequency
private def uax : Fin 6→Code := ![16,32,64,128,512,1024]
private def vax : Fin 5→Code := ![256,1498,850,661,1777]
private def U := GlueBasis.read (fun j=>vector (uax j))
private def V := GlueBasis.read (fun j=>vector (vax j))
private theorem back : ∀ i : Fin 11,synth E (U (coordinate i))+synth A (V (coordinate i))=(coordinate i : Q) := by decide +kernel
private theorem extAxis : ∀ i : Fin 6,U (synth E (coordinate i))=coordinate i := by decide +kernel
private theorem oldAxis : ∀ i : Fin 5,U (synth A (coordinate i))=0 := by decide +kernel
def certificate : GluePhysical.Stencil 15 6 5 (layout 6) ArchiveCore15.loc where
  outside := outside
  positions := old
  root := 0
  separate := by decide
  paths := paths
  projections := by decide +kernel
  connects := by decide +kernel
  spans := (inverse E A U V back extAxis oldAxis).1
  unique := (inverse E A U V back extAxis oldAxis).2
end R06

namespace R07
private def outside : Fin 6→Fin 15 := ![2,4,6,8,10,12]
private def old : Fin 5 ↪ Fin (layout 7).count := ⟨![1,2,3,4,5],by decide⟩
private def paths : Fin 5→MarkedCycles.Witness := ![⟨12,258⟩,⟨16,8⟩,⟨4,4⟩,⟨132,10⟩,⟨260,11⟩]
private def E (j : Fin 6) := GlueChart.slot 15 (outside j)
private def A (j : Fin 5) := vector (paths j).frequency
private def uax : Fin 6→Code := ![16,32,64,128,512,1024]
private def vax : Fin 5→Code := ![256,1498,1124,1443,1777]
private def U := GlueBasis.read (fun j=>vector (uax j))
private def V := GlueBasis.read (fun j=>vector (vax j))
private theorem back : ∀ i : Fin 11,synth E (U (coordinate i))+synth A (V (coordinate i))=(coordinate i : Q) := by decide +kernel
private theorem extAxis : ∀ i : Fin 6,U (synth E (coordinate i))=coordinate i := by decide +kernel
private theorem oldAxis : ∀ i : Fin 5,U (synth A (coordinate i))=0 := by decide +kernel
def certificate : GluePhysical.Stencil 15 6 5 (layout 7) ArchiveCore15.loc where
  outside := outside
  positions := old
  root := 0
  separate := by decide
  paths := paths
  projections := by decide +kernel
  connects := by decide +kernel
  spans := (inverse E A U V back extAxis oldAxis).1
  unique := (inverse E A U V back extAxis oldAxis).2
end R07

end Levine.RankSeven.Data.Core15.CoordinateData
