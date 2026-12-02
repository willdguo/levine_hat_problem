import Levine.FiveHatThirdJointBlocks.Group13

set_option maxRecDepth 8192
set_option maxHeartbeats 16000000

namespace Levine.FiveHats.Third.Mixed.Checked

private theorem per_group (q : Fin 14) (i : Fin 16) : Facts (index q i) ∧ Alignment (index q i) := by
  fin_cases q
  · exact ⟨facts_0 i,align_0 i⟩
  · exact ⟨facts_1 i,align_1 i⟩
  · exact ⟨facts_2 i,align_2 i⟩
  · exact ⟨facts_3 i,align_3 i⟩
  · exact ⟨facts_4 i,align_4 i⟩
  · exact ⟨facts_5 i,align_5 i⟩
  · exact ⟨facts_6 i,align_6 i⟩
  · exact ⟨facts_7 i,align_7 i⟩
  · exact ⟨facts_8 i,align_8 i⟩
  · exact ⟨facts_9 i,align_9 i⟩
  · exact ⟨facts_10 i,align_10 i⟩
  · exact ⟨facts_11 i,align_11 i⟩
  · exact ⟨facts_12 i,align_12 i⟩
  · exact ⟨facts_13 i,align_13 i⟩

private theorem all_cases (k : Case) : Facts k ∧ Alignment k := by
  let q : Fin 14 := ⟨k.val/16,by omega⟩
  let i : Fin 16 := ⟨k.val%16,Nat.mod_lt _ (by decide)⟩
  have hi : index q i=k := Fin.ext (by simp only [index,q,i];omega)
  exact hi ▸ per_group q i

theorem verified : Checks where
  localRow := by
    intro s t
    fin_cases s <;> fin_cases t
    · exact local_0_0
    · exact local_0_1
    · exact local_0_2
    · exact local_0_3
    · exact local_0_4
    · exact local_0_5
    · exact local_0_6
    · exact local_0_7
    · exact local_0_8
    · exact local_0_9
    · exact local_0_10
    · exact local_0_11
    · exact local_0_12
    · exact local_0_13
    · exact local_0_14
    · exact local_1_0
    · exact local_1_1
    · exact local_1_2
    · exact local_1_3
    · exact local_1_4
    · exact local_1_5
    · exact local_1_6
    · exact local_1_7
    · exact local_1_8
    · exact local_1_9
    · exact local_1_10
    · exact local_1_11
    · exact local_1_12
    · exact local_1_13
    · exact local_1_14
    · exact local_2_0
    · exact local_2_1
    · exact local_2_2
    · exact local_2_3
    · exact local_2_4
    · exact local_2_5
    · exact local_2_6
    · exact local_2_7
    · exact local_2_8
    · exact local_2_9
    · exact local_2_10
    · exact local_2_11
    · exact local_2_12
    · exact local_2_13
    · exact local_2_14
  inverse := by
    intro d
    fin_cases d
    · exact inv_0
    · exact inv_1
    · exact inv_2
    · exact inv_3
    · exact inv_4
    · exact inv_5
    · exact inv_6
    · exact inv_7
    · exact inv_8
    · exact inv_9
    · exact inv_10
    · exact inv_11
    · exact inv_12
    · exact inv_13
    · exact inv_14
    · exact inv_15
    · exact inv_16
    · exact inv_17
    · exact inv_18
    · exact inv_19
    · exact inv_20
    · exact inv_21
    · exact inv_22
    · exact inv_23
    · exact inv_24
    · exact inv_25
    · exact inv_26
    · exact inv_27
    · exact inv_28
    · exact inv_29
    · exact inv_30
    · exact inv_31
    · exact inv_32
    · exact inv_33
    · exact inv_34
    · exact inv_35
    · exact inv_36
    · exact inv_37
    · exact inv_38
    · exact inv_39
    · exact inv_40
    · exact inv_41
    · exact inv_42
    · exact inv_43
    · exact inv_44
    · exact inv_45
    · exact inv_46
    · exact inv_47
    · exact inv_48
    · exact inv_49
    · exact inv_50
    · exact inv_51
    · exact inv_52
    · exact inv_53
    · exact inv_54
    · exact inv_55
    · exact inv_56
    · exact inv_57
    · exact inv_58
    · exact inv_59
    · exact inv_60
    · exact inv_61
    · exact inv_62
    · exact inv_63
    · exact inv_64
    · exact inv_65
    · exact inv_66
    · exact inv_67
    · exact inv_68
    · exact inv_69
    · exact inv_70
    · exact inv_71
    · exact inv_72
    · exact inv_73
    · exact inv_74
    · exact inv_75
    · exact inv_76
    · exact inv_77
    · exact inv_78
    · exact inv_79
    · exact inv_80
    · exact inv_81
    · exact inv_82
    · exact inv_83
    · exact inv_84
    · exact inv_85
    · exact inv_86
    · exact inv_87
    · exact inv_88
    · exact inv_89
    · exact inv_90
    · exact inv_91
    · exact inv_92
    · exact inv_93
    · exact inv_94
    · exact inv_95
    · exact inv_96
    · exact inv_97
    · exact inv_98
    · exact inv_99
    · exact inv_100
    · exact inv_101
    · exact inv_102
    · exact inv_103
    · exact inv_104
    · exact inv_105
    · exact inv_106
    · exact inv_107
    · exact inv_108
    · exact inv_109
    · exact inv_110
    · exact inv_111
    · exact inv_112
    · exact inv_113
    · exact inv_114
    · exact inv_115
  cases k := (all_cases k).1
  support := by
    intro k
    fin_cases k
    · exact support_0
    · exact support_1
    · exact support_2
    · exact support_3
    · exact support_4
    · exact support_5
    · exact support_6
    · exact support_7
    · exact support_8
    · exact support_9
    · exact support_10
    · exact support_11
    · exact support_12
    · exact support_13
    · exact support_14
    · exact support_15
    · exact support_16
  align k := (all_cases k).2

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

theorem verified : Checks where
  ranks := by
    intro i
    fin_cases i
    · exact ranks_0
    · exact ranks_1
    · exact ranks_2
    · exact ranks_3
    · exact ranks_4
    · exact ranks_5
    · exact ranks_6
  raw := by
    intro i
    fin_cases i
    · exact raw_0
    · exact raw_1
    · exact raw_2
    · exact raw_3
    · exact raw_4
    · exact raw_5
    · exact raw_6
    · exact raw_7
    · exact raw_8
    · exact raw_9
    · exact raw_10
    · exact raw_11
    · exact raw_12
    · exact raw_13
  hash := by
    intro i
    fin_cases i
    · exact hash_0
    · exact hash_1
    · exact hash_2
    · exact hash_3
    · exact hash_4
    · exact hash_5
    · exact hash_6
    · exact hash_7
    · exact hash_8
    · exact hash_9
    · exact hash_10
    · exact hash_11
    · exact hash_12
    · exact hash_13
  candidates := by
    intro i
    fin_cases i
    · exact candidates_0
    · exact candidates_1
    · exact candidates_2
    · exact candidates_3
  positions := by
    intro i
    fin_cases i
    · exact positions_0
    · exact positions_1
    · exact positions_2
    · exact positions_3
  directions := by
    intro i
    fin_cases i
    · exact directions_0
    · exact directions_1
    · exact directions_2
    · exact directions_3

end Levine.FiveHats.Third.Mixed.Roster
