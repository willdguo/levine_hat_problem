import Levine.BookJoint.SeatSegments

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem bound128 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats128_0000 : interval 0 148 128 5 53197 bound128 0 32=true := by kernel_check_true

private theorem seats128_0032 : interval 0 148 128 5 53197 bound128 32 32=true := by kernel_check_true

private theorem seats128_0064 : interval 0 148 128 5 53197 bound128 64 32=true := by kernel_check_true

private theorem seats128_0096 : interval 0 148 128 5 53197 bound128 96 32=true := by kernel_check_true

private theorem seats128_0128 : interval 0 148 128 5 53197 bound128 128 32=true := by kernel_check_true

private theorem seats128_0160 : interval 0 148 128 5 53197 bound128 160 32=true := by kernel_check_true

private theorem seats128_0192 : interval 0 148 128 5 53197 bound128 192 32=true := by kernel_check_true

private theorem seats128_0224 : interval 0 148 128 5 53197 bound128 224 32=true := by kernel_check_true

private theorem seats128_0256 : interval 0 148 128 5 53197 bound128 256 32=true := by kernel_check_true

private theorem seats128_0288 : interval 0 148 128 5 53197 bound128 288 32=true := by kernel_check_true

private theorem seats128_0320 : interval 0 148 128 5 53197 bound128 320 32=true := by kernel_check_true

private theorem seats128_0352 : interval 0 148 128 5 53197 bound128 352 32=true := by kernel_check_true

private theorem seats128_0384 : interval 0 148 128 5 53197 bound128 384 32=true := by kernel_check_true

private theorem seats128_0416 : interval 0 148 128 5 53197 bound128 416 32=true := by kernel_check_true

private theorem seats128_0448 : interval 0 148 128 5 53197 bound128 448 32=true := by kernel_check_true

private theorem seats128_0480 : interval 0 148 128 5 53197 bound128 480 21=true := by kernel_check_true

private theorem right128 : quick 0 148 128=true :=
  @quick_of_interval 0 148 128 5 20417730 53197 501 bound128
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 128 5 53197 bound128 0 256 245 (@interval_join 0 148 128 5 53197 bound128 0 128 128 (@interval_join 0 148 128 5 53197 bound128 0 64 64 (@interval_join 0 148 128 5 53197 bound128 0 32 32 seats128_0000 seats128_0032) (@interval_join 0 148 128 5 53197 bound128 64 32 32 seats128_0064 seats128_0096)) (@interval_join 0 148 128 5 53197 bound128 128 64 64 (@interval_join 0 148 128 5 53197 bound128 128 32 32 seats128_0128 seats128_0160) (@interval_join 0 148 128 5 53197 bound128 192 32 32 seats128_0192 seats128_0224))) (@interval_join 0 148 128 5 53197 bound128 256 128 117 (@interval_join 0 148 128 5 53197 bound128 256 64 64 (@interval_join 0 148 128 5 53197 bound128 256 32 32 seats128_0256 seats128_0288) (@interval_join 0 148 128 5 53197 bound128 320 32 32 seats128_0320 seats128_0352)) (@interval_join 0 148 128 5 53197 bound128 384 64 53 (@interval_join 0 148 128 5 53197 bound128 384 32 32 seats128_0384 seats128_0416) (@interval_join 0 148 128 5 53197 bound128 448 32 21 seats128_0448 seats128_0480))))

private theorem part128 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 128 129 :=
  by
    intro z lower upper
    have eq : z=128 := by omega
    subst z
    exact right128

private theorem part129 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 129 130 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 129 1 (by kernel_check_true)

private theorem bound130 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats130_0000 : interval 0 148 130 5 53698 bound130 0 32=true := by kernel_check_true

private theorem seats130_0032 : interval 0 148 130 5 53698 bound130 32 32=true := by kernel_check_true

private theorem seats130_0064 : interval 0 148 130 5 53698 bound130 64 32=true := by kernel_check_true

private theorem seats130_0096 : interval 0 148 130 5 53698 bound130 96 32=true := by kernel_check_true

private theorem seats130_0128 : interval 0 148 130 5 53698 bound130 128 32=true := by kernel_check_true

private theorem seats130_0160 : interval 0 148 130 5 53698 bound130 160 32=true := by kernel_check_true

private theorem seats130_0192 : interval 0 148 130 5 53698 bound130 192 32=true := by kernel_check_true

private theorem seats130_0224 : interval 0 148 130 5 53698 bound130 224 32=true := by kernel_check_true

private theorem seats130_0256 : interval 0 148 130 5 53698 bound130 256 32=true := by kernel_check_true

private theorem seats130_0288 : interval 0 148 130 5 53698 bound130 288 32=true := by kernel_check_true

private theorem seats130_0320 : interval 0 148 130 5 53698 bound130 320 32=true := by kernel_check_true

private theorem seats130_0352 : interval 0 148 130 5 53698 bound130 352 32=true := by kernel_check_true

private theorem seats130_0384 : interval 0 148 130 5 53698 bound130 384 32=true := by kernel_check_true

private theorem seats130_0416 : interval 0 148 130 5 53698 bound130 416 32=true := by kernel_check_true

private theorem seats130_0448 : interval 0 148 130 5 53698 bound130 448 32=true := by kernel_check_true

private theorem seats130_0480 : interval 0 148 130 5 53698 bound130 480 21=true := by kernel_check_true

private theorem right130 : quick 0 148 130=true :=
  @quick_of_interval 0 148 130 5 20417730 53698 501 bound130
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 130 5 53698 bound130 0 256 245 (@interval_join 0 148 130 5 53698 bound130 0 128 128 (@interval_join 0 148 130 5 53698 bound130 0 64 64 (@interval_join 0 148 130 5 53698 bound130 0 32 32 seats130_0000 seats130_0032) (@interval_join 0 148 130 5 53698 bound130 64 32 32 seats130_0064 seats130_0096)) (@interval_join 0 148 130 5 53698 bound130 128 64 64 (@interval_join 0 148 130 5 53698 bound130 128 32 32 seats130_0128 seats130_0160) (@interval_join 0 148 130 5 53698 bound130 192 32 32 seats130_0192 seats130_0224))) (@interval_join 0 148 130 5 53698 bound130 256 128 117 (@interval_join 0 148 130 5 53698 bound130 256 64 64 (@interval_join 0 148 130 5 53698 bound130 256 32 32 seats130_0256 seats130_0288) (@interval_join 0 148 130 5 53698 bound130 320 32 32 seats130_0320 seats130_0352)) (@interval_join 0 148 130 5 53698 bound130 384 64 53 (@interval_join 0 148 130 5 53698 bound130 384 32 32 seats130_0384 seats130_0416) (@interval_join 0 148 130 5 53698 bound130 448 32 21 seats130_0448 seats130_0480))))

private theorem part130 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 130 131 :=
  by
    intro z lower upper
    have eq : z=130 := by omega
    subst z
    exact right130

private theorem part131 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 131 132 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 131 1 (by kernel_check_true)

private theorem bound132 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats132_0000 : interval 0 148 132 5 54199 bound132 0 32=true := by kernel_check_true

private theorem seats132_0032 : interval 0 148 132 5 54199 bound132 32 32=true := by kernel_check_true

private theorem seats132_0064 : interval 0 148 132 5 54199 bound132 64 32=true := by kernel_check_true

private theorem seats132_0096 : interval 0 148 132 5 54199 bound132 96 32=true := by kernel_check_true

private theorem seats132_0128 : interval 0 148 132 5 54199 bound132 128 32=true := by kernel_check_true

private theorem seats132_0160 : interval 0 148 132 5 54199 bound132 160 32=true := by kernel_check_true

private theorem seats132_0192 : interval 0 148 132 5 54199 bound132 192 32=true := by kernel_check_true

private theorem seats132_0224 : interval 0 148 132 5 54199 bound132 224 32=true := by kernel_check_true

private theorem seats132_0256 : interval 0 148 132 5 54199 bound132 256 32=true := by kernel_check_true

private theorem seats132_0288 : interval 0 148 132 5 54199 bound132 288 32=true := by kernel_check_true

private theorem seats132_0320 : interval 0 148 132 5 54199 bound132 320 32=true := by kernel_check_true

private theorem seats132_0352 : interval 0 148 132 5 54199 bound132 352 32=true := by kernel_check_true

private theorem seats132_0384 : interval 0 148 132 5 54199 bound132 384 32=true := by kernel_check_true

private theorem seats132_0416 : interval 0 148 132 5 54199 bound132 416 32=true := by kernel_check_true

private theorem seats132_0448 : interval 0 148 132 5 54199 bound132 448 32=true := by kernel_check_true

private theorem seats132_0480 : interval 0 148 132 5 54199 bound132 480 21=true := by kernel_check_true

private theorem right132 : quick 0 148 132=true :=
  @quick_of_interval 0 148 132 5 20417730 54199 501 bound132
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 132 5 54199 bound132 0 256 245 (@interval_join 0 148 132 5 54199 bound132 0 128 128 (@interval_join 0 148 132 5 54199 bound132 0 64 64 (@interval_join 0 148 132 5 54199 bound132 0 32 32 seats132_0000 seats132_0032) (@interval_join 0 148 132 5 54199 bound132 64 32 32 seats132_0064 seats132_0096)) (@interval_join 0 148 132 5 54199 bound132 128 64 64 (@interval_join 0 148 132 5 54199 bound132 128 32 32 seats132_0128 seats132_0160) (@interval_join 0 148 132 5 54199 bound132 192 32 32 seats132_0192 seats132_0224))) (@interval_join 0 148 132 5 54199 bound132 256 128 117 (@interval_join 0 148 132 5 54199 bound132 256 64 64 (@interval_join 0 148 132 5 54199 bound132 256 32 32 seats132_0256 seats132_0288) (@interval_join 0 148 132 5 54199 bound132 320 32 32 seats132_0320 seats132_0352)) (@interval_join 0 148 132 5 54199 bound132 384 64 53 (@interval_join 0 148 132 5 54199 bound132 384 32 32 seats132_0384 seats132_0416) (@interval_join 0 148 132 5 54199 bound132 448 32 21 seats132_0448 seats132_0480))))

private theorem part132 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 132 133 :=
  by
    intro z lower upper
    have eq : z=132 := by omega
    subst z
    exact right132

theorem checked148From128 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 128 133 :=
  (join (join part128 part129) (join part130 (join part131 part132)))

end Levine.BookPair.Joint
