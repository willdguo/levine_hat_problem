import Levine.ChartWalshData.Mixed5_1204HistoricalSplit.MinorData01

namespace Levine.ChartWalshPrice.Mixed5_1204

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def minorData024 : List (Pivot.Minor 5) := [
  ⟨⟨![36, 64, 352, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![36, 64, 480, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData026 : List (Pivot.Minor 5) := [
  ⟨⟨![259, 165, 432, 80], ![1, 11, 9, 6], [14, 8, 7]⟩, [16, 32, 48]⟩,
  ⟨⟨![292, 320, 352, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData028 : List (Pivot.Minor 5) := [
  ⟨⟨![292, 192, 480, 392], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![292, 192, 480, 264], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData030 : List (Pivot.Minor 5) := [
  ⟨⟨![164, 448, 352, 136], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![292, 192, 480, 136], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData032 : List (Pivot.Minor 5) := [
  ⟨⟨![420, 192, 352, 136], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![164, 320, 480, 136], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData034 : List (Pivot.Minor 5) := [
  ⟨⟨![164, 320, 480, 264], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![172, 328, 480, 256], ![3, 4, 5, 8], [0, 1, 2]⟩, [136, 264, 384]⟩
]

end Levine.ChartWalshPrice.Mixed5_1204
