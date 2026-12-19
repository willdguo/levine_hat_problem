import Levine.ResidualTransfers.OrbitRoute0001

namespace Levine.BookPair.ResidualTransfers.Row0001
open PriceSearch
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem start90112 : routing.Approved 90112 90112 := Packed.initial
private theorem to90176 : routing.Approved 90112 90176 :=
  Packed.add 64 start90112 (by kernel_check_true)
private theorem to90240 : routing.Approved 90112 90240 :=
  Packed.add 64 to90176 (by kernel_check_true)
private theorem to90304 : routing.Approved 90112 90304 :=
  Packed.add 64 to90240 (by kernel_check_true)
private theorem to90368 : routing.Approved 90112 90368 :=
  Packed.add 64 to90304 (by kernel_check_true)
private theorem to90432 : routing.Approved 90112 90432 :=
  Packed.add 64 to90368 (by kernel_check_true)
private theorem to90496 : routing.Approved 90112 90496 :=
  Packed.add 64 to90432 (by kernel_check_true)
private theorem to90560 : routing.Approved 90112 90560 :=
  Packed.add 64 to90496 (by kernel_check_true)
private theorem to90624 : routing.Approved 90112 90624 :=
  Packed.add 64 to90560 (by kernel_check_true)
private theorem to90688 : routing.Approved 90112 90688 :=
  Packed.add 64 to90624 (by kernel_check_true)
private theorem to90752 : routing.Approved 90112 90752 :=
  Packed.add 64 to90688 (by kernel_check_true)
private theorem to90816 : routing.Approved 90112 90816 :=
  Packed.add 64 to90752 (by kernel_check_true)
private theorem to90880 : routing.Approved 90112 90880 :=
  Packed.add 64 to90816 (by kernel_check_true)
private theorem to90944 : routing.Approved 90112 90944 :=
  Packed.add 64 to90880 (by kernel_check_true)
private theorem to91008 : routing.Approved 90112 91008 :=
  Packed.add 64 to90944 (by kernel_check_true)
private theorem to91072 : routing.Approved 90112 91072 :=
  Packed.add 64 to91008 (by kernel_check_true)
private theorem to91120 : routing.Approved 90112 91120 :=
  Packed.add 48 to91072 (by kernel_check_true)

theorem paid90112to91120 : routing.Approved 90112 91120 := to91120

end Levine.BookPair.ResidualTransfers.Row0001
