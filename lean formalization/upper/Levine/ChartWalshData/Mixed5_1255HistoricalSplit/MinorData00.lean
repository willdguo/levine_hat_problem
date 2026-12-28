import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Plan

namespace Levine.ChartWalshPrice.Mixed5_1255

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def minorData000 : List (Pivot.Minor 5) := [
  ⟨⟨![36, 448, 352, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![292, 192, 352, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData002 : List (Pivot.Minor 5) := [
  ⟨⟨![420, 448, 224, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![406, 225, 112, 35], ![3, 14, 6, 8], [7, 10, 11]⟩, [16, 32, 48]⟩
]

def minorData004 : List (Pivot.Minor 5) := [
  ⟨⟨![406, 241, 112, 35], ![3, 14, 6, 8], [7, 10, 11]⟩, [16, 32, 48]⟩,
  ⟨⟨![164, 448, 352, 136], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData006 : List (Pivot.Minor 5) := [
  ⟨⟨![420, 448, 352, 392], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![164, 448, 224, 264], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData008 : List (Pivot.Minor 5) := [
  ⟨⟨![292, 448, 352, 264], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![36, 192, 352, 264], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData010 : List (Pivot.Minor 5) := [
  ⟨⟨![282, 352, 36, 236], ![1, 8, 14, 4], [10, 0, 2]⟩, [96, 172, 204]⟩,
  ⟨⟨![282, 352, 68, 236], ![1, 8, 14, 4], [10, 0, 2]⟩, [96, 172, 204]⟩
]

end Levine.ChartWalshPrice.Mixed5_1255
