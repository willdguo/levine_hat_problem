import Levine.ChartWalshData.Mixed5_463HistoricalSplit.Plan

namespace Levine.ChartWalshPrice.Mixed5_463

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def minorData000 : List (Pivot.Minor 5) := [
  ⟨⟨![262, 160, 432, 452], ![1, 9, 11, 13], [6, 0, 7]⟩, [16, 32, 48]⟩,
  ⟨⟨![227, 218, 210, 160], ![6, 7, 14, 4], [5, 2, 3]⟩, [128, 256, 384]⟩
]

def minorData002 : List (Pivot.Minor 5) := [
  ⟨⟨![227, 90, 82, 160], ![6, 7, 14, 4], [5, 2, 3]⟩, [128, 256, 384]⟩,
  ⟨⟨![122, 263, 172, 310], ![4, 14, 5, 10], [13, 2, 9]⟩, [90, 182, 236]⟩
]

def minorData004 : List (Pivot.Minor 5) := [
  ⟨⟨![385, 135, 49, 96], ![2, 3, 8, 5], [9, 13, 7]⟩, [32, 401, 433]⟩,
  ⟨⟨![417, 135, 49, 96], ![2, 3, 8, 5], [9, 13, 7]⟩, [32, 401, 433]⟩
]

def minorData006 : List (Pivot.Minor 5) := [
  ⟨⟨![100, 288, 448, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![506, 136, 25, 96], ![10, 14, 9, 5], [8, 3, 2]⟩, [32, 281, 313]⟩
]

def minorData008 : List (Pivot.Minor 5) := [
  ⟨⟨![484, 160, 448, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![80, 231, 448, 433], ![2, 3, 8, 12], [9, 13, 7]⟩, [32, 64, 96]⟩
]

def minorData010 : List (Pivot.Minor 5) := [
  ⟨⟨![501, 459, 220, 172], ![13, 1, 2, 5], [9, 10, 11]⟩, [32, 204, 236]⟩,
  ⟨⟨![422, 241, 128, 272], ![3, 14, 10, 11], [4, 7, 6]⟩, [16, 35, 51]⟩
]

end Levine.ChartWalshPrice.Mixed5_463
