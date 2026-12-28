import Levine.ChartWalshData.Mixed5_2370HistoricalSplit.Plan

namespace Levine.ChartWalshPrice.Mixed5_2370

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def minorData000 : List (Pivot.Minor 5) := [
  ⟨⟨![164, 320, 480, 8], ![3, 4, 6, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![196, 160, 96, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 352, 480]⟩
]

def minorData002 : List (Pivot.Minor 5) := [
  ⟨⟨![196, 160, 384, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 352, 480]⟩,
  ⟨⟨![164, 192, 480, 8], ![3, 4, 6, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData004 : List (Pivot.Minor 5) := [
  ⟨⟨![68, 160, 96, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 352, 480]⟩,
  ⟨⟨![256, 29, 225, 416], ![10, 3, 2, 6], [11, 1, 8]⟩, [241, 369, 384]⟩
]

def minorData006 : List (Pivot.Minor 5) := [
  ⟨⟨![36, 192, 352, 8], ![3, 4, 6, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![292, 192, 352, 8], ![3, 4, 6, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData008 : List (Pivot.Minor 5) := [
  ⟨⟨![292, 448, 352, 8], ![3, 4, 6, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![68, 448, 224, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 352, 480]⟩
]

def minorData010 : List (Pivot.Minor 5) := [
  ⟨⟨![36, 448, 352, 8], ![3, 4, 6, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![68, 160, 256, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [128, 352, 480]⟩
]

end Levine.ChartWalshPrice.Mixed5_2370
