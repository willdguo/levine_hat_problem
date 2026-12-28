import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Plan

namespace Levine.ChartWalshPrice.Mixed5_2070

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def minorData000 : List (Pivot.Minor 5) := [
  ⟨⟨![469, 277, 108, 160], ![5, 8, 7, 6], [1, 13, 2, 12]⟩, [128]⟩,
  ⟨⟨![256, 481, 169, 504], ![5, 9, 10, 6], [1, 3, 8]⟩, [16, 456, 472]⟩
]

def minorData002 : List (Pivot.Minor 5) := [
  ⟨⟨![196, 352, 416, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [160, 320, 480]⟩,
  ⟨⟨![252, 437, 504, 80], ![4, 9, 12, 5], [13, 11, 10]⟩, [16, 204, 220]⟩
]

def minorData004 : List (Pivot.Minor 5) := [
  ⟨⟨![260, 277, 108, 299], ![4, 14, 9, 1], [5, 11, 2]⟩, [204, 292, 488]⟩,
  ⟨⟨![328, 175, 504, 252], ![10, 13, 6, 4], [5, 11, 8]⟩, [16, 292, 308]⟩
]

def minorData006 : List (Pivot.Minor 5) := [
  ⟨⟨![260, 253, 108, 195], ![4, 14, 9, 1], [5, 11, 2]⟩, [204, 292, 488]⟩,
  ⟨⟨![260, 473, 108, 487], ![4, 14, 9, 1], [5, 11, 2]⟩, [204, 292, 488]⟩
]

def minorData008 : List (Pivot.Minor 5) := [
  ⟨⟨![252, 420, 428, 150], ![2, 9, 13, 1], [0, 6, 5]⟩, [236, 292, 456]⟩,
  ⟨⟨![411, 211, 504, 252], ![9, 10, 6, 4], [14, 5, 11]⟩, [16, 292, 308]⟩
]

def minorData010 : List (Pivot.Minor 5) := [
  ⟨⟨![67, 33, 17, 487], ![9, 2, 6, 3], [11, 7, 5]⟩, [49, 195, 242]⟩,
  ⟨⟨![100, 352, 416, 8], ![3, 4, 5, 7], [0, 1, 2]⟩, [160, 320, 480]⟩
]

end Levine.ChartWalshPrice.Mixed5_2070
