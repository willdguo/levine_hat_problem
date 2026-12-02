import Levine.ProfileScreen
import Levine.TerminalCatalogue

/-! The nine competing graphs and ten remaining core graphs are given in
catalogue order. On a fixed old triangle only one of their normal masks
can contain all three repeated sides. -/

namespace Levine.OldProfile

open Terminal FiniteGame Anchor CutSpace

set_option maxRecDepth 4096
set_option maxHeartbeats 1500000

private def screen00 : Screen where
  row := ⟨183,[13107, 20481, 19662, 4, 680, 80, 1280, 10240]⟩
  size := 8
  edge := ![(0,1),(0,2),(3,2),(2,4),(5,0),(4,0),(2,5),(2,4),(6,0),(4,0),(2,6),(7,2),(0,1),(0,7),(1,2)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,10242,0,0,24577,0,0,0],
    ![10242,0,0,0,0,0,0,0],
    ![0,0,0,0,7,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![24577,0,7,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen01 : Screen where
  row := ⟨0,[26214, 6585, 8385, 10, 4, 16656, 2560, 5120]⟩
  size := 8
  edge := ![(1,2),(0,3),(0,4),(1,3),(1,5),(0,1),(0,2),(1,2),(1,5),(0,6),(0,7),(1,6),(1,7),(0,2),(0,5)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,0,5152,0,0,0,0,0],
    ![0,0,42,0,0,20482,0,0],
    ![5152,42,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,20482,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen02 : Screen where
  row := ⟨474,[20481, 7779, 24990, 4, 680, 80, 1280, 10240]⟩
  size := 8
  edge := ![(0,1),(2,1),(3,2),(4,2),(2,5),(4,1),(1,5),(4,2),(2,6),(4,1),(1,6),(1,7),(0,1),(2,7),(0,2)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,10242,0,0,0,0,0,0],
    ![10242,0,0,0,24577,0,0,0],
    ![0,0,0,0,7,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,24577,7,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen03 : Screen where
  row := ⟨0,[26214, 6585, 8385, 10, 4, 16, 16640, 2560, 5120]⟩
  size := 9
  edge := ![(1,2),(0,3),(0,4),(1,3),(1,5),(0,1),(0,2),(1,2),(1,6),(0,7),(0,8),(1,7),(1,8),(0,2),(0,6)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,0,5152,0,0,0,0,0,0],
    ![0,0,42,0,0,0,0,0,0],
    ![5152,42,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen04 : Screen where
  row := ⟨400,[21841, 10949, 26146, 6158, 440]⟩
  size := 5
  edge := ![(0,1),(3,2),(3,1),(3,4),(0,4),(4,2),(0,1),(1,4),(0,4),(1,2),(0,2),(1,3),(0,3),(1,2),(0,2)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,8352,772,0,20482],
    ![8352,0,1537,18436,0],
    ![772,1537,0,0,0],
    ![0,18436,0,0,0],
    ![20482,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen05 : Screen where
  row := ⟨768,[1, 6555, 26214, 20, 40, 64, 640, 1280, 10240, 20480]⟩
  size := 10
  edge := ![(1,0),(2,1),(2,3),(1,4),(1,3),(2,4),(2,5),(1,6),(1,7),(2,6),(2,7),(1,8),(1,9),(2,8),(2,9)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen06 : Screen where
  row := ⟨394,[1281, 13107, 19662, 4, 40, 16, 64, 640, 10240, 20480]⟩
  size := 10
  edge := ![(0,1),(2,1),(3,2),(2,4),(1,5),(1,4),(2,6),(7,2),(0,1),(7,1),(0,2),(2,8),(1,9),(1,8),(2,9)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,42,0,0,0,0,0,0,0,0],
    ![42,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen07 : Screen where
  row := ⟨138,[1281, 6555, 26214, 4, 40, 16, 64, 640, 10240, 20480]⟩
  size := 10
  edge := ![(0,1),(1,2),(3,2),(1,4),(1,5),(2,4),(2,6),(7,1),(0,1),(7,2),(0,2),(1,8),(1,9),(2,8),(2,9)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,42,0,0,0,0,0,0,0,0],
    ![42,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen08 : Screen where
  row := ⟨768,[1, 6555, 26214, 4, 40, 16, 64, 640, 1280, 10240, 20480]⟩
  size := 11
  edge := ![(1,0),(2,1),(2,3),(1,4),(1,5),(2,4),(2,6),(1,7),(1,8),(2,7),(2,8),(1,9),(1,10),(2,9),(2,10)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen09 : Screen where
  row := ⟨0,[26214, 22713, 8385, 266, 20, 5376, 2560]⟩
  size := 7
  edge := ![(1,2),(0,3),(0,4),(1,3),(1,4),(0,1),(0,2),(1,2),(3,5),(0,6),(0,5),(1,6),(1,5),(0,2),(0,1)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,16672,5152,0,0,0,0],
    ![16672,0,42,0,0,0,0],
    ![5152,42,0,0,0,0,0],
    ![0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen10 : Screen where
  row := ⟨464,[21841, 10945, 6174, 24614, 1960]⟩
  size := 5
  edge := ![(0,1),(3,2),(3,2),(4,2),(0,2),(4,3),(0,1),(1,4),(0,4),(1,4),(0,4),(1,2),(0,2),(1,3),(0,3)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,8352,82,0,4360],
    ![8352,0,0,0,25],
    ![82,0,0,2184,0],
    ![0,0,2184,0,0],
    ![4360,25,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen11 : Screen where
  row := ⟨1,[21765, 24718, 10833, 6370, 1848]⟩
  size := 5
  edge := ![(0,2),(1,3),(0,1),(1,4),(2,4),(3,4),(2,3),(1,3),(0,4),(2,4),(0,4),(3,2),(0,3),(1,2),(0,1)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,18436,0,0,4360],
    ![18436,0,0,25,0],
    ![0,0,0,12292,16912],
    ![0,25,12292,0,0],
    ![4360,0,16912,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen12 : Screen where
  row := ⟨257,[21765, 6246, 10945, 24858, 1720]⟩
  size := 5
  edge := ![(0,2),(3,1),(0,1),(3,4),(3,4),(1,4),(1,2),(2,4),(0,3),(2,4),(0,4),(2,1),(0,1),(2,3),(0,3)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,3136,0,16672,0],
    ![3136,0,12292,0,0],
    ![0,12292,0,0,25],
    ![16672,0,0,0,642],
    ![0,0,25,642,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen13 : Screen where
  row := ⟨0,[26214, 6585, 8385, 10, 20, 16640, 2560, 5120]⟩
  size := 8
  edge := ![(1,2),(0,3),(0,4),(1,3),(1,4),(0,1),(0,2),(1,2),(1,5),(0,6),(0,7),(1,6),(1,7),(0,2),(0,5)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,0,5152,0,0,0,0,0],
    ![0,0,42,0,0,0,0,0],
    ![5152,42,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen14 : Screen where
  row := ⟨0,[26214, 6585, 65, 10, 20, 8320, 16640, 2560, 5120]⟩
  size := 9
  edge := ![(1,2),(0,3),(0,4),(1,3),(1,4),(0,1),(0,2),(1,5),(1,6),(0,7),(0,8),(1,7),(1,8),(0,5),(0,6)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen15 : Screen where
  row := ⟨0,[26214, 6585, 81, 14, 8320, 16640, 2560, 5120]⟩
  size := 8
  edge := ![(1,2),(0,3),(0,3),(1,3),(1,2),(0,1),(0,2),(1,4),(1,5),(0,6),(0,7),(1,6),(1,7),(0,4),(0,5)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,0,0,2184,0,0,0,0],
    ![0,0,642,0,0,0,0,0],
    ![0,642,0,0,0,0,0,0],
    ![2184,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen16 : Screen where
  row := ⟨0,[26214, 6585, 81, 10, 4, 8320, 16640, 2560, 5120]⟩
  size := 9
  edge := ![(1,2),(0,3),(0,4),(1,3),(1,2),(0,1),(0,2),(1,5),(1,6),(0,7),(0,8),(1,7),(1,8),(0,5),(0,6)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,0,0,0,0,0,0,0,0],
    ![0,0,642,0,0,0,0,0,0],
    ![0,642,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen17 : Screen where
  row := ⟨0,[26214, 6585, 69, 10, 16, 8320, 16640, 2560, 5120]⟩
  size := 9
  edge := ![(1,2),(0,3),(0,2),(1,3),(1,4),(0,1),(0,2),(1,5),(1,6),(0,7),(0,8),(1,7),(1,8),(0,5),(0,6)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,0,1156,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![1156,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screen18 : Screen where
  row := ⟨0,[26214, 6585, 65, 10, 4, 16, 8320, 16640, 2560, 5120]⟩
  size := 10
  edge := ![(1,2),(0,3),(0,4),(1,3),(1,5),(0,1),(0,2),(1,6),(1,7),(0,8),(0,9),(1,8),(1,9),(0,6),(0,7)]
  size_eq := rfl
  decode := by decide
  normals := ![![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0],
    ![0,0,0,0,0,0,0,0,0,0]]
  symmetric := by decide +kernel
  contains := by decide +kernel
  shared := by decide +kernel

private def screens : List Screen := [screen00,screen01,screen02,screen03,screen04,screen05,screen06,screen07,screen08,screen09,screen10,screen11,screen12,screen13,screen14,screen15,screen16,screen17,screen18]

private theorem catalogue_eq : screens.map Screen.row = Catalogue.competing ++ Catalogue.cores := rfl

/-- The ten graphs left after all nine competing records have been
excluded. The index agrees with the order of `Catalogue.cores`. -/
def coreScreen : Fin 10 → Screen := ![screen09,screen10,screen11,screen12,screen13,
  screen14,screen15,screen16,screen17,screen18]

theorem core_rows : (List.finRange 10).map (fun k => (coreScreen k).row) = Catalogue.cores := rfl

/-- If a repeated triangle occurs on some high extension, then a second
extension of its anchor can match only the seven-hat record among the
nineteen nontriangle candidates. Its old normal has catalogue number six. -/
theorem only_seven_on_same_anchor {n : ℕ} (hn : 0<n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y z : Observations n)
    (hT : Maximizes (halfRange hn g) T) (hy : 16/5 < exterior (halfRange hn g) T y)
    (R : Triangle.RepeatedRealization hn g T y) {row : Signature}
    (hr : row ∈ Catalogue.competing ∨ row ∈ Catalogue.cores) (d : GraphRelabel.Change)
    (occ : let i := OrderedChart.head hn g (extend T z)
           let j := OrderedChart.tail hn g (extend T z)
           row.Realizes (d.head i j) (d.head j i)) : row = seven ∧ (Triangle.oldSlot d).val = 5 := by
  have hm : row ∈ screens.map Screen.row := by rw [catalogue_eq,List.mem_append]; exact hr
  obtain ⟨p,_,rfl⟩ := List.mem_map.mp hm
  exact p.from_fixed_triangle hn g T z d occ (fixed_profile R hT hy)

end Levine.OldProfile
