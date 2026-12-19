import Levine.ResidualTransfers.OrbitRoute0000

namespace Levine.BookPair.ResidualTransfers.Row0000
open PriceSearch
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem start32768 : routing.Approved 32768 32768 := Packed.initial
private theorem to32832 : routing.Approved 32768 32832 :=
  Packed.add 64 start32768 (by kernel_check_true)
private theorem to32896 : routing.Approved 32768 32896 :=
  Packed.add 64 to32832 (by kernel_check_true)
private theorem to32960 : routing.Approved 32768 32960 :=
  Packed.add 64 to32896 (by kernel_check_true)
private theorem to33024 : routing.Approved 32768 33024 :=
  Packed.add 64 to32960 (by kernel_check_true)
private theorem to33088 : routing.Approved 32768 33088 :=
  Packed.add 64 to33024 (by kernel_check_true)
private theorem to33152 : routing.Approved 32768 33152 :=
  Packed.add 64 to33088 (by kernel_check_true)
private theorem to33216 : routing.Approved 32768 33216 :=
  Packed.add 64 to33152 (by kernel_check_true)
private theorem to33280 : routing.Approved 32768 33280 :=
  Packed.add 64 to33216 (by kernel_check_true)
private theorem to33344 : routing.Approved 32768 33344 :=
  Packed.add 64 to33280 (by kernel_check_true)
private theorem to33408 : routing.Approved 32768 33408 :=
  Packed.add 64 to33344 (by kernel_check_true)
private theorem to33472 : routing.Approved 32768 33472 :=
  Packed.add 64 to33408 (by kernel_check_true)
private theorem to33536 : routing.Approved 32768 33536 :=
  Packed.add 64 to33472 (by kernel_check_true)
private theorem to33600 : routing.Approved 32768 33600 :=
  Packed.add 64 to33536 (by kernel_check_true)
private theorem to33664 : routing.Approved 32768 33664 :=
  Packed.add 64 to33600 (by kernel_check_true)
private theorem to33728 : routing.Approved 32768 33728 :=
  Packed.add 64 to33664 (by kernel_check_true)
private theorem to33792 : routing.Approved 32768 33792 :=
  Packed.add 64 to33728 (by kernel_check_true)
private theorem to33856 : routing.Approved 32768 33856 :=
  Packed.add 64 to33792 (by kernel_check_true)
private theorem to33920 : routing.Approved 32768 33920 :=
  Packed.add 64 to33856 (by kernel_check_true)
private theorem to33984 : routing.Approved 32768 33984 :=
  Packed.add 64 to33920 (by kernel_check_true)
private theorem to34048 : routing.Approved 32768 34048 :=
  Packed.add 64 to33984 (by kernel_check_true)
private theorem to34112 : routing.Approved 32768 34112 :=
  Packed.add 64 to34048 (by kernel_check_true)
private theorem to34176 : routing.Approved 32768 34176 :=
  Packed.add 64 to34112 (by kernel_check_true)
private theorem to34240 : routing.Approved 32768 34240 :=
  Packed.add 64 to34176 (by kernel_check_true)
private theorem to34304 : routing.Approved 32768 34304 :=
  Packed.add 64 to34240 (by kernel_check_true)
private theorem to34368 : routing.Approved 32768 34368 :=
  Packed.add 64 to34304 (by kernel_check_true)
private theorem to34432 : routing.Approved 32768 34432 :=
  Packed.add 64 to34368 (by kernel_check_true)
private theorem to34495 : routing.Approved 32768 34495 :=
  Packed.add 63 to34432 (by kernel_check_true)

theorem paid32768to34495 : routing.Approved 32768 34495 := to34495

end Levine.BookPair.ResidualTransfers.Row0000
