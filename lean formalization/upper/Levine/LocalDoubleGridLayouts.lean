import Levine.LocalDoubleGrid

/-! These lists describe permutations of digit addresses. Verifying
their action suffices for all prices, charts and low-bit labels. -/
namespace Levine.LocalDoubleCut.Grid

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def grid4 : Layout 4 where
  rotate := [(0,4), (4,0), (0,4), (1,5), (5,1), (1,5), (2,6), (6,2), (2,6), (3,7), (7,3), (3,7)]
  transpose := [(0,4), (4,0), (0,4), (1,5), (5,1), (1,5), (2,6), (6,2), (2,6), (3,7), (7,3), (3,7)]
  cross := [(4,0), (5,1), (6,2), (7,3)]

theorem layout4 : Correct grid4 where
  short := by decide
  square := by decide
  rotate := by decide +kernel
  transpose := by decide +kernel
  cross := by decide +kernel

def grid5 : Layout 5 where
  rotate := [(0,5), (5,0), (0,5), (1,6), (6,1), (1,6), (2,7), (7,2), (2,7), (3,8), (8,3), (3,8), (4,5), (5,4), (4,5), (5,6), (6,5), (5,6), (6,7), (7,6), (6,7), (7,8), (8,7), (7,8)]
  transpose := [(0,5), (5,0), (0,5), (1,6), (6,1), (1,6), (2,7), (7,2), (2,7), (3,8), (8,3), (3,8), (4,9), (9,4), (4,9)]
  cross := [(5,0), (6,1), (7,2), (8,3), (9,4)]

theorem layout5 : Correct grid5 where
  short := by decide
  square := by decide
  rotate := by decide +kernel
  transpose := by decide +kernel
  cross := by decide +kernel

end Levine.LocalDoubleCut.Grid
