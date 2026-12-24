import Levine.ChartWalshData.SignedPivot6_8Parts.Part095

namespace Levine.ChartWalshPrice.SignedPivot6_8

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [14], addr1⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [0], addr3⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [0], addr16⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [0], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [0], addr20⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [0], addr24⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [0], addr52⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1f500000048010000470200004604000045080000441000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004320]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1, 2, 1, 3, 0, 1, 0, 3, 1, 2], [(6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (2, 1), (2, 0), (1, 2), (2, 1), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_8
