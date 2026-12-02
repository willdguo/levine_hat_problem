import Levine.RawPhysical.Tables
import Levine.LowUnsignedData

/-! Each of the eighty-four residual rank-two orientations is carried to a
published terminal record. A witness gives an invertible basis change,
an affine sign change, and an injection between the physical hat labels.
The checker compares all fifteen ordered pairs of endpoints. -/

namespace Levine.LowTerminal

open SpaceCensus.CensusTable

private structure Link where
  graph : Fin 5732
  orientation : Fin 1024
  target : Fin 477
  move : RawPhysical.Move

private def links : List Link := [
    ⟨7,0,4,⟨[],12,false,2438160⟩⟩,
    ⟨7,6,4,⟨[3,1,3,2,0,1,0,3,2,1,3],12,false,3482640⟩⟩,
    ⟨7,128,4,⟨[],12,false,2438145⟩⟩,
    ⟨7,134,4,⟨[3,1,3,2,0,1,0,3,2,1,3],12,false,3482625⟩⟩,
    ⟨24,0,0,⟨[],8,true,102974721⟩⟩,
    ⟨24,16,1,⟨[],8,true,102974721⟩⟩,
    ⟨24,32,1,⟨[],8,true,103957761⟩⟩,
    ⟨24,48,0,⟨[],8,true,103957761⟩⟩,
    ⟨24,128,0,⟨[],8,true,102974736⟩⟩,
    ⟨24,144,1,⟨[],8,true,102974736⟩⟩,
    ⟨24,160,1,⟨[],8,true,103957776⟩⟩,
    ⟨24,176,0,⟨[],8,true,103957776⟩⟩,
    ⟨25,0,2,⟨[2,1,3,1,2],0,false,5391120⟩⟩,
    ⟨25,16,3,⟨[2,1,3,1,2],0,false,5391120⟩⟩,
    ⟨25,32,3,⟨[],8,true,5387265⟩⟩,
    ⟨25,48,2,⟨[],8,true,5387265⟩⟩,
    ⟨25,128,2,⟨[2,1,3,1,2],0,false,5391105⟩⟩,
    ⟨25,144,3,⟨[2,1,3,1,2],0,false,5391105⟩⟩,
    ⟨25,160,3,⟨[],8,true,5387280⟩⟩,
    ⟨25,176,2,⟨[],8,true,5387280⟩⟩,
    ⟨26,0,15,⟨[2,1,3,1,2],0,false,5325600⟩⟩,
    ⟨26,16,14,⟨[3,0,1,3,1,0,3,2,1,3,1,2],0,false,5325600⟩⟩,
    ⟨26,32,14,⟨[2,1,3,1,2],0,false,5325600⟩⟩,
    ⟨26,48,13,⟨[2,1,3,1,2],0,false,5325600⟩⟩,
    ⟨26,128,13,⟨[],8,true,5321760⟩⟩,
    ⟨26,144,14,⟨[],8,true,5321760⟩⟩,
    ⟨26,160,14,⟨[3,0,1,3,1,0,3],8,true,5321760⟩⟩,
    ⟨26,176,15,⟨[],8,true,5321760⟩⟩,
    ⟨27,0,16,⟨[2,1,3,1,2],0,false,274960⟩⟩,
    ⟨27,16,17,⟨[2,1,3,1,2],0,false,274960⟩⟩,
    ⟨27,32,17,⟨[3,0,1,3,1,0,3,2,1,3,1,2],0,false,274960⟩⟩,
    ⟨27,48,18,⟨[2,1,3,1,2],0,false,274960⟩⟩,
    ⟨27,128,18,⟨[],8,true,271120⟩⟩,
    ⟨27,144,17,⟨[3,0,1,3,1,0,3],8,true,271120⟩⟩,
    ⟨27,160,17,⟨[],8,true,271120⟩⟩,
    ⟨27,176,16,⟨[],8,true,271120⟩⟩,
    ⟨28,0,5,⟨[3,1,3,2,0,1,0,3,2,1,3],7,false,4330320⟩⟩,
    ⟨28,16,6,⟨[3,1,3,2,0,1,0,3,2,1,3],7,false,4330320⟩⟩,
    ⟨28,32,6,⟨[3,1,3,2,0,1,0,3,2,1,3],7,false,4268880⟩⟩,
    ⟨28,48,5,⟨[3,1,3,2,0,1,0,3,2,1,3],7,false,4268880⟩⟩,
    ⟨28,128,5,⟨[3,1,3,2,1,3,0,1,3,2,1,3],0,true,3220560⟩⟩,
    ⟨28,144,6,⟨[3,1,3,2,1,3,0,1,3,2,1,3],0,true,3220560⟩⟩,
    ⟨28,160,6,⟨[3,1,3,2,1,3,0,1,3,2,1,3],0,true,3282000⟩⟩,
    ⟨28,176,5,⟨[3,1,3,2,1,3,0,1,3,2,1,3],0,true,3282000⟩⟩,
    ⟨29,0,21,⟨[3,1,3,2,0,1,0,3,2,1,3],7,false,201280⟩⟩,
    ⟨29,16,20,⟨[3,1,3,0,1,0,3,2,1,0,3,1,3,1],7,false,201280⟩⟩,
    ⟨29,32,20,⟨[3,1,3,2,0,1,0,3,2,1,3],7,false,201280⟩⟩,
    ⟨29,48,19,⟨[3,1,3,2,0,1,0,3,2,1,3],7,false,201280⟩⟩,
    ⟨29,128,19,⟨[3,1,3,2,1,3,0,1,3,2,1,3],0,true,136000⟩⟩,
    ⟨29,144,20,⟨[3,1,3,2,1,3,0,1,3,2,1,3],0,true,136000⟩⟩,
    ⟨29,160,20,⟨[3,1,3,2,1,3,2,0,1,3,2,0,1,3,1,0],0,true,136000⟩⟩,
    ⟨29,176,21,⟨[3,1,3,2,1,3,0,1,3,2,1,3],0,true,136000⟩⟩,
    ⟨30,0,22,⟨[3,1,3,2,1,3,0,1,3,2,1,3],0,true,131860⟩⟩,
    ⟨30,16,23,⟨[3,1,3,2,1,3,0,1,3,2,1,3],0,true,131860⟩⟩,
    ⟨30,32,23,⟨[3,1,3,2,1,3,2,0,1,3,2,0,1,3,1,0],0,true,131860⟩⟩,
    ⟨30,48,24,⟨[3,1,3,2,1,3,0,1,3,2,1,3],0,true,131860⟩⟩,
    ⟨30,128,24,⟨[3,1,3,2,0,1,0,3,2,1,3],7,false,197140⟩⟩,
    ⟨30,144,23,⟨[3,1,3,0,1,0,3,2,1,0,3,1,3,1],7,false,197140⟩⟩,
    ⟨30,160,23,⟨[3,1,3,2,0,1,0,3,2,1,3],7,false,197140⟩⟩,
    ⟨30,176,22,⟨[3,1,3,2,0,1,0,3,2,1,3],7,false,197140⟩⟩,
    ⟨31,0,12,⟨[],8,true,266800⟩⟩,
    ⟨31,16,11,⟨[3,0,1,3,1,0,3],8,true,266800⟩⟩,
    ⟨31,32,11,⟨[],8,true,266800⟩⟩,
    ⟨31,48,10,⟨[],8,true,266800⟩⟩,
    ⟨31,128,9,⟨[],8,true,266800⟩⟩,
    ⟨31,144,8,⟨[3,0,1,3,1,0,3],8,true,266800⟩⟩,
    ⟨31,160,8,⟨[],8,true,266800⟩⟩,
    ⟨31,176,7,⟨[],8,true,266800⟩⟩,
    ⟨433,0,25,⟨[2,1,3,1,2],0,false,5391120⟩⟩,
    ⟨433,16,25,⟨[2,1,3,1,2,1],0,false,5325600⟩⟩,
    ⟨433,32,26,⟨[2,1,3,1,2],0,false,5391120⟩⟩,
    ⟨433,48,25,⟨[3,0,1,3,1,0,3],8,true,5387265⟩⟩,
    ⟨433,128,25,⟨[3,0,1,3,1,0,3,2,1,3,1,2],0,false,5391105⟩⟩,
    ⟨433,144,26,⟨[],8,true,5387280⟩⟩,
    ⟨433,160,25,⟨[1],8,true,5321760⟩⟩,
    ⟨433,176,25,⟨[],8,true,5387280⟩⟩,
    ⟨434,0,27,⟨[2,1,3,1,2],0,false,274960⟩⟩,
    ⟨434,16,28,⟨[2,1,3,1,2],0,false,274960⟩⟩,
    ⟨434,32,29,⟨[2,1,3,1,2],0,false,274960⟩⟩,
    ⟨434,48,27,⟨[3,0,1,3,1,0,3],8,true,271105⟩⟩,
    ⟨434,128,27,⟨[3,0,1,3,1,0,3,2,1,3,1,2],0,false,274945⟩⟩,
    ⟨434,144,29,⟨[],8,true,271120⟩⟩,
    ⟨434,160,28,⟨[],8,true,271120⟩⟩,
    ⟨434,176,27,⟨[],8,true,271120⟩⟩]

def keys : List (ℕ × ℕ) := links.map (fun x => (x.graph.val,x.orientation.val))

private def Link.valid (x : Link) : Bool :=
  x.move.check ⟨x.orientation.val,LowUnsigned.canonical x.graph⟩ (RawPhysical.target x.target.val)

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slice0 : (links.drop 0 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice7 : (links.drop 7 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice14 : (links.drop 14 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice21 : (links.drop 21 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice28 : (links.drop 28 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice35 : (links.drop 35 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice42 : (links.drop 42 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice49 : (links.drop 49 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice56 : (links.drop 56 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice63 : (links.drop 63 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice70 : (links.drop 70 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice77 : (links.drop 77 |>.take 7).all Link.valid=true := by kernel_check_true

private theorem all_checked : links.all Link.valid=true := by
  have all : links = (links.drop 0 |>.take 7) ++ (links.drop 7 |>.take 7) ++ (links.drop 14 |>.take 7) ++ (links.drop 21 |>.take 7) ++ (links.drop 28 |>.take 7) ++ (links.drop 35 |>.take 7) ++ (links.drop 42 |>.take 7) ++ (links.drop 49 |>.take 7) ++ (links.drop 56 |>.take 7) ++ (links.drop 63 |>.take 7) ++ (links.drop 70 |>.take 7) ++ (links.drop 77 |>.take 7) := rfl
  rw [all]
  simp only [List.all_append,slice0,slice7,slice14,slice21,slice28,slice35,slice42,slice49,slice56,slice63,slice70,slice77,Bool.and_self]

theorem published_of_mem {r : Fin 5732} {z : Fin 1024} (h : (r.val,z.val)∈keys) :
    ∃ t∈Terminal.Catalogue.published, Nonempty (CensusStars.Reindex ⟨z.val,LowUnsigned.canonical r⟩ t) := by
  obtain ⟨x,hx,eq⟩ := List.mem_map.mp h
  have gr : x.graph=r := Fin.ext (congrArg Prod.fst eq)
  have ori : x.orientation.val=z.val := congrArg Prod.snd eq
  have checked := RawPhysical.Move.reindex (List.all_eq_true.mp all_checked x hx)
  rw [gr,ori] at checked
  exact ⟨_,RawPhysical.target_mem _ x.target.isLt,⟨checked⟩⟩

end Levine.LowTerminal
