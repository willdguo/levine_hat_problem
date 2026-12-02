import Levine.MixedCertificates.Book4Part00
import Levine.MixedCertificates.Book4Part01
import Levine.MixedCertificates.Book4Part02
import Levine.MixedCertificates.Book4Part03
import Levine.MixedCertificates.Book4Part04
import Levine.MixedCertificates.Book4Part05
import Levine.MixedCertificates.Book4Part06
import Levine.MixedCertificates.Book4Part07
import Levine.MixedCertificates.Book4Part08
import Levine.MixedCertificates.Book4Part09
import Levine.MixedCertificates.Book4Part10
import Levine.MixedCertificates.Book4Part11
import Levine.MixedCertificates.Book4Part12
import Levine.MixedCertificates.Book4Part13
import Levine.MixedCertificates.Book4Part14

namespace Levine.Mixed.Data.Book4

def rows : List Entry := [Book4Part00.rows,Book4Part01.rows,Book4Part02.rows,Book4Part03.rows,Book4Part04.rows,Book4Part05.rows,Book4Part06.rows,Book4Part07.rows,Book4Part08.rows,Book4Part09.rows,Book4Part10.rows,Book4Part11.rows,Book4Part12.rows,Book4Part13.rows,Book4Part14.rows].flatten

theorem checked : rows.all (valid CorePrices.Tables.core0 CorePrices.Tables.core4)=true := by
  simp only [rows,List.flatten_cons,List.flatten_nil,List.all_append,List.all_nil,Bool.true_and,Book4Part00.checked,Book4Part01.checked,Book4Part02.checked,Book4Part03.checked,Book4Part04.checked,Book4Part05.checked,Book4Part06.checked,Book4Part07.checked,Book4Part08.checked,Book4Part09.checked,Book4Part10.checked,Book4Part11.checked,Book4Part12.checked,Book4Part13.checked,Book4Part14.checked]

theorem count : rows.length=1872 := by decide +kernel

theorem fails {row : Entry} (h : row∈rows) : (row.1.on 4).failsJoint := fails_of_mem checked h

end Levine.Mixed.Data.Book4
