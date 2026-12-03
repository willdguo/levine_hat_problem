import Levine.BookJoint.Axis0Left000
import Levine.BookJoint.Axis0Left002
import Levine.BookJoint.Axis0Left009
import Levine.BookJoint.Axis0Left021
import Levine.BookJoint.Axis0Left022
import Levine.BookJoint.Axis0Left023
import Levine.BookJoint.Axis0Left027
import Levine.BookJoint.Axis0Left036
import Levine.BookJoint.Axis0Left064
import Levine.BookJoint.Axis0Left065
import Levine.BookJoint.Axis0Left073
import Levine.BookJoint.Axis0Left074
import Levine.BookJoint.Axis0Left106
import Levine.BookJoint.Axis0Left108
import Levine.BookJoint.Axis0Left114
import Levine.BookJoint.Axis0Left115
import Levine.BookJoint.Axis0Left148
import Levine.BookJoint.Axis0Left152
import Levine.BookJoint.Axis1Left000
import Levine.BookJoint.Axis1Left021
import Levine.BookJoint.Axis1Left022
import Levine.BookJoint.Axis1Left064
import Levine.BookJoint.Axis1Left106
import Levine.BookJoint.Axis1Left148
import Levine.BookJoint.Axis2Left000
import Levine.BookJoint.Axis2Left001
import Levine.BookJoint.Axis2Left004
import Levine.BookJoint.Axis2Left021
import Levine.BookJoint.Axis2Left022
import Levine.BookJoint.Axis2Left024
import Levine.BookJoint.Axis2Left025
import Levine.BookJoint.Axis2Left027
import Levine.BookJoint.Axis2Left064
import Levine.BookJoint.Axis2Left065
import Levine.BookJoint.Axis2Left066
import Levine.BookJoint.Axis2Left068
import Levine.BookJoint.Axis2Left106
import Levine.BookJoint.Axis2Left108
import Levine.BookJoint.Axis2Left115
import Levine.BookJoint.Axis2Left116
import Levine.BookJoint.Axis2Left148
import Levine.BookJoint.Axis2Left149
import Levine.BookSingles.Complete

namespace Levine.BookPair.Joint

private theorem first0 : ∀ i : Fin 155,(Singles.template 0 i).first=true → i=0 ∨ i=2 ∨ i=9 ∨ i=21 ∨ i=22 ∨ i=23 ∨ i=27 ∨ i=36 ∨ i=64 ∨ i=65 ∨ i=73 ∨ i=74 ∨ i=106 ∨ i=108 ∨ i=114 ∨ i=115 ∨ i=148 ∨ i=152 := by decide +kernel
private theorem axis0 (i j : Fin 155) : run 0 i j=true := by
  by_cases h : (Singles.template 0 i).first=true
  · rcases first0 i h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact checked0_0 j
    · exact checked0_2 j
    · exact checked0_9 j
    · exact checked0_21 j
    · exact checked0_22 j
    · exact checked0_23 j
    · exact checked0_27 j
    · exact checked0_36 j
    · exact checked0_64 j
    · exact checked0_65 j
    · exact checked0_73 j
    · exact checked0_74 j
    · exact checked0_106 j
    · exact checked0_108 j
    · exact checked0_114 j
    · exact checked0_115 j
    · exact checked0_148 j
    · exact checked0_152 j
  · simp [run,routeTest,Bool.eq_false_iff.mpr h]

private theorem first1 : ∀ i : Fin 155,(Singles.template 1 i).first=true → i=0 ∨ i=21 ∨ i=22 ∨ i=64 ∨ i=106 ∨ i=148 := by decide +kernel
private theorem axis1 (i j : Fin 155) : run 1 i j=true := by
  by_cases h : (Singles.template 1 i).first=true
  · rcases first1 i h with rfl|rfl|rfl|rfl|rfl|rfl
    · exact checked1_0 j
    · exact checked1_21 j
    · exact checked1_22 j
    · exact checked1_64 j
    · exact checked1_106 j
    · exact checked1_148 j
  · simp [run,routeTest,Bool.eq_false_iff.mpr h]

private theorem first2 : ∀ i : Fin 155,(Singles.template 2 i).first=true → i=0 ∨ i=1 ∨ i=4 ∨ i=21 ∨ i=22 ∨ i=24 ∨ i=25 ∨ i=27 ∨ i=64 ∨ i=65 ∨ i=66 ∨ i=68 ∨ i=106 ∨ i=108 ∨ i=115 ∨ i=116 ∨ i=148 ∨ i=149 := by decide +kernel
private theorem axis2 (i j : Fin 155) : run 2 i j=true := by
  by_cases h : (Singles.template 2 i).first=true
  · rcases first2 i h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact checked2_0 j
    · exact checked2_1 j
    · exact checked2_4 j
    · exact checked2_21 j
    · exact checked2_22 j
    · exact checked2_24 j
    · exact checked2_25 j
    · exact checked2_27 j
    · exact checked2_64 j
    · exact checked2_65 j
    · exact checked2_66 j
    · exact checked2_68 j
    · exact checked2_106 j
    · exact checked2_108 j
    · exact checked2_115 j
    · exact checked2_116 j
    · exact checked2_148 j
    · exact checked2_149 j
  · simp [run,routeTest,Bool.eq_false_iff.mpr h]

theorem covers : PlacementCoverage := by
  apply placement_of_routes Singles.menu Singles.template Singles.valid frame frames_valid receipt route
  intro a i j
  fin_cases a
  · exact axis0 i j
  · exact axis1 i j
  · exact axis2 i j

end Levine.BookPair.Joint
