import Levine.MixedCertificates.Book7Part00
import Levine.MixedCertificates.Book7Part01
import Levine.MixedCertificates.Book7Part02
import Levine.MixedCertificates.Book7Part03
import Levine.MixedCertificates.Book7Part04
import Levine.MixedCertificates.Book7Part05
import Levine.MixedCertificates.Book7Part06
import Levine.MixedCertificates.Book7Part07
import Levine.MixedCertificates.Book7Part08
import Levine.MixedCertificates.Book7Part09
import Levine.MixedCertificates.Book7Part10
import Levine.MixedCertificates.Book7Part11
import Levine.MixedCertificates.Book7Part12
import Levine.MixedCertificates.Book7Part13
import Levine.MixedCertificates.Book7Part14
import Levine.MixedCertificates.Book7Part15

namespace Levine.Mixed.Data.Book7

def rows : List Entry := [Book7Part00.rows,Book7Part01.rows,Book7Part02.rows,Book7Part03.rows,Book7Part04.rows,Book7Part05.rows,Book7Part06.rows,Book7Part07.rows,Book7Part08.rows,Book7Part09.rows,Book7Part10.rows,Book7Part11.rows,Book7Part12.rows,Book7Part13.rows,Book7Part14.rows,Book7Part15.rows].flatten

theorem checked : rows.all (valid CorePrices.Tables.core0 CorePrices.Tables.core7)=true := by
  simp only [rows,List.flatten_cons,List.flatten_nil,List.all_append,List.all_nil,Bool.true_and,Book7Part00.checked,Book7Part01.checked,Book7Part02.checked,Book7Part03.checked,Book7Part04.checked,Book7Part05.checked,Book7Part06.checked,Book7Part07.checked,Book7Part08.checked,Book7Part09.checked,Book7Part10.checked,Book7Part11.checked,Book7Part12.checked,Book7Part13.checked,Book7Part14.checked,Book7Part15.checked]

theorem count : rows.length=2016 := by decide +kernel

theorem fails {row : Entry} (h : row∈rows) : (row.1.on 7).failsJoint := fails_of_mem checked h

end Levine.Mixed.Data.Book7
