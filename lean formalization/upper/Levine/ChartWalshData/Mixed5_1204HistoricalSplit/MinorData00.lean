import Levine.ChartWalshData.Mixed5_1204HistoricalSplit.Plan

namespace Levine.ChartWalshPrice.Mixed5_1204

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def minorData000 : List (Pivot.Minor 5) := [
  ⟨⟨![292, 448, 224, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![339, 240, 149, 368], ![1, 10, 11, 9], [14, 7, 4]⟩, [16, 96, 112]⟩
]

def minorData002 : List (Pivot.Minor 5) := [
  ⟨⟨![292, 320, 96, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![484, 480, 136, 128], ![3, 5, 7, 8], [0, 1, 2]⟩, [64, 384, 448]⟩
]

def minorData004 : List (Pivot.Minor 5) := [
  ⟨⟨![420, 64, 480, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![292, 64, 352, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData006 : List (Pivot.Minor 5) := [
  ⟨⟨![292, 192, 480, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![420, 416, 136, 128], ![3, 4, 7, 8], [0, 1, 2]⟩, [96, 384, 480]⟩
]

def minorData008 : List (Pivot.Minor 5) := [
  ⟨⟨![36, 448, 480, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![164, 320, 480, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData010 : List (Pivot.Minor 5) := [
  ⟨⟨![373, 480, 236, 323], ![11, 13, 4, 1], [14, 8, 2]⟩, [96, 172, 204]⟩,
  ⟨⟨![292, 320, 224, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

end Levine.ChartWalshPrice.Mixed5_1204
