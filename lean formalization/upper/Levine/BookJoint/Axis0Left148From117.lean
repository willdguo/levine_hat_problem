import Levine.BookJoint.SeatSegments

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem bound117 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats117_0000 : interval 0 148 117 5 48688 bound117 0 32=true := by kernel_check_true

private theorem seats117_0032 : interval 0 148 117 5 48688 bound117 32 32=true := by kernel_check_true

private theorem seats117_0064 : interval 0 148 117 5 48688 bound117 64 32=true := by kernel_check_true

private theorem seats117_0096 : interval 0 148 117 5 48688 bound117 96 32=true := by kernel_check_true

private theorem seats117_0128 : interval 0 148 117 5 48688 bound117 128 32=true := by kernel_check_true

private theorem seats117_0160 : interval 0 148 117 5 48688 bound117 160 32=true := by kernel_check_true

private theorem seats117_0192 : interval 0 148 117 5 48688 bound117 192 32=true := by kernel_check_true

private theorem seats117_0224 : interval 0 148 117 5 48688 bound117 224 32=true := by kernel_check_true

private theorem seats117_0256 : interval 0 148 117 5 48688 bound117 256 32=true := by kernel_check_true

private theorem seats117_0288 : interval 0 148 117 5 48688 bound117 288 32=true := by kernel_check_true

private theorem seats117_0320 : interval 0 148 117 5 48688 bound117 320 32=true := by kernel_check_true

private theorem seats117_0352 : interval 0 148 117 5 48688 bound117 352 32=true := by kernel_check_true

private theorem seats117_0384 : interval 0 148 117 5 48688 bound117 384 32=true := by kernel_check_true

private theorem seats117_0416 : interval 0 148 117 5 48688 bound117 416 32=true := by kernel_check_true

private theorem seats117_0448 : interval 0 148 117 5 48688 bound117 448 32=true := by kernel_check_true

private theorem seats117_0480 : interval 0 148 117 5 48688 bound117 480 21=true := by kernel_check_true

private theorem right117 : quick 0 148 117=true :=
  @quick_of_interval 0 148 117 5 20417730 48688 501 bound117
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 117 5 48688 bound117 0 256 245 (@interval_join 0 148 117 5 48688 bound117 0 128 128 (@interval_join 0 148 117 5 48688 bound117 0 64 64 (@interval_join 0 148 117 5 48688 bound117 0 32 32 seats117_0000 seats117_0032) (@interval_join 0 148 117 5 48688 bound117 64 32 32 seats117_0064 seats117_0096)) (@interval_join 0 148 117 5 48688 bound117 128 64 64 (@interval_join 0 148 117 5 48688 bound117 128 32 32 seats117_0128 seats117_0160) (@interval_join 0 148 117 5 48688 bound117 192 32 32 seats117_0192 seats117_0224))) (@interval_join 0 148 117 5 48688 bound117 256 128 117 (@interval_join 0 148 117 5 48688 bound117 256 64 64 (@interval_join 0 148 117 5 48688 bound117 256 32 32 seats117_0256 seats117_0288) (@interval_join 0 148 117 5 48688 bound117 320 32 32 seats117_0320 seats117_0352)) (@interval_join 0 148 117 5 48688 bound117 384 64 53 (@interval_join 0 148 117 5 48688 bound117 384 32 32 seats117_0384 seats117_0416) (@interval_join 0 148 117 5 48688 bound117 448 32 21 seats117_0448 seats117_0480))))

private theorem part117 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 117 118 :=
  by
    intro z lower upper
    have eq : z=117 := by omega
    subst z
    exact right117

private theorem bound118 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats118_0000 : interval 0 148 118 5 49189 bound118 0 32=true := by kernel_check_true

private theorem seats118_0032 : interval 0 148 118 5 49189 bound118 32 32=true := by kernel_check_true

private theorem seats118_0064 : interval 0 148 118 5 49189 bound118 64 32=true := by kernel_check_true

private theorem seats118_0096 : interval 0 148 118 5 49189 bound118 96 32=true := by kernel_check_true

private theorem seats118_0128 : interval 0 148 118 5 49189 bound118 128 32=true := by kernel_check_true

private theorem seats118_0160 : interval 0 148 118 5 49189 bound118 160 32=true := by kernel_check_true

private theorem seats118_0192 : interval 0 148 118 5 49189 bound118 192 32=true := by kernel_check_true

private theorem seats118_0224 : interval 0 148 118 5 49189 bound118 224 32=true := by kernel_check_true

private theorem seats118_0256 : interval 0 148 118 5 49189 bound118 256 32=true := by kernel_check_true

private theorem seats118_0288 : interval 0 148 118 5 49189 bound118 288 32=true := by kernel_check_true

private theorem seats118_0320 : interval 0 148 118 5 49189 bound118 320 32=true := by kernel_check_true

private theorem seats118_0352 : interval 0 148 118 5 49189 bound118 352 32=true := by kernel_check_true

private theorem seats118_0384 : interval 0 148 118 5 49189 bound118 384 32=true := by kernel_check_true

private theorem seats118_0416 : interval 0 148 118 5 49189 bound118 416 32=true := by kernel_check_true

private theorem seats118_0448 : interval 0 148 118 5 49189 bound118 448 32=true := by kernel_check_true

private theorem seats118_0480 : interval 0 148 118 5 49189 bound118 480 21=true := by kernel_check_true

private theorem right118 : quick 0 148 118=true :=
  @quick_of_interval 0 148 118 5 20417730 49189 501 bound118
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 118 5 49189 bound118 0 256 245 (@interval_join 0 148 118 5 49189 bound118 0 128 128 (@interval_join 0 148 118 5 49189 bound118 0 64 64 (@interval_join 0 148 118 5 49189 bound118 0 32 32 seats118_0000 seats118_0032) (@interval_join 0 148 118 5 49189 bound118 64 32 32 seats118_0064 seats118_0096)) (@interval_join 0 148 118 5 49189 bound118 128 64 64 (@interval_join 0 148 118 5 49189 bound118 128 32 32 seats118_0128 seats118_0160) (@interval_join 0 148 118 5 49189 bound118 192 32 32 seats118_0192 seats118_0224))) (@interval_join 0 148 118 5 49189 bound118 256 128 117 (@interval_join 0 148 118 5 49189 bound118 256 64 64 (@interval_join 0 148 118 5 49189 bound118 256 32 32 seats118_0256 seats118_0288) (@interval_join 0 148 118 5 49189 bound118 320 32 32 seats118_0320 seats118_0352)) (@interval_join 0 148 118 5 49189 bound118 384 64 53 (@interval_join 0 148 118 5 49189 bound118 384 32 32 seats118_0384 seats118_0416) (@interval_join 0 148 118 5 49189 bound118 448 32 21 seats118_0448 seats118_0480))))

private theorem part118 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 118 119 :=
  by
    intro z lower upper
    have eq : z=118 := by omega
    subst z
    exact right118

private theorem bound119 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats119_0000 : interval 0 148 119 5 49690 bound119 0 32=true := by kernel_check_true

private theorem seats119_0032 : interval 0 148 119 5 49690 bound119 32 32=true := by kernel_check_true

private theorem seats119_0064 : interval 0 148 119 5 49690 bound119 64 32=true := by kernel_check_true

private theorem seats119_0096 : interval 0 148 119 5 49690 bound119 96 32=true := by kernel_check_true

private theorem seats119_0128 : interval 0 148 119 5 49690 bound119 128 32=true := by kernel_check_true

private theorem seats119_0160 : interval 0 148 119 5 49690 bound119 160 32=true := by kernel_check_true

private theorem seats119_0192 : interval 0 148 119 5 49690 bound119 192 32=true := by kernel_check_true

private theorem seats119_0224 : interval 0 148 119 5 49690 bound119 224 32=true := by kernel_check_true

private theorem seats119_0256 : interval 0 148 119 5 49690 bound119 256 32=true := by kernel_check_true

private theorem seats119_0288 : interval 0 148 119 5 49690 bound119 288 32=true := by kernel_check_true

private theorem seats119_0320 : interval 0 148 119 5 49690 bound119 320 32=true := by kernel_check_true

private theorem seats119_0352 : interval 0 148 119 5 49690 bound119 352 32=true := by kernel_check_true

private theorem seats119_0384 : interval 0 148 119 5 49690 bound119 384 32=true := by kernel_check_true

private theorem seats119_0416 : interval 0 148 119 5 49690 bound119 416 32=true := by kernel_check_true

private theorem seats119_0448 : interval 0 148 119 5 49690 bound119 448 32=true := by kernel_check_true

private theorem seats119_0480 : interval 0 148 119 5 49690 bound119 480 21=true := by kernel_check_true

private theorem right119 : quick 0 148 119=true :=
  @quick_of_interval 0 148 119 5 20417730 49690 501 bound119
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 119 5 49690 bound119 0 256 245 (@interval_join 0 148 119 5 49690 bound119 0 128 128 (@interval_join 0 148 119 5 49690 bound119 0 64 64 (@interval_join 0 148 119 5 49690 bound119 0 32 32 seats119_0000 seats119_0032) (@interval_join 0 148 119 5 49690 bound119 64 32 32 seats119_0064 seats119_0096)) (@interval_join 0 148 119 5 49690 bound119 128 64 64 (@interval_join 0 148 119 5 49690 bound119 128 32 32 seats119_0128 seats119_0160) (@interval_join 0 148 119 5 49690 bound119 192 32 32 seats119_0192 seats119_0224))) (@interval_join 0 148 119 5 49690 bound119 256 128 117 (@interval_join 0 148 119 5 49690 bound119 256 64 64 (@interval_join 0 148 119 5 49690 bound119 256 32 32 seats119_0256 seats119_0288) (@interval_join 0 148 119 5 49690 bound119 320 32 32 seats119_0320 seats119_0352)) (@interval_join 0 148 119 5 49690 bound119 384 64 53 (@interval_join 0 148 119 5 49690 bound119 384 32 32 seats119_0384 seats119_0416) (@interval_join 0 148 119 5 49690 bound119 448 32 21 seats119_0448 seats119_0480))))

private theorem part119 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 119 120 :=
  by
    intro z lower upper
    have eq : z=119 := by omega
    subst z
    exact right119

theorem checked148From117 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 117 120 :=
  (join part117 (join part118 part119))

end Levine.BookPair.Joint
