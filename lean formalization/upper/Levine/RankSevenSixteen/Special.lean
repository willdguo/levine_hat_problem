import Levine.GradientBatches
import Levine.RankSevenSixteen.Sign3

namespace Levine.RankSeven.Sixteen.Special

open GradientLanes Sign3
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def selected : ℕ → Fin 9 × ℕ
  | 406 => (1, 0x39)
  | 407 => (0, 0x39)
  | 412 => (2, 0x39)
  | 413 => (0, 0x39)
  | 436 => (2, 0x39)
  | 437 => (0, 0x39)
  | 446 => (1, 0x39)
  | 447 => (0, 0x39)
  | 466 => (1, 0x39)
  | 467 => (0, 0x39)
  | 470 => (1, 0x44)
  | 471 => (0, 0x44)
  | 472 => (3, 0x39)
  | 473 => (0, 0x39)
  | 476 => (2, 0x44)
  | 477 => (0, 0x44)
  | 496 => (4, 0x39)
  | 497 => (0, 0x39)
  | 500 => (2, 0x44)
  | 501 => (0, 0x44)
  | 506 => (1, 0x39)
  | 510 => (1, 0x44)
  | 511 => (0, 0x44)
  | _ => (0,0)

private def plan : GradientLanes.Page 9 := ⟨0x9a1342684d0780f02084109a1342684d0821041e03c088110208410720e41b0360821301c84406c1041703909a1342684d0821041e03c09a1342684d0780f020841098104220390820d81c82e088110208410720e41b0360780f0208410620c41b0360821041e03c06c0d8188310880e4260410720b8208360821042204406c0d81c8390821041e03c06c0d8188310780f0208410620c41b0360821042204406c0d81c8390721102084c05c0e41b041072110208410881102084c082104220390981042204405c0e41b0360720e41b04106c1041c83906c0d817039082130220440821041c844088110260410880e42084106c0d81c82e0820d81c8390720e4208360720b81b03605c0e41b0360720e41b04106c0d81c82e0820d81c8390720e4208360720b81b03606c0d81c82e0820d81c83906c1041c83906c0d8170390720e4208360720b81b03606c1041c83906c0d81703905c0e41b0360720e41b04109810421041098104210410980d8210310980d8210310981042104109810421041084104210310841042103108410421031084104210310840c42102c0840c42102c0980d8210310980d8210310840c42102c0840c42102c09810421041098104210410980d8210310980d8210310820d82082b0820d82082b0820ac1881e0820ac1881e08410421031084104210310840c42102c0840c42102c06c0d81882606c0d8188260620981601606209816016098104260360820d81b036084104210310820ac188260981302603c0980d81e0360981302103c0780d816026084104210310820ac188260840c42102c062078160160980f02102c0980d81e0260840f02102c07809816016098104260360820d81b036084104210310820ac188260980d82603606c0801b0200780d81e02606c08013010084104210310820ac188260840c42102c062078160160780d81e02606c080130100580981601604c0400b000, 0xc433000033cc0000c030000030c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000, selected⟩

private def trial := plan.check exceptional a n form.rows

private theorem block0 :
    (((List.finRange 512).drop 0).take 16).all trial = true := by kernel_check_true

private theorem block16 :
    (((List.finRange 512).drop 16).take 16).all trial = true := by kernel_check_true

private theorem block32 :
    (((List.finRange 512).drop 32).take 16).all trial = true := by kernel_check_true

private theorem block48 :
    (((List.finRange 512).drop 48).take 16).all trial = true := by kernel_check_true

private theorem block64 :
    (((List.finRange 512).drop 64).take 16).all trial = true := by kernel_check_true

private theorem block80 :
    (((List.finRange 512).drop 80).take 16).all trial = true := by kernel_check_true

private theorem block96 :
    (((List.finRange 512).drop 96).take 16).all trial = true := by kernel_check_true

private theorem block112 :
    (((List.finRange 512).drop 112).take 16).all trial = true := by kernel_check_true

private theorem block128 :
    (((List.finRange 512).drop 128).take 16).all trial = true := by kernel_check_true

private theorem block144 :
    (((List.finRange 512).drop 144).take 16).all trial = true := by kernel_check_true

private theorem block160 :
    (((List.finRange 512).drop 160).take 16).all trial = true := by kernel_check_true

private theorem block176 :
    (((List.finRange 512).drop 176).take 16).all trial = true := by kernel_check_true

private theorem block192 :
    (((List.finRange 512).drop 192).take 16).all trial = true := by kernel_check_true

private theorem block208 :
    (((List.finRange 512).drop 208).take 16).all trial = true := by kernel_check_true

private theorem block224 :
    (((List.finRange 512).drop 224).take 16).all trial = true := by kernel_check_true

private theorem block240 :
    (((List.finRange 512).drop 240).take 16).all trial = true := by kernel_check_true

private theorem block256 :
    (((List.finRange 512).drop 256).take 16).all trial = true := by kernel_check_true

private theorem block272 :
    (((List.finRange 512).drop 272).take 16).all trial = true := by kernel_check_true

private theorem block288 :
    (((List.finRange 512).drop 288).take 16).all trial = true := by kernel_check_true

private theorem block304 :
    (((List.finRange 512).drop 304).take 16).all trial = true := by kernel_check_true

private theorem block320 :
    (((List.finRange 512).drop 320).take 16).all trial = true := by kernel_check_true

private theorem block336 :
    (((List.finRange 512).drop 336).take 16).all trial = true := by kernel_check_true

private theorem block352 :
    (((List.finRange 512).drop 352).take 16).all trial = true := by kernel_check_true

private theorem block368 :
    (((List.finRange 512).drop 368).take 16).all trial = true := by kernel_check_true

private theorem block384 :
    (((List.finRange 512).drop 384).take 16).all trial = true := by kernel_check_true

private theorem block400 :
    (((List.finRange 512).drop 400).take 16).all trial = true := by kernel_check_true

private theorem block416 :
    (((List.finRange 512).drop 416).take 16).all trial = true := by kernel_check_true

private theorem block432 :
    (((List.finRange 512).drop 432).take 16).all trial = true := by kernel_check_true

private theorem block448 :
    (((List.finRange 512).drop 448).take 16).all trial = true := by kernel_check_true

private theorem block464 :
    (((List.finRange 512).drop 464).take 16).all trial = true := by kernel_check_true

private theorem block480 :
    (((List.finRange 512).drop 480).take 16).all trial = true := by kernel_check_true

private theorem block496 :
    (((List.finRange 512).drop 496).take 16).all trial = true := by kernel_check_true

private theorem tested : ∀ u, trial u = true := by
  apply checks_of_list
  change ((List.finRange 512).drop 0).all trial = true
  apply append_checks _ trial 0 16 block0
  apply append_checks _ trial 16 16 block16
  apply append_checks _ trial 32 16 block32
  apply append_checks _ trial 48 16 block48
  apply append_checks _ trial 64 16 block64
  apply append_checks _ trial 80 16 block80
  apply append_checks _ trial 96 16 block96
  apply append_checks _ trial 112 16 block112
  apply append_checks _ trial 128 16 block128
  apply append_checks _ trial 144 16 block144
  apply append_checks _ trial 160 16 block160
  apply append_checks _ trial 176 16 block176
  apply append_checks _ trial 192 16 block192
  apply append_checks _ trial 208 16 block208
  apply append_checks _ trial 224 16 block224
  apply append_checks _ trial 240 16 block240
  apply append_checks _ trial 256 16 block256
  apply append_checks _ trial 272 16 block272
  apply append_checks _ trial 288 16 block288
  apply append_checks _ trial 304 16 block304
  apply append_checks _ trial 320 16 block320
  apply append_checks _ trial 336 16 block336
  apply append_checks _ trial 352 16 block352
  apply append_checks _ trial 368 16 block368
  apply append_checks _ trial 384 16 block384
  apply append_checks _ trial 400 16 block400
  apply append_checks _ trial 416 16 block416
  apply append_checks _ trial 432 16 block432
  apply append_checks _ trial 448 16 block448
  apply append_checks _ trial 464 16 block464
  apply append_checks _ trial 480 16 block480
  apply append_checks _ trial 496 16 block496
  kernel_check_true

private theorem total : plan.total exceptional none = true := by kernel_check_true

theorem paid (active : Active form) : Paid form a n 4 :=
  plan.paid exceptional form (by decide) tested none total 0 (by simp) active

end Levine.RankSeven.Sixteen.Special
