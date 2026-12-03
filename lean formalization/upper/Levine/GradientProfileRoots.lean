import Levine.GradientBracketData.G00
import Levine.GradientBracketData.G06
import Levine.GradientBracketData.G12
import Levine.GradientBracketData.G18
import Levine.GradientBracketData.G24
import Levine.GradientBracketData.G30
import Levine.GradientBracketData.G36
import Levine.GradientBracketData.G42
import Levine.Quotient.CensusBoolean

/-! The 46 support representatives and their signed distance ranges. Each
entry controls every one of the 1,024 normalized orientations. -/

namespace Levine.GradientProfileRoots

open GradientPacked GradientBrackets GradientBrackets.Data

set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 24000000

private def record : Fin 46→ℕ×Planes := ![(0,range0),(1,range1),(3,range2),(7,range3),(11,range4),(15,range5),(30,range6),(31,range7),(63,range8),(127,range9),(139,range10),(143,range11),(158,range12),(159,range13),(191,range14),(255,range15),(414,range16),(415,range17),(427,range18),(428,range19),(429,range20),(431,range21),(446,range22),(447,range23),(510,range24),(511,range25),(955,range26),(959,range27),(1016,range28),(1017,range29),(1019,range30),(1023,range31),(2040,range32),(2041,range33),(2043,range34),(2047,range35),(3007,range36),(3038,range37),(3039,range38),(3071,range39),(4091,range40),(4095,range41),(8190,range42),(8191,range43),(16383,range44),(32767,range45)]

def tables : List (ℕ×Planes) := List.ofFn record

private theorem record_upper (j : Fin 46) : Upper (record j).1 (record j).2 := by
  fin_cases j
  · exact upper0
  · exact upper1
  · exact upper2
  · exact upper3
  · exact upper4
  · exact upper5
  · exact upper6
  · exact upper7
  · exact upper8
  · exact upper9
  · exact upper10
  · exact upper11
  · exact upper12
  · exact upper13
  · exact upper14
  · exact upper15
  · exact upper16
  · exact upper17
  · exact upper18
  · exact upper19
  · exact upper20
  · exact upper21
  · exact upper22
  · exact upper23
  · exact upper24
  · exact upper25
  · exact upper26
  · exact upper27
  · exact upper28
  · exact upper29
  · exact upper30
  · exact upper31
  · exact upper32
  · exact upper33
  · exact upper34
  · exact upper35
  · exact upper36
  · exact upper37
  · exact upper38
  · exact upper39
  · exact upper40
  · exact upper41
  · exact upper42
  · exact upper43
  · exact upper44
  · exact upper45

theorem upper {c : ℕ} {p : Planes} (h : (c,p) ∈ tables) (z : Fin 1024) :
    GradientMask.distanceRange c (GradientMask.pack (CensusOrientation.bitRepresentative z)) ≤
      (SpaceCensus.Packed.value p (code z) : ℤ) := by
  obtain ⟨j,hj⟩ := List.mem_ofFn.mp h
  have h := record_upper j
  rw [hj] at h
  exact h z

end Levine.GradientProfileRoots
