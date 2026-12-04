import Levine.ResidualTransfers.Row0000
import Levine.ResidualTransfers.Row0001
import Levine.ResidualTransfers.Row0002
import Levine.ResidualTransfers.Row0003
import Levine.ResidualTransfers.Row0004
import Levine.ResidualTransfers.Row0006
import Levine.ResidualTransfers.Row0007
import Levine.ResidualTransfers.Row0008
import Levine.ResidualTransfers.Row0009
import Levine.ResidualTransfers.Row0010
import Levine.ResidualTransfers.Row0011
import Levine.ResidualTransfers.Row0012
import Levine.ResidualTransfers.Row0013
import Levine.ResidualTransfers.Row0014
import Levine.ResidualTransfers.Row0015
import Levine.ResidualTransfers.Row0016
import Levine.ResidualTransfers.Row0017
import Levine.ResidualTransfers.Row0018
import Levine.ResidualTransfers.Row0019
import Levine.ResidualTransfers.Row0020
import Levine.ResidualTransfers.Row0021
import Levine.ResidualTransfers.Row0022
import Levine.ResidualTransfers.Row0023
import Levine.ResidualTransfers.Row0024
import Levine.ResidualTransfers.Row0031
import Levine.ResidualTransfers.Row0032
import Levine.ResidualTransfers.Row0033
import Levine.ResidualTransfers.Row0034
import Levine.ResidualTransfers.Row0035
import Levine.ResidualTransfers.Row0036
import Levine.ResidualTransfers.Row0037
import Levine.ResidualTransfers.Row0038
import Levine.ResidualTransfers.Row0039
import Levine.ResidualTransfers.Row0040
import Levine.ResidualTransfers.Row0041
import Levine.ResidualTransfers.Row0042
import Levine.ResidualTransfers.Row0043
import Levine.ResidualTransfers.Row0044
import Levine.ResidualTransfers.Row8131
import Levine.ResidualTransfers.Row8133
import Levine.ResidualTransfers.Row8227
import Levine.ResidualTransfers.Row8228
import Levine.ResidualTransfers.Row8230
import Levine.BookPairProgress.Lists

/-! Each residual price comes from a ledger covering every assignment
of the eight directed edges of that diagram, including fresh endpoints. -/
namespace Levine.BookPair.ResidualTransfers

set_option maxRecDepth 65536

def rows : List (Fin 8371) := [0, 1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 8131, 8133, 8227, 8228, 8230]

theorem prices : Verified.AllPriced rows :=
  ⟨
    Row0000.priced,
    Row0001.priced,
    Row0002.priced,
    Row0003.priced,
    Row0004.priced,
    Row0006.priced,
    Row0007.priced,
    Row0008.priced,
    Row0009.priced,
    Row0010.priced,
    Row0011.priced,
    Row0012.priced,
    Row0013.priced,
    Row0014.priced,
    Row0015.priced,
    Row0016.priced,
    Row0017.priced,
    Row0018.priced,
    Row0019.priced,
    Row0020.priced,
    Row0021.priced,
    Row0022.priced,
    Row0023.priced,
    Row0024.priced,
    Row0031.priced,
    Row0032.priced,
    Row0033.priced,
    Row0034.priced,
    Row0035.priced,
    Row0036.priced,
    Row0037.priced,
    Row0038.priced,
    Row0039.priced,
    Row0040.priced,
    Row0041.priced,
    Row0042.priced,
    Row0043.priced,
    Row0044.priced,
    Row8131.priced,
    Row8133.priced,
    Row8227.priced,
    Row8228.priced,
    Row8230.priced,
    True.intro⟩

end Levine.BookPair.ResidualTransfers
