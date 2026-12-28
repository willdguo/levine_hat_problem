import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Plan

namespace Levine.ChartWalshPrice.Mixed5_769

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def minorData000 : List (Pivot.Minor 5) := [
  ⟨⟨![452, 256, 192, 8], ![3, 5, 6, 7], [0, 1, 2]⟩, [32, 128, 160]⟩,
  ⟨⟨![292, 96, 320, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [64, 128, 192]⟩
]

def minorData002 : List (Pivot.Minor 5) := [
  ⟨⟨![153, 353, 112, 176], ![7, 14, 8, 11], [1, 3, 10]⟩, [16, 32, 48]⟩,
  ⟨⟨![294, 485, 341, 371], ![5, 4, 9, 10], [14, 8, 7]⟩, [16, 453, 469]⟩
]

def minorData004 : List (Pivot.Minor 5) := [
  ⟨⟨![484, 256, 192, 8], ![3, 5, 6, 7], [0, 1, 2]⟩, [32, 128, 160]⟩,
  ⟨⟨![484, 416, 192, 8], ![3, 4, 6, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData006 : List (Pivot.Minor 5) := [
  ⟨⟨![299, 153, 81, 332], ![9, 6, 12, 3], [2, 5, 8]⟩, [32, 395, 427]⟩,
  ⟨⟨![100, 288, 192, 8], ![3, 4, 6, 7], [0, 1, 2]⟩, [128, 256, 384]⟩
]

def minorData008 : List (Pivot.Minor 5) := [
  ⟨⟨![228, 416, 192, 8], ![3, 4, 6, 7], [0, 1, 2]⟩, [128, 256, 384]⟩,
  ⟨⟨![452, 384, 192, 8], ![3, 5, 6, 7], [0, 1, 2]⟩, [32, 128, 160]⟩
]

def minorData010 : List (Pivot.Minor 5) := [
  ⟨⟨![453, 233, 137, 216], ![3, 8, 4, 10], [9, 11, 1]⟩, [16, 169, 185]⟩,
  ⟨⟨![332, 96, 176, 292], ![13, 8, 2, 12], [0, 5, 1]⟩, [32, 128, 160]⟩
]

end Levine.ChartWalshPrice.Mixed5_769
