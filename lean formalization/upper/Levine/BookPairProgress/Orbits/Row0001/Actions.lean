import Levine.BookPairCatalogue
import Levine.BookPairProgress.Orbits.Row0001.References
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit0001
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def values : State → Fin 10 → Int := ![![336,336,-96,-96,-96,-96,-96,-96,-48,-48],![-48,-48,-96,-96,-96,96,96,96,48,48],![-336,336,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0],![-48,-48,96,-96,96,-96,96,-96,48,48],![-48,-48,96,-96,96,96,-96,96,-48,-48],![-48,-48,-96,96,96,-96,-96,96,48,48],![-48,-48,-96,96,96,96,96,-96,-48,-48],![48,-48,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0],![-48,-48,96,96,-96,-96,96,96,-48,-48],![-48,-48,96,96,-96,96,-96,-96,48,48],![144,144,-96,-96,-96,0,0,0,-48,48],![144,144,-96,-96,-96,0,0,0,48,-48],![-144,144,0,0,0,0,0,0,0,0],![-144,144,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0],![-48,-48,96,-96,96,0,0,0,48,-48],![-48,-48,96,-96,96,0,0,0,-48,48],![-48,-48,-96,96,96,0,0,0,48,-48],![-48,-48,-96,96,96,0,0,0,-48,48],![48,-48,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0],![-48,-48,96,96,-96,0,0,0,-48,48],![-48,-48,96,96,-96,0,0,0,48,-48]]
private theorem readValues (i : State) (v : Fin (catalogue 1).count) : (catalogue 1).coefficient i v=values i v :=
  (by decide +kernel : ∀ (s : State) (t : Fin (catalogue 1).count),(catalogue 1).coefficient s t=values s t) i v

private def old0 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,2,3,4,5,6,7,8,9]
  invFun := ![0,1,2,3,4,5,6,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state0 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcdeb38bdab49ca307b9ac5a928398a418820 i.val)
private def core0 : Motion (catalogue 1) where
  hats := hatPermutation 0xfedcba9876543210 0xfedcba9876543210 (by decide +kernel) (by decide +kernel)
  old := old0
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfac688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state0
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state0 x) (old0 y)) i v).trans
      (readValues (state0 i) (old0 v)).symm)
  phase := by decide +kernel

private def old1 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,2,3,4,5,6,7,9,8]
  invFun := ![0,1,2,3,4,5,6,7,9,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state1 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7fbcdeb19b5eb49ca117b9ac5a928398a418820 i.val)
private def core1 : Motion (catalogue 1) where
  hats := hatPermutation 0xfedcba8976543210 0xfedcba8976543210 (by decide +kernel) (by decide +kernel)
  old := old1
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfac688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state1
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state1 x) (old1 y)) i v).trans
      (readValues (state1 i) (old1 v)).symm)
  phase := by decide +kernel

private def old2 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,2,4,3,6,5,7,8,9]
  invFun := ![0,1,2,4,3,6,5,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state2 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5eb4deb38f7fbc9ca3031ca45a92873dac18820 i.val)
private def core2 : Motion (catalogue 1) where
  hats := hatPermutation 0xfedcba9875634210 0xfedcba9875634210 (by decide +kernel) (by decide +kernel)
  old := old2
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb3e688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state2
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state2 x) (old2 y)) i v).trans
      (readValues (state2 i) (old2 v)).symm)
  phase := by decide +kernel

private def old3 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,2,4,3,6,5,7,9,8]
  invFun := ![0,1,2,4,3,6,5,7,9,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state3 (i : State) : State := Fin.ofNat 32 (entry 5 0xbdab4deb19ffbbc9ca1131ca45a92873dac18820 i.val)
private def core3 : Motion (catalogue 1) where
  hats := hatPermutation 0xfedcba8975634210 0xfedcba8975634210 (by decide +kernel) (by decide +kernel)
  old := old3
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb3e688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state3
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state3 x) (old3 y)) i v).trans
      (readValues (state3 i) (old3 v)).symm)
  phase := by decide +kernel

private def old4 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,4,2,3,6,7,5,8,9]
  invFun := ![0,1,3,4,2,7,5,6,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state4 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5eb4ef3dfce37a9ca3031ca46b1cf4a16a18820 i.val)
private def core4 : Motion (catalogue 1) where
  hats := hatPermutation 0xfedcba9857632410 0xfedcba9865724310 (by decide +kernel) (by decide +kernel)
  old := old4
  slot := fun u=>Fin.ofNat 8 (entry 3 0x33a7a8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state4
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state4 x) (old4 y)) i v).trans
      (readValues (state4 i) (old4 v)).symm)
  phase := by decide +kernel

private def old5 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,4,2,3,6,7,5,9,8]
  invFun := ![0,1,3,4,2,7,5,6,9,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state5 (i : State) : State := Fin.ofNat 32 (entry 5 0xbdab4ef3fec677a9ca1131ca46b1cf4a16a18820 i.val)
private def core5 : Motion (catalogue 1) where
  hats := hatPermutation 0xfedcba8957632410 0xfedcba8965724310 (by decide +kernel) (by decide +kernel)
  old := old5
  slot := fun u=>Fin.ofNat 8 (entry 3 0x33a7a8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state5
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state5 x) (old5 y)) i v).trans
      (readValues (state5 i) (old5 v)).symm)
  phase := by decide +kernel

private def old6 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,4,3,2,7,6,5,8,9]
  invFun := ![0,1,4,3,2,7,6,5,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state6 (i : State) : State := Fin.ofNat 32 (entry 5 0xc677aef3dfbdab49ca304256a6b1cf398a418820 i.val)
private def core6 : Motion (catalogue 1) where
  hats := hatPermutation 0xfedcba9856723410 0xfedcba9856723410 (by decide +kernel) (by decide +kernel)
  old := old6
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe8c7a8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state6
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state6 x) (old6 y)) i v).trans
      (readValues (state6 i) (old6 v)).symm)
  phase := by decide +kernel

private def old7 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,4,3,2,7,6,5,9,8]
  invFun := ![0,1,4,3,2,7,6,5,9,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state7 (i : State) : State := Fin.ofNat 32 (entry 5 0xce37aef3feb5eb49ca114256a6b1cf398a418820 i.val)
private def core7 : Motion (catalogue 1) where
  hats := hatPermutation 0xfedcba8956723410 0xfedcba8956723410 (by decide +kernel) (by decide +kernel)
  old := old7
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe8c7a8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state7
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state7 x) (old7 y)) i v).trans
      (readValues (state7 i) (old7 v)).symm)
  phase := by decide +kernel

private def old8 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,3,2,4,5,7,6,8,9]
  invFun := ![0,1,3,2,4,5,7,6,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state8 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcad2f6ce37a9ca307b9ac290e64a16a18820 i.val)
private def core8 : Motion (catalogue 1) where
  hats := hatPermutation 0xfedcba9867542310 0xfedcba9867542310 (by decide +kernel) (by decide +kernel)
  old := old8
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3aa738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state8
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state8 x) (old8 y)) i v).trans
      (readValues (state8 i) (old8 v)).symm)
  phase := by decide +kernel

private def old9 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,3,2,4,5,7,6,9,8]
  invFun := ![0,1,3,2,4,5,7,6,9,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state9 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7fbcad2d7c677a9ca117b9ac290e64a16a18820 i.val)
private def core9 : Motion (catalogue 1) where
  hats := hatPermutation 0xfedcba8967542310 0xfedcba8967542310 (by decide +kernel) (by decide +kernel)
  old := old9
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3aa738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state9
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state9 x) (old9 y)) i v).trans
      (readValues (state9 i) (old9 v)).symm)
  phase := by decide +kernel

private def old10 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,3,4,2,7,5,6,8,9]
  invFun := ![0,1,4,2,3,6,7,5,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state10 (i : State) : State := Fin.ofNat 32 (entry 5 0xc677aad2f6f7fbc9ca304256a290e673dac18820 i.val)
private def core10 : Motion (catalogue 1) where
  hats := hatPermutation 0xfedcba9865724310 0xfedcba9857632410 (by decide +kernel) (by decide +kernel)
  old := old10
  slot := fun u=>Fin.ofNat 8 (entry 3 0xa8e738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state10
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state10 x) (old10 y)) i v).trans
      (readValues (state10 i) (old10 v)).symm)
  phase := by decide +kernel

private def old11 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,3,4,2,7,5,6,9,8]
  invFun := ![0,1,4,2,3,6,7,5,9,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state11 (i : State) : State := Fin.ofNat 32 (entry 5 0xce37aad2d7ffbbc9ca114256a290e673dac18820 i.val)
private def core11 : Motion (catalogue 1) where
  hats := hatPermutation 0xfedcba8965724310 0xfedcba8957632410 (by decide +kernel) (by decide +kernel)
  old := old11
  slot := fun u=>Fin.ofNat 8 (entry 3 0xa8e738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state11
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state11 x) (old11 y)) i v).trans
      (readValues (state11 i) (old11 v)).symm)
  phase := by decide +kernel

private def move0 := core0.fresh (hatPermutation 0xfedcba9876543210 0xfedcba9876543210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move1 := core4.fresh (hatPermutation 0xfedcba9857632410 0xfedcba9865724310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move2 := core6.fresh (hatPermutation 0xfedcba9856723410 0xfedcba9856723410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move3 := core2.fresh (hatPermutation 0xfedcba9875634210 0xfedcba9875634210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move4 := core1.fresh (hatPermutation 0xfedcba8976543210 0xfedcba8976543210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move5 := core8.fresh (hatPermutation 0xfedcba9867542310 0xfedcba9867542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move6 := core5.fresh (hatPermutation 0xfedcba8957632410 0xfedcba8965724310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move7 := core10.fresh (hatPermutation 0xfedcba9865724310 0xfedcba9857632410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move8 := core7.fresh (hatPermutation 0xfedcba8956723410 0xfedcba8956723410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move9 := core3.fresh (hatPermutation 0xfedcba8975634210 0xfedcba8975634210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move10 := core9.fresh (hatPermutation 0xfedcba8967542310 0xfedcba8967542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move11 := core11.fresh (hatPermutation 0xfedcba8965724310 0xfedcba8957632410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move12 := core6.fresh (hatPermutation 0xfedcab9856723410 0xfedcab9856723410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move13 := core7.fresh (hatPermutation 0xfedcab8956723410 0xfedcab8956723410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move14 := core6.fresh (hatPermutation 0xfedacb9856723410 0xfedbac9856723410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move15 := core6.fresh (hatPermutation 0xfedabc9856723410 0xfedabc9856723410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move16 := core6.fresh (hatPermutation 0xfedbac9856723410 0xfedacb9856723410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move17 := core8.fresh (hatPermutation 0xfedcab9867542310 0xfedcab9867542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move18 := core8.fresh (hatPermutation 0xfedacb9867542310 0xfedbac9867542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move19 := core10.fresh (hatPermutation 0xfedcab9865724310 0xfedcab9857632410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move20 := core2.fresh (hatPermutation 0xfedcab9875634210 0xfedcab9875634210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move21 := core3.fresh (hatPermutation 0xfedcab8975634210 0xfedcab8975634210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move22 := core4.fresh (hatPermutation 0xfedcab9857632410 0xfedcab9865724310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move23 := core9.fresh (hatPermutation 0xfedcab8967542310 0xfedcab8967542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move24 := core11.fresh (hatPermutation 0xfedcab8965724310 0xfedcab8957632410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move25 := core8.fresh (hatPermutation 0xfedabc9867542310 0xfedabc9867542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move26 := core9.fresh (hatPermutation 0xfedabc8967542310 0xfedabc8967542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move27 := core10.fresh (hatPermutation 0xfedbca9865724310 0xfedbca9857632410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move28 := core2.fresh (hatPermutation 0xfedbac9875634210 0xfedacb9875634210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move29 := core10.fresh (hatPermutation 0xfedbac9865724310 0xfedacb9857632410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move30 := core5.fresh (hatPermutation 0xfedcab8957632410 0xfedcab8965724310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)

private def moves : Array (Motion (catalogue 1)) := #[move0,move1,move2,move3,move4,move5,move6,move7,move8,move9,move10,move11,move12,move13,move14,move15,move16,move17,move18,move19,move20,move21,move22,move23,move24,move25,move26,move27,move28,move29,move30]
private def pick (i : Fin 31) : Motion (catalogue 1) := moves[i.val]?.getD core0
def motion (i : Nat) := pick (Fin.ofNat 31 i)
theorem agreement (i : Nat) : Agree (motion i) (rawMotion i) := by
  let k := Fin.ofNat 31 i
  exact ⟨(by decide +kernel : ∀ (j : Fin 31) (v : Hat),((pick j).hats v).val=(rawPick j).hat v.val) k,
    (by decide +kernel : ∀ (j : Fin 31) (u : Fin 8),(pick j).slot u=(rawPick j).slot u) k,
    (by decide +kernel : ∀ (j : Fin 31) (u : Fin 8),(pick j).reverse u=(rawPick j).reverse.testBit u.val) k⟩

end Levine.BookPair.Verified.Orbit0001
