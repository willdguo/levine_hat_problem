import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow8227_01

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0896 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,1,8)],[0,3,4,5,7],611309568⟩

theorem verified8227_0896 : state8227_0896.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0896 (by kernel_check_true)

def state8227_0897 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,1,5)],[0,3,4,5,7],601663488⟩

theorem verified8227_0897 : state8227_0897.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0897 (by kernel_check_true)

def state8227_0898 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(6,1,7),(2,10,3)],[0,3,4,5,7],564621312⟩

theorem verified8227_0898 : state8227_0898.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0898 (by kernel_check_true)

def state8227_0899 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,9,3)],[0,3,4,5,7],561604608⟩

theorem verified8227_0899 : state8227_0899.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0899 (by kernel_check_true)

def state8227_0900 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,5,3)],[0,3,4,5,7],560259072⟩

theorem verified8227_0900 : state8227_0900.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0900 (by kernel_check_true)

def state8227_0901 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,2,3)],[0,3,4,5,7],559792128⟩

theorem verified8227_0901 : state8227_0901.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0901 (by kernel_check_true)

def state8227_0902 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,9),(3,0,2)],[0,2,4,5,7],651067392⟩

theorem verified8227_0902 : state8227_0902.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0902 (by kernel_check_true)

def state8227_0903 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,9),(3,0,1)],[0,2,4,5,7],624979968⟩

theorem verified8227_0903 : state8227_0903.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0903 (by kernel_check_true)

def state8227_0904 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(6,1,9),(3,0,10)],[0,2,4,5,7],609619968⟩

theorem verified8227_0904 : state8227_0904.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0904 (by kernel_check_true)

def state8227_0905 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,9),(3,0,4)],[0,2,4,5,7],614873088⟩

theorem verified8227_0905 : state8227_0905.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0905 (by kernel_check_true)

def state8227_0906 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,9),(3,0,6)],[0,2,4,5,7],611002368⟩

theorem verified8227_0906 : state8227_0906.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0906 (by kernel_check_true)

def state8227_0907 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,9),(3,0,9)],[0,2,4,5,7],609343488⟩

theorem verified8227_0907 : state8227_0907.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0907 (by kernel_check_true)

def state8227_0908 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,9),(3,0,7)],[0,2,4,5,7],605472768⟩

theorem verified8227_0908 : state8227_0908.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0908 (by kernel_check_true)

def state8227_0909 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,9),(3,0,5)],[0,2,4,5,7],605380608⟩

theorem verified8227_0909 : state8227_0909.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0909 (by kernel_check_true)

def state8227_0910 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(6,1,10),(3,0,2)],[0,2,4,5,7],627806208⟩

theorem verified8227_0910 : state8227_0910.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0910 (by kernel_check_true)

def state8227_0911 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(6,1,10),(3,0,1)],[0,2,4,5,7],590475264⟩

theorem verified8227_0911 : state8227_0911.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0911 (by kernel_check_true)

def state8227_0912 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,3),(6,1,10),(3,0,11)],[0,2,4,5,7],576804864⟩

theorem verified8227_0912 : state8227_0912.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0912 (by kernel_check_true)

def state8227_0913 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(6,1,10),(3,0,9)],[0,2,4,5,7],579637248⟩

theorem verified8227_0913 : state8227_0913.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0913 (by kernel_check_true)

def state8227_0914 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(6,1,10),(3,0,10)],[0,2,4,5,7],575176704⟩

theorem verified8227_0914 : state8227_0914.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0914 (by kernel_check_true)

def state8227_0915 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,3),(3,0,2)],[0,2,4,5,7],626239488⟩

theorem verified8227_0915 : state8227_0915.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0915 (by kernel_check_true)

def state8227_0916 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,3),(3,0,1)],[0,2,4,5,7],590290944⟩

theorem verified8227_0916 : state8227_0916.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0916 (by kernel_check_true)

def state8227_0917 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(6,1,3),(3,0,10)],[0,2,4,5,7],575299584⟩

theorem verified8227_0917 : state8227_0917.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0917 (by kernel_check_true)

def state8227_0918 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,5),(3,0,2)],[0,2,4,5,7],625072128⟩

theorem verified8227_0918 : state8227_0918.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0918 (by kernel_check_true)

def state8227_0919 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,5),(3,0,1)],[0,2,4,5,7],585867264⟩

theorem verified8227_0919 : state8227_0919.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0919 (by kernel_check_true)

def state8227_0920 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(6,1,5),(3,0,10)],[0,2,4,5,7],573702144⟩

theorem verified8227_0920 : state8227_0920.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0920 (by kernel_check_true)

def state8227_0921 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,2),(3,0,2)],[0,2,4,5,7],618651648⟩

theorem verified8227_0921 : state8227_0921.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0921 (by kernel_check_true)

def state8227_0922 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,2),(3,0,1)],[0,2,4,5,7],581566464⟩

theorem verified8227_0922 : state8227_0922.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0922 (by kernel_check_true)

def state8227_0923 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,4),(3,0,2)],[0,2,4,5,7],619511808⟩

theorem verified8227_0923 : state8227_0923.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0923 (by kernel_check_true)

def state8227_0924 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(6,1,4),(3,0,10)],[0,2,4,5,7],568233984⟩

theorem verified8227_0924 : state8227_0924.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0924 (by kernel_check_true)

def state8227_0925 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,6),(3,0,2)],[0,2,4,5,7],622583808⟩

theorem verified8227_0925 : state8227_0925.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0925 (by kernel_check_true)

def state8227_0926 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(6,1,6),(3,0,10)],[0,2,4,5,7],571428864⟩

theorem verified8227_0926 : state8227_0926.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0926 (by kernel_check_true)

def state8227_0927 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,8),(3,0,2)],[0,2,4,5,7],626515968⟩

theorem verified8227_0927 : state8227_0927.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0927 (by kernel_check_true)

def state8227_0928 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,8),(3,0,1)],[0,2,4,5,7],599875584⟩

theorem verified8227_0928 : state8227_0928.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0928 (by kernel_check_true)

def state8227_0929 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,1,8)],[0,2,3,4,5,7],401061888⟩

private def saved8227_0929 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0927 verified8227_0927 (
    PriceSearch.Saved.insert state8227_0928 verified8227_0928 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0929 : state8227_0929.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0929 state8227_0929 (by kernel_check_true)

def state8227_0930 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,1,6)],[0,2,3,4,5,7],398757888⟩

private def saved8227_0930 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0925 verified8227_0925 (
    PriceSearch.Saved.insert state8227_0926 verified8227_0926 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0930 : state8227_0930.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0930 state8227_0930 (by kernel_check_true)

def state8227_0931 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,1,2)],[0,2,3,4,5,7],396668928⟩

private def saved8227_0931 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0921 verified8227_0921 (
    PriceSearch.Saved.insert state8227_0922 verified8227_0922 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0931 : state8227_0931.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0931 state8227_0931 (by kernel_check_true)

def state8227_0932 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,1,4)],[0,2,3,4,5,7],395778048⟩

private def saved8227_0932 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0923 verified8227_0923 (
    PriceSearch.Saved.insert state8227_0924 verified8227_0924 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0932 : state8227_0932.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0932 state8227_0932 (by kernel_check_true)

def state8227_0933 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,1,7)],[0,2,3,4,5,7],438300672⟩

private def saved8227_0933 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0888 verified8227_0888 (
    PriceSearch.Saved.insert state8227_0889 verified8227_0889 (
    PriceSearch.Saved.insert state8227_0890 verified8227_0890 (
    PriceSearch.Saved.insert state8227_0891 verified8227_0891 (
    PriceSearch.Saved.insert state8227_0892 verified8227_0892 (
    PriceSearch.Saved.insert state8227_0893 verified8227_0893 (
    PriceSearch.Saved.insert state8227_0894 verified8227_0894 (
    PriceSearch.Saved.insert state8227_0895 verified8227_0895 (
    PriceSearch.Saved.insert state8227_0896 verified8227_0896 (
    PriceSearch.Saved.insert state8227_0897 verified8227_0897 (
    PriceSearch.Saved.insert state8227_0898 verified8227_0898 (
    PriceSearch.Saved.insert state8227_0899 verified8227_0899 (
    PriceSearch.Saved.insert state8227_0900 verified8227_0900 (
    PriceSearch.Saved.insert state8227_0901 verified8227_0901 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))))))

theorem verified8227_0933 : state8227_0933.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0933 state8227_0933 (by kernel_check_true)

def state8227_0934 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(6,1,10)],[0,2,3,4,5,7],403227648⟩

private def saved8227_0934 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0910 verified8227_0910 (
    PriceSearch.Saved.insert state8227_0911 verified8227_0911 (
    PriceSearch.Saved.insert state8227_0912 verified8227_0912 (
    PriceSearch.Saved.insert state8227_0913 verified8227_0913 (
    PriceSearch.Saved.insert state8227_0914 verified8227_0914 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_0934 : state8227_0934.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0934 state8227_0934 (by kernel_check_true)

def state8227_0935 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,1,9)],[0,2,3,4,5,7],432586752⟩

private def saved8227_0935 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0902 verified8227_0902 (
    PriceSearch.Saved.insert state8227_0903 verified8227_0903 (
    PriceSearch.Saved.insert state8227_0904 verified8227_0904 (
    PriceSearch.Saved.insert state8227_0905 verified8227_0905 (
    PriceSearch.Saved.insert state8227_0906 verified8227_0906 (
    PriceSearch.Saved.insert state8227_0907 verified8227_0907 (
    PriceSearch.Saved.insert state8227_0908 verified8227_0908 (
    PriceSearch.Saved.insert state8227_0909 verified8227_0909 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))

theorem verified8227_0935 : state8227_0935.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0935 state8227_0935 (by kernel_check_true)

def state8227_0936 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,1,5)],[0,2,3,4,5,7],400723968⟩

private def saved8227_0936 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0918 verified8227_0918 (
    PriceSearch.Saved.insert state8227_0919 verified8227_0919 (
    PriceSearch.Saved.insert state8227_0920 verified8227_0920 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0936 : state8227_0936.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0936 state8227_0936 (by kernel_check_true)

def state8227_0937 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,1,3)],[0,2,3,4,5,7],402167808⟩

private def saved8227_0937 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0915 verified8227_0915 (
    PriceSearch.Saved.insert state8227_0916 verified8227_0916 (
    PriceSearch.Saved.insert state8227_0917 verified8227_0917 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0937 : state8227_0937.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0937 state8227_0937 (by kernel_check_true)

def state8227_0938 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,1,0)],[0,2,3,4,5,7],374636544⟩

theorem verified8227_0938 : state8227_0938.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0938 (by kernel_check_true)

def state8227_0939 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,0,7)],[0,2,3,4,5,7],337440768⟩

theorem verified8227_0939 : state8227_0939.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0939 (by kernel_check_true)

def state8227_0940 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,0,9)],[0,2,3,4,5,7],329920512⟩

theorem verified8227_0940 : state8227_0940.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0940 (by kernel_check_true)

def state8227_0941 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(6,10,7)],[0,2,3,4,5,7],321589248⟩

theorem verified8227_0941 : state8227_0941.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0941 (by kernel_check_true)

def state8227_0942 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,2,7)],[0,2,3,4,5,7],322572288⟩

theorem verified8227_0942 : state8227_0942.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0942 (by kernel_check_true)

def state8227_0943 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,6,7)],[0,2,3,4,5,7],315998208⟩

theorem verified8227_0943 : state8227_0943.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0943 (by kernel_check_true)

def state8227_0944 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,4,7)],[0,2,3,4,5,7],321773568⟩

theorem verified8227_0944 : state8227_0944.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0944 (by kernel_check_true)

def state8227_0945 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(6,10,9)],[0,2,3,4,5,7],320867328⟩

theorem verified8227_0945 : state8227_0945.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0945 (by kernel_check_true)

def state8227_0946 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,5,7)],[0,2,3,4,5,7],321497088⟩

theorem verified8227_0946 : state8227_0946.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0946 (by kernel_check_true)

def state8227_0947 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,3,7)],[0,2,3,4,5,7],315537408⟩

theorem verified8227_0947 : state8227_0947.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0947 (by kernel_check_true)

def state8227_0948 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,2,9)],[0,2,3,4,5,7],321564672⟩

theorem verified8227_0948 : state8227_0948.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0948 (by kernel_check_true)

def state8227_0949 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,4,9)],[0,2,3,4,5,7],321564672⟩

theorem verified8227_0949 : state8227_0949.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0949 (by kernel_check_true)

def state8227_0950 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,8,7)],[0,2,3,4,5,7],310321152⟩

theorem verified8227_0950 : state8227_0950.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0950 (by kernel_check_true)

def state8227_0951 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,6,9)],[0,2,3,4,5,7],317325312⟩

theorem verified8227_0951 : state8227_0951.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0951 (by kernel_check_true)

def state8227_0952 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,5,9)],[0,2,3,4,5,7],315629568⟩

theorem verified8227_0952 : state8227_0952.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0952 (by kernel_check_true)

def state8227_0953 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(6,0,10)],[0,2,3,4,5,7],302419968⟩

theorem verified8227_0953 : state8227_0953.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0953 (by kernel_check_true)

def state8227_0954 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,3,9)],[0,2,3,4,5,7],318025728⟩

theorem verified8227_0954 : state8227_0954.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0954 (by kernel_check_true)

def state8227_0955 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,0,8)],[0,2,3,4,5,7],306929664⟩

theorem verified8227_0955 : state8227_0955.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0955 (by kernel_check_true)

def state8227_0956 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(6,10,8)],[0,2,3,4,5,7],279773184⟩

theorem verified8227_0956 : state8227_0956.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0956 (by kernel_check_true)

def state8227_0957 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,3),(6,10,11)],[0,2,3,4,5,7],275963904⟩

theorem verified8227_0957 : state8227_0957.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0957 (by kernel_check_true)

def state8227_0958 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(6,2,10)],[0,2,3,4,5,7],279656448⟩

theorem verified8227_0958 : state8227_0958.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0958 (by kernel_check_true)

def state8227_0959 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(6,4,10)],[0,2,3,4,5,7],279364608⟩

theorem verified8227_0959 : state8227_0959.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0959 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0960 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,8,9)],[0,2,3,4,5,7],308785152⟩

theorem verified8227_0960 : state8227_0960.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0960 (by kernel_check_true)

def state8227_0961 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,0,2)],[0,2,3,4,5,7],297381888⟩

theorem verified8227_0961 : state8227_0961.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0961 (by kernel_check_true)

def state8227_0962 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,0,4)],[0,2,3,4,5,7],294647808⟩

theorem verified8227_0962 : state8227_0962.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0962 (by kernel_check_true)

def state8227_0963 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,0,6)],[0,2,3,4,5,7],300785664⟩

theorem verified8227_0963 : state8227_0963.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0963 (by kernel_check_true)

def state8227_0964 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,0,3)],[0,2,3,4,5,7],291883008⟩

theorem verified8227_0964 : state8227_0964.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0964 (by kernel_check_true)

def state8227_0965 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,0,5)],[0,2,3,4,5,7],296337408⟩

theorem verified8227_0965 : state8227_0965.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0965 (by kernel_check_true)

def state8227_0966 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,5,8)],[0,2,3,4,5,7],280879104⟩

theorem verified8227_0966 : state8227_0966.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0966 (by kernel_check_true)

def state8227_0967 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,2,8)],[0,2,3,4,5,7],283705344⟩

theorem verified8227_0967 : state8227_0967.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0967 (by kernel_check_true)

def state8227_0968 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,4,6)],[0,2,3,4,5,7],280731648⟩

theorem verified8227_0968 : state8227_0968.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0968 (by kernel_check_true)

def state8227_0969 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,4,8)],[0,2,3,4,5,7],282968064⟩

theorem verified8227_0969 : state8227_0969.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0969 (by kernel_check_true)

def state8227_0970 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,4,3)],[0,2,3,4,5,7],279748608⟩

theorem verified8227_0970 : state8227_0970.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0970 (by kernel_check_true)

def state8227_0971 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,4,5)],[0,2,3,4,5,7],278335488⟩

theorem verified8227_0971 : state8227_0971.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0971 (by kernel_check_true)

def state8227_0972 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,7,9)],[0,2,3,4,5,7],278790144⟩

theorem verified8227_0972 : state8227_0972.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0972 (by kernel_check_true)

def state8227_0973 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(6,9,7)],[0,2,3,4,5,7],275841024⟩

theorem verified8227_0973 : state8227_0973.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0973 (by kernel_check_true)

def state8227_0974 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(6,3,10)],[0,2,3,4,5,7],276332544⟩

theorem verified8227_0974 : state8227_0974.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0974 (by kernel_check_true)

def state8227_0975 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(6,1,7),(2,1,3),(3,0,2)],[0,4,5,7],879931392⟩

theorem verified8227_0975 : state8227_0975.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0975 (by kernel_check_true)

def state8227_0976 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,5),(6,1,7),(2,1,3),(3,0,10)],[0,4,5,7],830957568⟩

theorem verified8227_0976 : state8227_0976.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0976 (by kernel_check_true)

def state8227_0977 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(6,1,7),(2,1,3),(3,0,6)],[0,4,5,7],831449088⟩

theorem verified8227_0977 : state8227_0977.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0977 (by kernel_check_true)

def state8227_0978 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(6,1,7),(2,1,3),(3,0,9)],[0,4,5,7],834029568⟩

theorem verified8227_0978 : state8227_0978.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0978 (by kernel_check_true)

def state8227_0979 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(6,1,7),(2,1,3),(3,0,7)],[0,4,5,7],826871808⟩

theorem verified8227_0979 : state8227_0979.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0979 (by kernel_check_true)

def state8227_0980 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(6,1,7),(2,1,3),(3,0,3)],[0,4,5,7],827854848⟩

theorem verified8227_0980 : state8227_0980.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0980 (by kernel_check_true)

def state8227_0981 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(6,1,7),(2,1,3),(3,0,1)],[0,4,5,7],826472448⟩

theorem verified8227_0981 : state8227_0981.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0981 (by kernel_check_true)

def state8227_0982 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,1,3)],[0,3,4,5,7],665014272⟩

private def saved8227_0982 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0975 verified8227_0975 (
    PriceSearch.Saved.insert state8227_0976 verified8227_0976 (
    PriceSearch.Saved.insert state8227_0977 verified8227_0977 (
    PriceSearch.Saved.insert state8227_0978 verified8227_0978 (
    PriceSearch.Saved.insert state8227_0979 verified8227_0979 (
    PriceSearch.Saved.insert state8227_0980 verified8227_0980 (
    PriceSearch.Saved.insert state8227_0981 verified8227_0981 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))

theorem verified8227_0982 : state8227_0982.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0982 state8227_0982 (by kernel_check_true)

def state8227_0983 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(6,1,7),(2,1,10)],[0,3,4,5,7],613429248⟩

theorem verified8227_0983 : state8227_0983.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0983 (by kernel_check_true)

def state8227_0984 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,1,7)],[0,3,4,5,7],614135808⟩

theorem verified8227_0984 : state8227_0984.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0984 (by kernel_check_true)

def state8227_0985 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,1,4)],[0,3,4,5,7],609896448⟩

theorem verified8227_0985 : state8227_0985.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0985 (by kernel_check_true)

def state8227_0986 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,1,2)],[0,3,4,5,7],608022528⟩

theorem verified8227_0986 : state8227_0986.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0986 (by kernel_check_true)

def state8227_0987 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,1,0)],[0,3,4,5,7],610295808⟩

theorem verified8227_0987 : state8227_0987.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0987 (by kernel_check_true)

def state8227_0988 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,1,9)],[0,3,4,5,7],605650944⟩

theorem verified8227_0988 : state8227_0988.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0988 (by kernel_check_true)

def state8227_0989 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,1,8)],[0,3,4,5,7],611463168⟩

theorem verified8227_0989 : state8227_0989.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0989 (by kernel_check_true)

def state8227_0990 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,1,6)],[0,3,4,5,7],607862784⟩

theorem verified8227_0990 : state8227_0990.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0990 (by kernel_check_true)

def state8227_0991 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,1,5)],[0,3,4,5,7],594628608⟩

theorem verified8227_0991 : state8227_0991.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0991 (by kernel_check_true)

def state8227_0992 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(6,1,7),(2,10,3)],[0,3,4,5,7],564123648⟩

theorem verified8227_0992 : state8227_0992.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0992 (by kernel_check_true)

def state8227_0993 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,9,3)],[0,3,4,5,7],561942528⟩

theorem verified8227_0993 : state8227_0993.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0993 (by kernel_check_true)

def state8227_0994 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,8,3)],[0,3,4,5,7],559730688⟩

theorem verified8227_0994 : state8227_0994.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0994 (by kernel_check_true)

def state8227_0995 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,7,3)],[0,3,4,5,7],557862912⟩

theorem verified8227_0995 : state8227_0995.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0995 (by kernel_check_true)

def state8227_0996 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,5,3)],[0,3,4,5,7],558747648⟩

theorem verified8227_0996 : state8227_0996.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0996 (by kernel_check_true)

def state8227_0997 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,9),(3,0,2)],[0,2,4,5,7],646705152⟩

theorem verified8227_0997 : state8227_0997.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0997 (by kernel_check_true)

def state8227_0998 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(6,1,9),(3,0,10)],[0,2,4,5,7],606732288⟩

theorem verified8227_0998 : state8227_0998.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0998 (by kernel_check_true)

def state8227_0999 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,9),(3,0,7)],[0,2,4,5,7],611401728⟩

theorem verified8227_0999 : state8227_0999.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0999 (by kernel_check_true)

def state8227_1000 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,9),(3,0,6)],[0,2,4,5,7],608544768⟩

theorem verified8227_1000 : state8227_1000.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1000 (by kernel_check_true)

def state8227_1001 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,9),(3,0,4)],[0,2,4,5,7],609681408⟩

theorem verified8227_1001 : state8227_1001.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1001 (by kernel_check_true)

def state8227_1002 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,9),(3,0,3)],[0,2,4,5,7],605380608⟩

theorem verified8227_1002 : state8227_1002.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1002 (by kernel_check_true)

def state8227_1003 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,9),(3,0,9)],[0,2,4,5,7],601817088⟩

theorem verified8227_1003 : state8227_1003.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1003 (by kernel_check_true)

def state8227_1004 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,9),(3,0,1)],[0,2,4,5,7],602707968⟩

theorem verified8227_1004 : state8227_1004.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1004 (by kernel_check_true)

def state8227_1005 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(6,1,10),(3,0,2)],[0,2,4,5,7],625287168⟩

theorem verified8227_1005 : state8227_1005.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1005 (by kernel_check_true)

def state8227_1006 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(6,1,10),(3,0,7)],[0,2,4,5,7],576712704⟩

theorem verified8227_1006 : state8227_1006.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1006 (by kernel_check_true)

def state8227_1007 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,5),(6,1,10),(3,0,11)],[0,2,4,5,7],575238144⟩

theorem verified8227_1007 : state8227_1007.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1007 (by kernel_check_true)

def state8227_1008 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(6,1,10),(3,0,1)],[0,2,4,5,7],571920384⟩

theorem verified8227_1008 : state8227_1008.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1008 (by kernel_check_true)

def state8227_1009 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(6,1,10),(3,0,9)],[0,2,4,5,7],576466944⟩

theorem verified8227_1009 : state8227_1009.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1009 (by kernel_check_true)

def state8227_1010 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,3),(3,0,2)],[0,2,4,5,7],624580608⟩

theorem verified8227_1010 : state8227_1010.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1010 (by kernel_check_true)

def state8227_1011 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,3),(3,0,7)],[0,2,4,5,7],574193664⟩

theorem verified8227_1011 : state8227_1011.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1011 (by kernel_check_true)

def state8227_1012 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(6,1,3),(3,0,10)],[0,2,4,5,7],574562304⟩

theorem verified8227_1012 : state8227_1012.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1012 (by kernel_check_true)

def state8227_1013 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,5),(3,0,2)],[0,2,4,5,7],621692928⟩

theorem verified8227_1013 : state8227_1013.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1013 (by kernel_check_true)

def state8227_1014 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,5),(3,0,7)],[0,2,4,5,7],578371584⟩

theorem verified8227_1014 : state8227_1014.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1014 (by kernel_check_true)

def state8227_1015 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(6,1,5),(3,0,10)],[0,2,4,5,7],571305984⟩

theorem verified8227_1015 : state8227_1015.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1015 (by kernel_check_true)

def state8227_1016 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,2),(3,0,2)],[0,2,4,5,7],618498048⟩

theorem verified8227_1016 : state8227_1016.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1016 (by kernel_check_true)

def state8227_1017 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,2),(3,0,7)],[0,2,4,5,7],577019904⟩

theorem verified8227_1017 : state8227_1017.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1017 (by kernel_check_true)

def state8227_1018 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,4),(3,0,2)],[0,2,4,5,7],617822208⟩

theorem verified8227_1018 : state8227_1018.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1018 (by kernel_check_true)

def state8227_1019 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(6,1,4),(3,0,10)],[0,2,4,5,7],567435264⟩

theorem verified8227_1019 : state8227_1019.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1019 (by kernel_check_true)

def state8227_1020 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,6),(3,0,2)],[0,2,4,5,7],620832768⟩

theorem verified8227_1020 : state8227_1020.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1020 (by kernel_check_true)

def state8227_1021 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(6,1,6),(3,0,10)],[0,2,4,5,7],570691584⟩

theorem verified8227_1021 : state8227_1021.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1021 (by kernel_check_true)

def state8227_1022 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,8),(3,0,2)],[0,2,4,5,7],620556288⟩

theorem verified8227_1022 : state8227_1022.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1022 (by kernel_check_true)

def state8227_1023 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(6,1,8),(3,0,7)],[0,2,4,5,7],574685184⟩

theorem verified8227_1023 : state8227_1023.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1023 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_1024 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(6,1,8),(3,0,10)],[0,2,4,5,7],570691584⟩

theorem verified8227_1024 : state8227_1024.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1024 (by kernel_check_true)

def state8227_1025 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,1,2)],[0,2,3,4,5,7],401061888⟩

private def saved8227_1025 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1016 verified8227_1016 (
    PriceSearch.Saved.insert state8227_1017 verified8227_1017 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_1025 : state8227_1025.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1025 state8227_1025 (by kernel_check_true)

def state8227_1026 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,1,6)],[0,2,3,4,5,7],398757888⟩

private def saved8227_1026 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1020 verified8227_1020 (
    PriceSearch.Saved.insert state8227_1021 verified8227_1021 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_1026 : state8227_1026.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1026 state8227_1026 (by kernel_check_true)

def state8227_1027 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,1,9)],[0,2,3,4,5,7],432586752⟩

private def saved8227_1027 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0997 verified8227_0997 (
    PriceSearch.Saved.insert state8227_0998 verified8227_0998 (
    PriceSearch.Saved.insert state8227_0999 verified8227_0999 (
    PriceSearch.Saved.insert state8227_1000 verified8227_1000 (
    PriceSearch.Saved.insert state8227_1001 verified8227_1001 (
    PriceSearch.Saved.insert state8227_1002 verified8227_1002 (
    PriceSearch.Saved.insert state8227_1003 verified8227_1003 (
    PriceSearch.Saved.insert state8227_1004 verified8227_1004 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))

theorem verified8227_1027 : state8227_1027.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1027 state8227_1027 (by kernel_check_true)

def state8227_1028 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,1,4)],[0,2,3,4,5,7],395778048⟩

private def saved8227_1028 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1018 verified8227_1018 (
    PriceSearch.Saved.insert state8227_1019 verified8227_1019 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_1028 : state8227_1028.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1028 state8227_1028 (by kernel_check_true)

def state8227_1029 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(6,1,10)],[0,2,3,4,5,7],403227648⟩

private def saved8227_1029 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1005 verified8227_1005 (
    PriceSearch.Saved.insert state8227_1006 verified8227_1006 (
    PriceSearch.Saved.insert state8227_1007 verified8227_1007 (
    PriceSearch.Saved.insert state8227_1008 verified8227_1008 (
    PriceSearch.Saved.insert state8227_1009 verified8227_1009 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_1029 : state8227_1029.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1029 state8227_1029 (by kernel_check_true)

def state8227_1030 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,1,7)],[0,2,3,4,5,7],438300672⟩

private def saved8227_1030 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0982 verified8227_0982 (
    PriceSearch.Saved.insert state8227_0983 verified8227_0983 (
    PriceSearch.Saved.insert state8227_0984 verified8227_0984 (
    PriceSearch.Saved.insert state8227_0985 verified8227_0985 (
    PriceSearch.Saved.insert state8227_0986 verified8227_0986 (
    PriceSearch.Saved.insert state8227_0987 verified8227_0987 (
    PriceSearch.Saved.insert state8227_0988 verified8227_0988 (
    PriceSearch.Saved.insert state8227_0989 verified8227_0989 (
    PriceSearch.Saved.insert state8227_0990 verified8227_0990 (
    PriceSearch.Saved.insert state8227_0991 verified8227_0991 (
    PriceSearch.Saved.insert state8227_0992 verified8227_0992 (
    PriceSearch.Saved.insert state8227_0993 verified8227_0993 (
    PriceSearch.Saved.insert state8227_0994 verified8227_0994 (
    PriceSearch.Saved.insert state8227_0995 verified8227_0995 (
    PriceSearch.Saved.insert state8227_0996 verified8227_0996 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))))))

theorem verified8227_1030 : state8227_1030.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1030 state8227_1030 (by kernel_check_true)

def state8227_1031 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,1,3)],[0,2,3,4,5,7],400723968⟩

private def saved8227_1031 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1010 verified8227_1010 (
    PriceSearch.Saved.insert state8227_1011 verified8227_1011 (
    PriceSearch.Saved.insert state8227_1012 verified8227_1012 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_1031 : state8227_1031.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1031 state8227_1031 (by kernel_check_true)

def state8227_1032 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,1,5)],[0,2,3,4,5,7],402167808⟩

private def saved8227_1032 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1013 verified8227_1013 (
    PriceSearch.Saved.insert state8227_1014 verified8227_1014 (
    PriceSearch.Saved.insert state8227_1015 verified8227_1015 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_1032 : state8227_1032.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1032 state8227_1032 (by kernel_check_true)

def state8227_1033 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,1,8)],[0,2,3,4,5,7],396668928⟩

private def saved8227_1033 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1022 verified8227_1022 (
    PriceSearch.Saved.insert state8227_1023 verified8227_1023 (
    PriceSearch.Saved.insert state8227_1024 verified8227_1024 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_1033 : state8227_1033.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1033 state8227_1033 (by kernel_check_true)

def state8227_1034 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,1,0)],[0,2,3,4,5,7],374636544⟩

theorem verified8227_1034 : state8227_1034.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1034 (by kernel_check_true)

def state8227_1035 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,0,7)],[0,2,3,4,5,7],337440768⟩

theorem verified8227_1035 : state8227_1035.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1035 (by kernel_check_true)

def state8227_1036 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(6,10,7)],[0,2,3,4,5,7],321589248⟩

theorem verified8227_1036 : state8227_1036.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1036 (by kernel_check_true)

def state8227_1037 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,4,7)],[0,2,3,4,5,7],321773568⟩

theorem verified8227_1037 : state8227_1037.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1037 (by kernel_check_true)

def state8227_1038 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,0,9)],[0,2,3,4,5,7],329920512⟩

theorem verified8227_1038 : state8227_1038.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1038 (by kernel_check_true)

def state8227_1039 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,8,7)],[0,2,3,4,5,7],322572288⟩

theorem verified8227_1039 : state8227_1039.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1039 (by kernel_check_true)

def state8227_1040 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,3,7)],[0,2,3,4,5,7],321497088⟩

theorem verified8227_1040 : state8227_1040.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1040 (by kernel_check_true)

def state8227_1041 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,5,7)],[0,2,3,4,5,7],315537408⟩

theorem verified8227_1041 : state8227_1041.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1041 (by kernel_check_true)

def state8227_1042 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,4,9)],[0,2,3,4,5,7],321564672⟩

theorem verified8227_1042 : state8227_1042.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1042 (by kernel_check_true)

def state8227_1043 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,6,7)],[0,2,3,4,5,7],315998208⟩

theorem verified8227_1043 : state8227_1043.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1043 (by kernel_check_true)

def state8227_1044 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,2,7)],[0,2,3,4,5,7],310321152⟩

theorem verified8227_1044 : state8227_1044.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1044 (by kernel_check_true)

def state8227_1045 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(6,10,9)],[0,2,3,4,5,7],320867328⟩

theorem verified8227_1045 : state8227_1045.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1045 (by kernel_check_true)

def state8227_1046 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,8,9)],[0,2,3,4,5,7],321564672⟩

theorem verified8227_1046 : state8227_1046.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1046 (by kernel_check_true)

def state8227_1047 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,6,9)],[0,2,3,4,5,7],317325312⟩

theorem verified8227_1047 : state8227_1047.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1047 (by kernel_check_true)

def state8227_1048 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(6,0,10)],[0,2,3,4,5,7],302419968⟩

theorem verified8227_1048 : state8227_1048.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1048 (by kernel_check_true)

def state8227_1049 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(6,10,2)],[0,2,3,4,5,7],279773184⟩

theorem verified8227_1049 : state8227_1049.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1049 (by kernel_check_true)

def state8227_1050 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,5),(6,10,11)],[0,2,3,4,5,7],275963904⟩

theorem verified8227_1050 : state8227_1050.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1050 (by kernel_check_true)

def state8227_1051 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(6,4,10)],[0,2,3,4,5,7],279364608⟩

theorem verified8227_1051 : state8227_1051.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1051 (by kernel_check_true)

def state8227_1052 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(6,8,10)],[0,2,3,4,5,7],279656448⟩

theorem verified8227_1052 : state8227_1052.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1052 (by kernel_check_true)

def state8227_1053 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,3,9)],[0,2,3,4,5,7],315629568⟩

theorem verified8227_1053 : state8227_1053.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1053 (by kernel_check_true)

def state8227_1054 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,5,9)],[0,2,3,4,5,7],318025728⟩

theorem verified8227_1054 : state8227_1054.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1054 (by kernel_check_true)

def state8227_1055 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,2,9)],[0,2,3,4,5,7],308785152⟩

theorem verified8227_1055 : state8227_1055.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1055 (by kernel_check_true)

def state8227_1056 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,0,2)],[0,2,3,4,5,7],306929664⟩

theorem verified8227_1056 : state8227_1056.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1056 (by kernel_check_true)

def state8227_1057 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,0,4)],[0,2,3,4,5,7],294647808⟩

theorem verified8227_1057 : state8227_1057.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1057 (by kernel_check_true)

def state8227_1058 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,0,6)],[0,2,3,4,5,7],300785664⟩

theorem verified8227_1058 : state8227_1058.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1058 (by kernel_check_true)

def state8227_1059 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,0,8)],[0,2,3,4,5,7],297381888⟩

theorem verified8227_1059 : state8227_1059.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1059 (by kernel_check_true)

def state8227_1060 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,0,3)],[0,2,3,4,5,7],296337408⟩

theorem verified8227_1060 : state8227_1060.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1060 (by kernel_check_true)

def state8227_1061 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,0,5)],[0,2,3,4,5,7],291883008⟩

theorem verified8227_1061 : state8227_1061.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1061 (by kernel_check_true)

def state8227_1062 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,3,2)],[0,2,3,4,5,7],280879104⟩

theorem verified8227_1062 : state8227_1062.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1062 (by kernel_check_true)

def state8227_1063 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,4,6)],[0,2,3,4,5,7],280731648⟩

theorem verified8227_1063 : state8227_1063.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1063 (by kernel_check_true)

def state8227_1064 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,8,2)],[0,2,3,4,5,7],283705344⟩

theorem verified8227_1064 : state8227_1064.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1064 (by kernel_check_true)

def state8227_1065 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,4,2)],[0,2,3,4,5,7],282968064⟩

theorem verified8227_1065 : state8227_1065.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1065 (by kernel_check_true)

def state8227_1066 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,4,3)],[0,2,3,4,5,7],278335488⟩

theorem verified8227_1066 : state8227_1066.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1066 (by kernel_check_true)

def state8227_1067 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,4,5)],[0,2,3,4,5,7],279748608⟩

theorem verified8227_1067 : state8227_1067.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1067 (by kernel_check_true)

def state8227_1068 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,7,9)],[0,2,3,4,5,7],278790144⟩

theorem verified8227_1068 : state8227_1068.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1068 (by kernel_check_true)

def state8227_1069 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(6,9,7)],[0,2,3,4,5,7],275841024⟩

theorem verified8227_1069 : state8227_1069.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1069 (by kernel_check_true)

def state8227_1070 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(6,3,10)],[0,2,3,4,5,7],276860928⟩

theorem verified8227_1070 : state8227_1070.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1070 (by kernel_check_true)

def state8227_1071 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(6,1,7),(3,0,2)],[0,2,4,5,7],654446592⟩

theorem verified8227_1071 : state8227_1071.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1071 (by kernel_check_true)

def state8227_1072 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(6,1,7),(3,0,1)],[0,2,4,5,7],605779968⟩

theorem verified8227_1072 : state8227_1072.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1072 (by kernel_check_true)

def state8227_1073 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,6),(6,1,7),(3,0,10)],[0,2,4,5,7],604796928⟩

theorem verified8227_1073 : state8227_1073.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1073 (by kernel_check_true)

def state8227_1074 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(6,1,7),(3,0,7)],[0,2,4,5,7],596748288⟩

theorem verified8227_1074 : state8227_1074.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1074 (by kernel_check_true)

def state8227_1075 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(6,1,7),(3,0,9)],[0,2,4,5,7],608759808⟩

theorem verified8227_1075 : state8227_1075.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1075 (by kernel_check_true)

def state8227_1076 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(6,1,7),(3,0,4)],[0,2,4,5,7],598069248⟩

theorem verified8227_1076 : state8227_1076.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1076 (by kernel_check_true)

def state8227_1077 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(6,1,7),(3,0,3)],[0,2,4,5,7],599973888⟩

theorem verified8227_1077 : state8227_1077.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1077 (by kernel_check_true)

def state8227_1078 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(6,1,7),(3,0,5)],[0,2,4,5,7],598960128⟩

theorem verified8227_1078 : state8227_1078.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1078 (by kernel_check_true)

def state8227_1079 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(6,1,9),(3,0,2)],[0,2,4,5,7],629809152⟩

theorem verified8227_1079 : state8227_1079.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1079 (by kernel_check_true)

def state8227_1080 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(6,1,9),(3,0,1)],[0,2,4,5,7],590112768⟩

theorem verified8227_1080 : state8227_1080.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1080 (by kernel_check_true)

def state8227_1081 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(6,1,9),(3,0,7)],[0,2,4,5,7],587563008⟩

theorem verified8227_1081 : state8227_1081.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1081 (by kernel_check_true)

def state8227_1082 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,6),(6,1,10),(7,0,11)],[0,2,3,4,5],549355008⟩

theorem verified8227_1082 : state8227_1082.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1082 (by kernel_check_true)

def state8227_1083 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,6),(6,1,10),(7,0,6)],[0,2,3,4,5],579222528⟩

theorem verified8227_1083 : state8227_1083.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1083 (by kernel_check_true)

def state8227_1084 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,6),(6,1,10),(7,0,9)],[0,2,3,4,5],550729728⟩

theorem verified8227_1084 : state8227_1084.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1084 (by kernel_check_true)

def state8227_1085 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,1,9)],[0,2,3,4,5,7],413786112⟩

private def saved8227_1085 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1079 verified8227_1079 (
    PriceSearch.Saved.insert state8227_1080 verified8227_1080 (
    PriceSearch.Saved.insert state8227_1081 verified8227_1081 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_1085 : state8227_1085.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1085 state8227_1085 (by kernel_check_true)

def state8227_1086 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,6),(6,1,10)],[0,2,3,4,5,7],385247232⟩

private def saved8227_1086 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1082 verified8227_1082 (
    PriceSearch.Saved.insert state8227_1083 verified8227_1083 (
    PriceSearch.Saved.insert state8227_1084 verified8227_1084 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_1086 : state8227_1086.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1086 state8227_1086 (by kernel_check_true)

def state8227_1087 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,1,7)],[0,2,3,4,5,7],423923712⟩

private def saved8227_1087 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1071 verified8227_1071 (
    PriceSearch.Saved.insert state8227_1072 verified8227_1072 (
    PriceSearch.Saved.insert state8227_1073 verified8227_1073 (
    PriceSearch.Saved.insert state8227_1074 verified8227_1074 (
    PriceSearch.Saved.insert state8227_1075 verified8227_1075 (
    PriceSearch.Saved.insert state8227_1076 verified8227_1076 (
    PriceSearch.Saved.insert state8227_1077 verified8227_1077 (
    PriceSearch.Saved.insert state8227_1078 verified8227_1078 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))

theorem verified8227_1087 : state8227_1087.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1087 state8227_1087 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_1088 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,1,3)],[0,2,3,4,5,7],384841728⟩

theorem verified8227_1088 : state8227_1088.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1088 (by kernel_check_true)

def state8227_1089 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,1,5)],[0,2,3,4,5,7],384841728⟩

theorem verified8227_1089 : state8227_1089.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1089 (by kernel_check_true)

def state8227_1090 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,1,4)],[0,2,3,4,5,7],378642432⟩

theorem verified8227_1090 : state8227_1090.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1090 (by kernel_check_true)

def state8227_1091 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,1,8)],[0,2,3,4,5,7],379133952⟩

theorem verified8227_1091 : state8227_1091.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1091 (by kernel_check_true)

def state8227_1092 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,1,2)],[0,2,3,4,5,7],379133952⟩

theorem verified8227_1092 : state8227_1092.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1092 (by kernel_check_true)

def state8227_1093 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,1,6)],[0,2,3,4,5,7],381984768⟩

theorem verified8227_1093 : state8227_1093.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1093 (by kernel_check_true)

def state8227_1094 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,1,0)],[0,2,3,4,5,7],360327168⟩

theorem verified8227_1094 : state8227_1094.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1094 (by kernel_check_true)

def state8227_1095 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,0,7)],[0,2,3,4,5,7],329367552⟩

theorem verified8227_1095 : state8227_1095.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1095 (by kernel_check_true)

def state8227_1096 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,6),(6,10,7)],[0,2,3,4,5,7],313771008⟩

theorem verified8227_1096 : state8227_1096.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1096 (by kernel_check_true)

def state8227_1097 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,2,7)],[0,2,3,4,5,7],311881728⟩

theorem verified8227_1097 : state8227_1097.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1097 (by kernel_check_true)

def state8227_1098 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,4,7)],[0,2,3,4,5,7],315721728⟩

theorem verified8227_1098 : state8227_1098.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1098 (by kernel_check_true)

def state8227_1099 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,0,9)],[0,2,3,4,5,7],321196032⟩

theorem verified8227_1099 : state8227_1099.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1099 (by kernel_check_true)

def state8227_1100 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,3,7)],[0,2,3,4,5,7],311881728⟩

theorem verified8227_1100 : state8227_1100.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1100 (by kernel_check_true)

def state8227_1101 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,5,7)],[0,2,3,4,5,7],311881728⟩

theorem verified8227_1101 : state8227_1101.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1101 (by kernel_check_true)

def state8227_1102 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,8,7)],[0,2,3,4,5,7],311881728⟩

theorem verified8227_1102 : state8227_1102.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1102 (by kernel_check_true)

def state8227_1103 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,6,7)],[0,2,3,4,5,7],304017408⟩

theorem verified8227_1103 : state8227_1103.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1103 (by kernel_check_true)

def state8227_1104 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(6,2,9)],[0,2,3,4,5,7],313946112⟩

theorem verified8227_1104 : state8227_1104.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1104 (by kernel_check_true)

def state8227_1105 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,7),(6,1,7),(2,1,3),(3,0,2)],[0,4,5,7],878333952⟩

theorem verified8227_1105 : state8227_1105.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1105 (by kernel_check_true)

def state8227_1106 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,7),(6,1,7),(2,1,3),(3,0,10)],[0,4,5,7],829698048⟩

theorem verified8227_1106 : state8227_1106.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1106 (by kernel_check_true)

def state8227_1107 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,7),(6,1,7),(2,1,3),(3,0,6)],[0,4,5,7],830957568⟩

theorem verified8227_1107 : state8227_1107.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1107 (by kernel_check_true)

def state8227_1108 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,7),(6,1,7),(2,1,3),(3,0,5)],[0,4,5,7],826871808⟩

theorem verified8227_1108 : state8227_1108.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1108 (by kernel_check_true)

def state8227_1109 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,7),(6,1,7),(2,1,3),(3,0,9)],[0,4,5,7],827086848⟩

theorem verified8227_1109 : state8227_1109.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1109 (by kernel_check_true)

def state8227_1110 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,7),(6,1,7),(2,1,3),(3,0,1)],[0,4,5,7],829452288⟩

theorem verified8227_1110 : state8227_1110.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1110 (by kernel_check_true)

def state8227_1111 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,7),(6,1,7),(2,1,3),(3,0,3)],[0,4,5,7],824260608⟩

theorem verified8227_1111 : state8227_1111.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1111 (by kernel_check_true)

def state8227_1112 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,1,3)],[0,3,4,5,7],664645632⟩

private def saved8227_1112 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1105 verified8227_1105 (
    PriceSearch.Saved.insert state8227_1106 verified8227_1106 (
    PriceSearch.Saved.insert state8227_1107 verified8227_1107 (
    PriceSearch.Saved.insert state8227_1108 verified8227_1108 (
    PriceSearch.Saved.insert state8227_1109 verified8227_1109 (
    PriceSearch.Saved.insert state8227_1110 verified8227_1110 (
    PriceSearch.Saved.insert state8227_1111 verified8227_1111 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))

theorem verified8227_1112 : state8227_1112.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1112 state8227_1112 (by kernel_check_true)

def state8227_1113 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,7),(2,1,10)],[0,3,4,5,7],612907008⟩

theorem verified8227_1113 : state8227_1113.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1113 (by kernel_check_true)

def state8227_1114 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,1,2)],[0,3,4,5,7],609712128⟩

theorem verified8227_1114 : state8227_1114.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1114 (by kernel_check_true)

def state8227_1115 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,1,8)],[0,3,4,5,7],612630528⟩

theorem verified8227_1115 : state8227_1115.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1115 (by kernel_check_true)

def state8227_1116 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,1,7)],[0,3,4,5,7],610971648⟩

theorem verified8227_1116 : state8227_1116.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1116 (by kernel_check_true)

def state8227_1117 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,1,0)],[0,3,4,5,7],610418688⟩

theorem verified8227_1117 : state8227_1117.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1117 (by kernel_check_true)

def state8227_1118 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,1,4)],[0,3,4,5,7],608299008⟩

theorem verified8227_1118 : state8227_1118.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1118 (by kernel_check_true)

def state8227_1119 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,1,9)],[0,3,4,5,7],606640128⟩

theorem verified8227_1119 : state8227_1119.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1119 (by kernel_check_true)

def state8227_1120 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,1,6)],[0,3,4,5,7],602800128⟩

theorem verified8227_1120 : state8227_1120.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1120 (by kernel_check_true)

def state8227_1121 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,1,5)],[0,3,4,5,7],596748288⟩

theorem verified8227_1121 : state8227_1121.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1121 (by kernel_check_true)

def state8227_1122 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,7),(2,10,3)],[0,3,4,5,7],560136192⟩

theorem verified8227_1122 : state8227_1122.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1122 (by kernel_check_true)

def state8227_1123 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,9,3)],[0,3,4,5,7],558594048⟩

theorem verified8227_1123 : state8227_1123.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1123 (by kernel_check_true)

def state8227_1124 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,7,3)],[0,3,4,5,7],550121472⟩

theorem verified8227_1124 : state8227_1124.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1124 (by kernel_check_true)

def state8227_1125 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,9),(3,0,2)],[0,2,4,5,7],645414912⟩

theorem verified8227_1125 : state8227_1125.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1125 (by kernel_check_true)

def state8227_1126 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,9),(3,0,10)],[0,2,4,5,7],606286848⟩

theorem verified8227_1126 : state8227_1126.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1126 (by kernel_check_true)

def state8227_1127 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,9),(3,0,5)],[0,2,4,5,7],611401728⟩

theorem verified8227_1127 : state8227_1127.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1127 (by kernel_check_true)

def state8227_1128 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,9),(3,0,6)],[0,2,4,5,7],608698368⟩

theorem verified8227_1128 : state8227_1128.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1128 (by kernel_check_true)

def state8227_1129 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,9),(3,0,4)],[0,2,4,5,7],608882688⟩

theorem verified8227_1129 : state8227_1129.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1129 (by kernel_check_true)

def state8227_1130 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,9),(3,0,9)],[0,2,4,5,7],610326528⟩

theorem verified8227_1130 : state8227_1130.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1130 (by kernel_check_true)

def state8227_1131 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,9),(3,0,1)],[0,2,4,5,7],602093568⟩

theorem verified8227_1131 : state8227_1131.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1131 (by kernel_check_true)

def state8227_1132 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,9),(3,0,3)],[0,2,4,5,7],605472768⟩

theorem verified8227_1132 : state8227_1132.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1132 (by kernel_check_true)

def state8227_1133 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,10),(3,0,2)],[0,2,4,5,7],624964608⟩

theorem verified8227_1133 : state8227_1133.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1133 (by kernel_check_true)

def state8227_1134 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,7),(6,1,10),(3,0,11)],[0,2,4,5,7],574623744⟩

theorem verified8227_1134 : state8227_1134.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1134 (by kernel_check_true)

def state8227_1135 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,10),(3,0,1)],[0,2,4,5,7],573149184⟩

theorem verified8227_1135 : state8227_1135.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1135 (by kernel_check_true)

def state8227_1136 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,10),(3,0,9)],[0,2,4,5,7],578224128⟩

theorem verified8227_1136 : state8227_1136.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1136 (by kernel_check_true)

def state8227_1137 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,10),(3,0,10)],[0,2,4,5,7],576473088⟩

theorem verified8227_1137 : state8227_1137.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1137 (by kernel_check_true)

def state8227_1138 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,3),(3,0,2)],[0,2,4,5,7],623259648⟩

theorem verified8227_1138 : state8227_1138.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1138 (by kernel_check_true)

def state8227_1139 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,3),(3,0,10)],[0,2,4,5,7],573456384⟩

theorem verified8227_1139 : state8227_1139.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1139 (by kernel_check_true)

def state8227_1140 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,3),(3,0,9)],[0,2,4,5,7],578985984⟩

theorem verified8227_1140 : state8227_1140.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1140 (by kernel_check_true)

def state8227_1141 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,5),(3,0,2)],[0,2,4,5,7],623566848⟩

theorem verified8227_1141 : state8227_1141.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1141 (by kernel_check_true)

def state8227_1142 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,5),(3,0,10)],[0,2,4,5,7],572780544⟩

theorem verified8227_1142 : state8227_1142.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1142 (by kernel_check_true)

def state8227_1143 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,5),(3,0,1)],[0,2,4,5,7],568664064⟩

theorem verified8227_1143 : state8227_1143.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1143 (by kernel_check_true)

def state8227_1144 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,2),(3,0,2)],[0,2,4,5,7],616654848⟩

theorem verified8227_1144 : state8227_1144.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1144 (by kernel_check_true)

def state8227_1145 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,2),(3,0,10)],[0,2,4,5,7],564240384⟩

theorem verified8227_1145 : state8227_1145.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1145 (by kernel_check_true)

def state8227_1146 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,4),(3,0,2)],[0,2,4,5,7],622983168⟩

theorem verified8227_1146 : state8227_1146.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1146 (by kernel_check_true)

def state8227_1147 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,4),(3,0,10)],[0,2,4,5,7],571490304⟩

theorem verified8227_1147 : state8227_1147.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1147 (by kernel_check_true)

def state8227_1148 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,6),(3,0,2)],[0,2,4,5,7],624519168⟩

theorem verified8227_1148 : state8227_1148.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1148 (by kernel_check_true)

def state8227_1149 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,6),(3,0,10)],[0,2,4,5,7],573947904⟩

theorem verified8227_1149 : state8227_1149.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1149 (by kernel_check_true)

def state8227_1150 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,1,8),(3,0,2)],[0,2,4,5,7],619173888⟩

theorem verified8227_1150 : state8227_1150.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1150 (by kernel_check_true)

def state8227_1151 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,1,8),(3,0,10)],[0,2,4,5,7],567926784⟩

theorem verified8227_1151 : state8227_1151.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1151 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_1152 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,8)],[0,2,3,4,5,7],394795008⟩

private def saved8227_1152 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1150 verified8227_1150 (
    PriceSearch.Saved.insert state8227_1151 verified8227_1151 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_1152 : state8227_1152.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1152 state8227_1152 (by kernel_check_true)

def state8227_1153 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,6)],[0,2,3,4,5,7],404250624⟩

private def saved8227_1153 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1148 verified8227_1148 (
    PriceSearch.Saved.insert state8227_1149 verified8227_1149 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_1153 : state8227_1153.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1153 state8227_1153 (by kernel_check_true)

def state8227_1154 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,4)],[0,2,3,4,5,7],403826688⟩

private def saved8227_1154 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1146 verified8227_1146 (
    PriceSearch.Saved.insert state8227_1147 verified8227_1147 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_1154 : state8227_1154.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1154 state8227_1154 (by kernel_check_true)

def state8227_1155 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,2)],[0,2,3,4,5,7],394795008⟩

private def saved8227_1155 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1144 verified8227_1144 (
    PriceSearch.Saved.insert state8227_1145 verified8227_1145 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_1155 : state8227_1155.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1155 state8227_1155 (by kernel_check_true)

def state8227_1156 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,1,10)],[0,2,3,4,5,7],404164608⟩

private def saved8227_1156 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1133 verified8227_1133 (
    PriceSearch.Saved.insert state8227_1134 verified8227_1134 (
    PriceSearch.Saved.insert state8227_1135 verified8227_1135 (
    PriceSearch.Saved.insert state8227_1136 verified8227_1136 (
    PriceSearch.Saved.insert state8227_1137 verified8227_1137 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_1156 : state8227_1156.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1156 state8227_1156 (by kernel_check_true)

def state8227_1157 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,7)],[0,2,3,4,5,7],438362112⟩

private def saved8227_1157 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1112 verified8227_1112 (
    PriceSearch.Saved.insert state8227_1113 verified8227_1113 (
    PriceSearch.Saved.insert state8227_1114 verified8227_1114 (
    PriceSearch.Saved.insert state8227_1115 verified8227_1115 (
    PriceSearch.Saved.insert state8227_1116 verified8227_1116 (
    PriceSearch.Saved.insert state8227_1117 verified8227_1117 (
    PriceSearch.Saved.insert state8227_1118 verified8227_1118 (
    PriceSearch.Saved.insert state8227_1119 verified8227_1119 (
    PriceSearch.Saved.insert state8227_1120 verified8227_1120 (
    PriceSearch.Saved.insert state8227_1121 verified8227_1121 (
    PriceSearch.Saved.insert state8227_1122 verified8227_1122 (
    PriceSearch.Saved.insert state8227_1123 verified8227_1123 (
    PriceSearch.Saved.insert state8227_1124 verified8227_1124 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))))

theorem verified8227_1157 : state8227_1157.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1157 state8227_1157 (by kernel_check_true)

def state8227_1158 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,9)],[0,2,3,4,5,7],429023232⟩

private def saved8227_1158 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1125 verified8227_1125 (
    PriceSearch.Saved.insert state8227_1126 verified8227_1126 (
    PriceSearch.Saved.insert state8227_1127 verified8227_1127 (
    PriceSearch.Saved.insert state8227_1128 verified8227_1128 (
    PriceSearch.Saved.insert state8227_1129 verified8227_1129 (
    PriceSearch.Saved.insert state8227_1130 verified8227_1130 (
    PriceSearch.Saved.insert state8227_1131 verified8227_1131 (
    PriceSearch.Saved.insert state8227_1132 verified8227_1132 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))

theorem verified8227_1158 : state8227_1158.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1158 state8227_1158 (by kernel_check_true)

def state8227_1159 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,3)],[0,2,3,4,5,7],403021824⟩

private def saved8227_1159 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1138 verified8227_1138 (
    PriceSearch.Saved.insert state8227_1139 verified8227_1139 (
    PriceSearch.Saved.insert state8227_1140 verified8227_1140 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_1159 : state8227_1159.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1159 state8227_1159 (by kernel_check_true)

def state8227_1160 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,5)],[0,2,3,4,5,7],403021824⟩

private def saved8227_1160 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1141 verified8227_1141 (
    PriceSearch.Saved.insert state8227_1142 verified8227_1142 (
    PriceSearch.Saved.insert state8227_1143 verified8227_1143 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_1160 : state8227_1160.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1160 state8227_1160 (by kernel_check_true)

def state8227_1161 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,0)],[0,2,3,4,5,7],378568704⟩

theorem verified8227_1161 : state8227_1161.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1161 (by kernel_check_true)

def state8227_1162 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,7)],[0,2,3,4,5,7],322732032⟩

theorem verified8227_1162 : state8227_1162.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1162 (by kernel_check_true)

def state8227_1163 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,7)],[0,2,3,4,5,7],318824448⟩

theorem verified8227_1163 : state8227_1163.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1163 (by kernel_check_true)

def state8227_1164 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,2,7)],[0,2,3,4,5,7],316213248⟩

theorem verified8227_1164 : state8227_1164.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1164 (by kernel_check_true)

def state8227_1165 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,9)],[0,2,3,4,5,7],321957888⟩

theorem verified8227_1165 : state8227_1165.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1165 (by kernel_check_true)

def state8227_1166 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,4,7)],[0,2,3,4,5,7],313331712⟩

theorem verified8227_1166 : state8227_1166.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1166 (by kernel_check_true)

def state8227_1167 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,6,7)],[0,2,3,4,5,7],314001408⟩

theorem verified8227_1167 : state8227_1167.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1167 (by kernel_check_true)

def state8227_1168 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,3,7)],[0,2,3,4,5,7],313761792⟩

theorem verified8227_1168 : state8227_1168.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1168 (by kernel_check_true)

def state8227_1169 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,2,9)],[0,2,3,4,5,7],320581632⟩

theorem verified8227_1169 : state8227_1169.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1169 (by kernel_check_true)

def state8227_1170 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,5,7)],[0,2,3,4,5,7],313761792⟩

theorem verified8227_1170 : state8227_1170.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1170 (by kernel_check_true)

def state8227_1171 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,8,7)],[0,2,3,4,5,7],316213248⟩

theorem verified8227_1171 : state8227_1171.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1171 (by kernel_check_true)

def state8227_1172 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,9)],[0,2,3,4,5,7],330596352⟩

theorem verified8227_1172 : state8227_1172.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1172 (by kernel_check_true)

def state8227_1173 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,8,9)],[0,2,3,4,5,7],320581632⟩

theorem verified8227_1173 : state8227_1173.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1173 (by kernel_check_true)

def state8227_1174 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,5,9)],[0,2,3,4,5,7],316489728⟩

theorem verified8227_1174 : state8227_1174.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1174 (by kernel_check_true)

def state8227_1175 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,6,9)],[0,2,3,4,5,7],319537152⟩

theorem verified8227_1175 : state8227_1175.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1175 (by kernel_check_true)

def state8227_1176 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,0,10)],[0,2,3,4,5,7],297750528⟩

theorem verified8227_1176 : state8227_1176.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1176 (by kernel_check_true)

def state8227_1177 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,3,9)],[0,2,3,4,5,7],316489728⟩

theorem verified8227_1177 : state8227_1177.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1177 (by kernel_check_true)

def state8227_1178 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,4,9)],[0,2,3,4,5,7],310259712⟩

theorem verified8227_1178 : state8227_1178.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1178 (by kernel_check_true)

def state8227_1179 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,2)],[0,2,3,4,5,7],294340608⟩

theorem verified8227_1179 : state8227_1179.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1179 (by kernel_check_true)

def state8227_1180 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,4)],[0,2,3,4,5,7],294395904⟩

theorem verified8227_1180 : state8227_1180.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1180 (by kernel_check_true)

def state8227_1181 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,6)],[0,2,3,4,5,7],296552448⟩

theorem verified8227_1181 : state8227_1181.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1181 (by kernel_check_true)

def state8227_1182 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,8)],[0,2,3,4,5,7],294340608⟩

theorem verified8227_1182 : state8227_1182.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1182 (by kernel_check_true)

def state8227_1183 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,3)],[0,2,3,4,5,7],291391488⟩

theorem verified8227_1183 : state8227_1183.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1183 (by kernel_check_true)

def state8227_1184 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,5)],[0,2,3,4,5,7],291391488⟩

theorem verified8227_1184 : state8227_1184.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1184 (by kernel_check_true)

def state8227_1185 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,7),(6,10,11)],[0,2,3,4,5,7],274427904⟩

theorem verified8227_1185 : state8227_1185.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1185 (by kernel_check_true)

def state8227_1186 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,7,9)],[0,2,3,4,5,7],278790144⟩

theorem verified8227_1186 : state8227_1186.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1186 (by kernel_check_true)

def state8227_1187 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,3,10)],[0,2,3,4,5,7],274311168⟩

theorem verified8227_1187 : state8227_1187.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1187 (by kernel_check_true)

def state8227_1188 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,5,10)],[0,2,3,4,5,7],274311168⟩

theorem verified8227_1188 : state8227_1188.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1188 (by kernel_check_true)

def state8227_1189 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,4)],[0,2,3,4,5,7],274550784⟩

theorem verified8227_1189 : state8227_1189.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1189 (by kernel_check_true)

def state8227_1190 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,6)],[0,2,3,4,5,7],274550784⟩

theorem verified8227_1190 : state8227_1190.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1190 (by kernel_check_true)

def state8227_1191 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,2,8)],[0,2,3,4,5,7],277315584⟩

theorem verified8227_1191 : state8227_1191.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1191 (by kernel_check_true)

def state8227_1192 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,5,3)],[0,2,3,4,5,7],277315584⟩

theorem verified8227_1192 : state8227_1192.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1192 (by kernel_check_true)

def state8227_1193 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,8,2)],[0,2,3,4,5,7],277315584⟩

theorem verified8227_1193 : state8227_1193.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1193 (by kernel_check_true)

def state8227_1194 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,2,10)],[0,2,3,4,5,7],276516864⟩

theorem verified8227_1194 : state8227_1194.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1194 (by kernel_check_true)

def state8227_1195 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,6,10)],[0,2,3,4,5,7],273712128⟩

theorem verified8227_1195 : state8227_1195.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1195 (by kernel_check_true)

def state8227_1196 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,8,10)],[0,2,3,4,5,7],276516864⟩

theorem verified8227_1196 : state8227_1196.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1196 (by kernel_check_true)

def state8227_1197 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,3)],[0,2,3,4,5,7],274059264⟩

theorem verified8227_1197 : state8227_1197.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1197 (by kernel_check_true)

def state8227_1198 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,5)],[0,2,3,4,5,7],274059264⟩

theorem verified8227_1198 : state8227_1198.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1198 (by kernel_check_true)

def state8227_1199 : PriceSearch.SearchPosition := ⟨5,11,[(1,10,4),(6,1,7),(3,0,2)],[0,2,4,5,7],621023232⟩

theorem verified8227_1199 : state8227_1199.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1199 (by kernel_check_true)

def state8227_1200 : PriceSearch.SearchPosition := ⟨5,12,[(1,10,4),(6,1,7),(3,0,11)],[0,2,4,5,7],567324672⟩

theorem verified8227_1200 : state8227_1200.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1200 (by kernel_check_true)

def state8227_1201 : PriceSearch.SearchPosition := ⟨5,11,[(1,10,4),(6,1,7),(3,0,1)],[0,2,4,5,7],567211008⟩

theorem verified8227_1201 : state8227_1201.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1201 (by kernel_check_true)

def state8227_1202 : PriceSearch.SearchPosition := ⟨5,11,[(1,10,4),(6,1,7),(3,0,9)],[0,2,4,5,7],569238528⟩

theorem verified8227_1202 : state8227_1202.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1202 (by kernel_check_true)

def state8227_1203 : PriceSearch.SearchPosition := ⟨5,11,[(1,10,4),(6,1,7),(3,0,10)],[0,2,4,5,7],564492288⟩

theorem verified8227_1203 : state8227_1203.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1203 (by kernel_check_true)

def state8227_1204 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,4),(6,1,7)],[0,2,3,4,5,7],390531072⟩

private def saved8227_1204 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1199 verified8227_1199 (
    PriceSearch.Saved.insert state8227_1200 verified8227_1200 (
    PriceSearch.Saved.insert state8227_1201 verified8227_1201 (
    PriceSearch.Saved.insert state8227_1202 verified8227_1202 (
    PriceSearch.Saved.insert state8227_1203 verified8227_1203 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_1204 : state8227_1204.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1204 state8227_1204 (by kernel_check_true)

def state8227_1205 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,4),(6,1,9)],[0,2,3,4,5,7],372406272⟩

theorem verified8227_1205 : state8227_1205.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1205 (by kernel_check_true)

def state8227_1206 : PriceSearch.SearchPosition := ⟨6,12,[(1,10,4),(6,1,11)],[0,2,3,4,5,7],350011392⟩

theorem verified8227_1206 : state8227_1206.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1206 (by kernel_check_true)

def state8227_1207 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,4),(6,1,8)],[0,2,3,4,5,7],345802752⟩

theorem verified8227_1207 : state8227_1207.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1207 (by kernel_check_true)

def state8227_1208 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,4),(6,1,10)],[0,2,3,4,5,7],349028352⟩

theorem verified8227_1208 : state8227_1208.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1208 (by kernel_check_true)

def state8227_1209 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,4),(6,1,3)],[0,2,3,4,5,7],347246592⟩

theorem verified8227_1209 : state8227_1209.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1209 (by kernel_check_true)

def state8227_1210 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,4),(6,1,5)],[0,2,3,4,5,7],347246592⟩

theorem verified8227_1210 : state8227_1210.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1210 (by kernel_check_true)

def state8227_1211 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,4),(6,1,2)],[0,2,3,4,5,7],345802752⟩

theorem verified8227_1211 : state8227_1211.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1211 (by kernel_check_true)

def state8227_1212 : PriceSearch.SearchPosition := ⟨6,11,[(1,10,4),(6,1,4)],[0,2,3,4,5,7],345096192⟩

theorem verified8227_1212 : state8227_1212.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1212 (by kernel_check_true)

def state8227_1213 : PriceSearch.SearchPosition := ⟨5,10,[(1,7,4),(6,1,7),(7,0,6)],[0,2,3,4,5],603389952⟩

theorem verified8227_1213 : state8227_1213.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1213 (by kernel_check_true)

def state8227_1214 : PriceSearch.SearchPosition := ⟨5,11,[(1,7,4),(6,1,7),(7,0,10)],[0,2,3,4,5],551872512⟩

theorem verified8227_1214 : state8227_1214.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1214 (by kernel_check_true)

def state8227_1215 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,4),(6,1,7)],[0,2,3,4,5,7],388227072⟩

private def saved8227_1215 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1213 verified8227_1213 (
    PriceSearch.Saved.insert state8227_1214 verified8227_1214 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_1215 : state8227_1215.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1215 state8227_1215 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_1216 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,4),(6,1,9)],[0,2,3,4,5,7],369303552⟩

theorem verified8227_1216 : state8227_1216.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1216 (by kernel_check_true)

def state8227_1217 : PriceSearch.SearchPosition := ⟨6,11,[(1,7,4),(6,1,10)],[0,2,3,4,5,7],348690432⟩

theorem verified8227_1217 : state8227_1217.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1217 (by kernel_check_true)

def state8227_1218 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,4),(6,1,8)],[0,2,3,4,5,7],345526272⟩

theorem verified8227_1218 : state8227_1218.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1218 (by kernel_check_true)

def state8227_1219 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,4),(6,1,3)],[0,2,3,4,5,7],345403392⟩

theorem verified8227_1219 : state8227_1219.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1219 (by kernel_check_true)

def state8227_1220 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,4),(6,1,5)],[0,2,3,4,5,7],345403392⟩

theorem verified8227_1220 : state8227_1220.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1220 (by kernel_check_true)

def state8227_1221 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,4),(6,1,2)],[0,2,3,4,5,7],345526272⟩

theorem verified8227_1221 : state8227_1221.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1221 (by kernel_check_true)

def state8227_1222 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,4),(6,1,6)],[0,2,3,4,5,7],339689472⟩

theorem verified8227_1222 : state8227_1222.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1222 (by kernel_check_true)

def state8227_1223 : PriceSearch.SearchPosition := ⟨5,10,[(1,2,4),(7,0,6),(3,0,2)],[0,2,4,5,6],610455552⟩

theorem verified8227_1223 : state8227_1223.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1223 (by kernel_check_true)

def state8227_1224 : PriceSearch.SearchPosition := ⟨6,10,[(1,2,4),(7,0,6)],[0,2,3,4,5,6],383311872⟩

private def saved8227_1224 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1223 verified8227_1223 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_1224 : state8227_1224.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1224 state8227_1224 (by kernel_check_true)

def state8227_1225 : PriceSearch.SearchPosition := ⟨6,11,[(1,2,4),(7,0,10)],[0,2,3,4,5,6],336125952⟩

theorem verified8227_1225 : state8227_1225.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1225 (by kernel_check_true)

def state8227_1226 : PriceSearch.SearchPosition := ⟨6,10,[(1,2,4),(7,0,1)],[0,2,3,4,5,6],336863232⟩

theorem verified8227_1226 : state8227_1226.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1226 (by kernel_check_true)

def state8227_1227 : PriceSearch.SearchPosition := ⟨6,10,[(1,2,4),(7,0,3)],[0,2,3,4,5,6],334528512⟩

theorem verified8227_1227 : state8227_1227.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1227 (by kernel_check_true)

def state8227_1228 : PriceSearch.SearchPosition := ⟨5,10,[(1,8,4),(7,0,6),(3,0,2)],[0,2,4,5,6],609964032⟩

theorem verified8227_1228 : state8227_1228.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1228 (by kernel_check_true)

def state8227_1229 : PriceSearch.SearchPosition := ⟨6,10,[(1,8,4),(7,0,6)],[0,2,3,4,5,6],383311872⟩

private def saved8227_1229 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1228 verified8227_1228 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_1229 : state8227_1229.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1229 state8227_1229 (by kernel_check_true)

def state8227_1230 : PriceSearch.SearchPosition := ⟨6,11,[(1,8,4),(7,0,10)],[0,2,3,4,5,6],336125952⟩

theorem verified8227_1230 : state8227_1230.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1230 (by kernel_check_true)

def state8227_1231 : PriceSearch.SearchPosition := ⟨6,10,[(1,8,4),(7,0,1)],[0,2,3,4,5,6],336863232⟩

theorem verified8227_1231 : state8227_1231.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1231 (by kernel_check_true)

def state8227_1232 : PriceSearch.SearchPosition := ⟨5,10,[(1,9,4),(7,0,6),(6,1,7)],[0,2,3,4,5],596815872⟩

theorem verified8227_1232 : state8227_1232.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1232 (by kernel_check_true)

def state8227_1233 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(7,0,6)],[0,2,3,4,5,6],387366912⟩

private def saved8227_1233 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1232 verified8227_1232 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_1233 : state8227_1233.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1233 state8227_1233 (by kernel_check_true)

def state8227_1234 : PriceSearch.SearchPosition := ⟨6,11,[(1,9,4),(7,0,10)],[0,2,3,4,5,6],339873792⟩

theorem verified8227_1234 : state8227_1234.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1234 (by kernel_check_true)

def state8227_1235 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(7,0,1)],[0,2,3,4,5,6],344690688⟩

theorem verified8227_1235 : state8227_1235.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1235 (by kernel_check_true)

def state8227_1236 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(7,0,2)],[0,2,3,4,5,6],337907712⟩

theorem verified8227_1236 : state8227_1236.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1236 (by kernel_check_true)

def state8227_1237 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,4),(7,0,8)],[0,2,3,4,5,6],337907712⟩

theorem verified8227_1237 : state8227_1237.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1237 (by kernel_check_true)

def state8227_1238 : PriceSearch.SearchPosition := ⟨5,10,[(1,6,4),(7,0,6),(6,1,7)],[0,2,3,4,5],613834752⟩

theorem verified8227_1238 : state8227_1238.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1238 (by kernel_check_true)

def state8227_1239 : PriceSearch.SearchPosition := ⟨5,10,[(1,6,4),(7,0,6),(6,1,9)],[0,2,3,4,5],589996032⟩

theorem verified8227_1239 : state8227_1239.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1239 (by kernel_check_true)

def state8227_1240 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,4),(7,0,6)],[0,2,3,4,5,6],387612672⟩

private def saved8227_1240 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1238 verified8227_1238 (
    PriceSearch.Saved.insert state8227_1239 verified8227_1239 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_1240 : state8227_1240.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1240 state8227_1240 (by kernel_check_true)

def state8227_1241 : PriceSearch.SearchPosition := ⟨6,11,[(1,6,4),(7,0,10)],[0,2,3,4,5,6],339965952⟩

theorem verified8227_1241 : state8227_1241.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1241 (by kernel_check_true)

def state8227_1242 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,4),(7,0,9)],[0,2,3,4,5,6],337047552⟩

theorem verified8227_1242 : state8227_1242.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1242 (by kernel_check_true)

def state8227_1243 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,4),(7,0,8)],[0,2,3,4,5,6],337231872⟩

theorem verified8227_1243 : state8227_1243.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1243 (by kernel_check_true)

def state8227_1244 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,4),(7,0,2)],[0,2,3,4,5,6],337231872⟩

theorem verified8227_1244 : state8227_1244.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1244 (by kernel_check_true)

def state8227_1245 : PriceSearch.SearchPosition := ⟨5,10,[(1,3,4),(7,0,6),(3,0,2)],[0,2,4,5,6],610332672⟩

theorem verified8227_1245 : state8227_1245.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1245 (by kernel_check_true)

def state8227_1246 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,4),(7,0,6)],[0,2,3,4,5,6],384172032⟩

private def saved8227_1246 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1245 verified8227_1245 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_1246 : state8227_1246.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1246 state8227_1246 (by kernel_check_true)

def state8227_1247 : PriceSearch.SearchPosition := ⟨6,11,[(1,3,4),(7,0,10)],[0,2,3,4,5,6],337201152⟩

theorem verified8227_1247 : state8227_1247.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1247 (by kernel_check_true)

def state8227_1248 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,4),(7,0,2)],[0,2,3,4,5,6],336678912⟩

theorem verified8227_1248 : state8227_1248.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1248 (by kernel_check_true)

def state8227_1249 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,4),(7,0,1)],[0,2,3,4,5,6],340672512⟩

theorem verified8227_1249 : state8227_1249.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1249 (by kernel_check_true)

def state8227_1250 : PriceSearch.SearchPosition := ⟨5,10,[(1,5,4),(7,0,6),(3,0,2)],[0,2,4,5,6],612913152⟩

theorem verified8227_1250 : state8227_1250.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1250 (by kernel_check_true)

def state8227_1251 : PriceSearch.SearchPosition := ⟨6,10,[(1,5,4),(7,0,6)],[0,2,3,4,5,6],384172032⟩

private def saved8227_1251 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1250 verified8227_1250 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_1251 : state8227_1251.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1251 state8227_1251 (by kernel_check_true)

def state8227_1252 : PriceSearch.SearchPosition := ⟨6,11,[(1,5,4),(7,0,10)],[0,2,3,4,5,6],337201152⟩

theorem verified8227_1252 : state8227_1252.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1252 (by kernel_check_true)

def state8227_1253 : PriceSearch.SearchPosition := ⟨6,10,[(1,5,4),(7,0,8)],[0,2,3,4,5,6],336678912⟩

theorem verified8227_1253 : state8227_1253.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1253 (by kernel_check_true)

def state8227_1254 : PriceSearch.SearchPosition := ⟨6,10,[(1,5,4),(7,0,1)],[0,2,3,4,5,6],340672512⟩

theorem verified8227_1254 : state8227_1254.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1254 (by kernel_check_true)

def state8227_1255 : PriceSearch.SearchPosition := ⟨6,10,[(1,1,4),(7,0,6)],[0,2,3,4,5,6],375693312⟩

theorem verified8227_1255 : state8227_1255.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1255 (by kernel_check_true)

def state8227_1256 : PriceSearch.SearchPosition := ⟨6,11,[(1,1,4),(7,0,10)],[0,2,3,4,5,6],334497792⟩

theorem verified8227_1256 : state8227_1256.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1256 (by kernel_check_true)

def state8227_1257 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,7)],[0,2,3,4,5,6,7],215457792⟩

private def saved8227_1257 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1152 verified8227_1152 (
    PriceSearch.Saved.insert state8227_1153 verified8227_1153 (
    PriceSearch.Saved.insert state8227_1154 verified8227_1154 (
    PriceSearch.Saved.insert state8227_1155 verified8227_1155 (
    PriceSearch.Saved.insert state8227_1156 verified8227_1156 (
    PriceSearch.Saved.insert state8227_1157 verified8227_1157 (
    PriceSearch.Saved.insert state8227_1158 verified8227_1158 (
    PriceSearch.Saved.insert state8227_1159 verified8227_1159 (
    PriceSearch.Saved.insert state8227_1160 verified8227_1160 (
    PriceSearch.Saved.insert state8227_1161 verified8227_1161 (
    PriceSearch.Saved.insert state8227_1162 verified8227_1162 (
    PriceSearch.Saved.insert state8227_1163 verified8227_1163 (
    PriceSearch.Saved.insert state8227_1164 verified8227_1164 (
    PriceSearch.Saved.insert state8227_1165 verified8227_1165 (
    PriceSearch.Saved.insert state8227_1166 verified8227_1166 (
    PriceSearch.Saved.insert state8227_1167 verified8227_1167 (
    PriceSearch.Saved.insert state8227_1168 verified8227_1168 (
    PriceSearch.Saved.insert state8227_1169 verified8227_1169 (
    PriceSearch.Saved.insert state8227_1170 verified8227_1170 (
    PriceSearch.Saved.insert state8227_1171 verified8227_1171 (
    PriceSearch.Saved.insert state8227_1172 verified8227_1172 (
    PriceSearch.Saved.insert state8227_1173 verified8227_1173 (
    PriceSearch.Saved.insert state8227_1174 verified8227_1174 (
    PriceSearch.Saved.insert state8227_1175 verified8227_1175 (
    PriceSearch.Saved.insert state8227_1176 verified8227_1176 (
    PriceSearch.Saved.insert state8227_1177 verified8227_1177 (
    PriceSearch.Saved.insert state8227_1178 verified8227_1178 (
    PriceSearch.Saved.insert state8227_1179 verified8227_1179 (
    PriceSearch.Saved.insert state8227_1180 verified8227_1180 (
    PriceSearch.Saved.insert state8227_1181 verified8227_1181 (
    PriceSearch.Saved.insert state8227_1182 verified8227_1182 (
    PriceSearch.Saved.insert state8227_1183 verified8227_1183 (
    PriceSearch.Saved.insert state8227_1184 verified8227_1184 (
    PriceSearch.Saved.insert state8227_1185 verified8227_1185 (
    PriceSearch.Saved.insert state8227_1186 verified8227_1186 (
    PriceSearch.Saved.insert state8227_1187 verified8227_1187 (
    PriceSearch.Saved.insert state8227_1188 verified8227_1188 (
    PriceSearch.Saved.insert state8227_1189 verified8227_1189 (
    PriceSearch.Saved.insert state8227_1190 verified8227_1190 (
    PriceSearch.Saved.insert state8227_1191 verified8227_1191 (
    PriceSearch.Saved.insert state8227_1192 verified8227_1192 (
    PriceSearch.Saved.insert state8227_1193 verified8227_1193 (
    PriceSearch.Saved.insert state8227_1194 verified8227_1194 (
    PriceSearch.Saved.insert state8227_1195 verified8227_1195 (
    PriceSearch.Saved.insert state8227_1196 verified8227_1196 (
    PriceSearch.Saved.insert state8227_1197 verified8227_1197 (
    PriceSearch.Saved.insert state8227_1198 verified8227_1198 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8227_1257 : state8227_1257.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1257 state8227_1257 (by kernel_check_true)

def state8227_1258 : PriceSearch.SearchPosition := ⟨7,11,[(1,0,10)],[0,2,3,4,5,6,7],225411072⟩

private def saved8227_1258 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0591 verified8227_0591 (
    PriceSearch.Saved.insert state8227_0592 verified8227_0592 (
    PriceSearch.Saved.insert state8227_0593 verified8227_0593 (
    PriceSearch.Saved.insert state8227_0594 verified8227_0594 (
    PriceSearch.Saved.insert state8227_0595 verified8227_0595 (
    PriceSearch.Saved.insert state8227_0596 verified8227_0596 (
    PriceSearch.Saved.insert state8227_0597 verified8227_0597 (
    PriceSearch.Saved.insert state8227_0598 verified8227_0598 (
    PriceSearch.Saved.insert state8227_0599 verified8227_0599 (
    PriceSearch.Saved.insert state8227_0600 verified8227_0600 (
    PriceSearch.Saved.insert state8227_0601 verified8227_0601 (
    PriceSearch.Saved.insert state8227_0602 verified8227_0602 (
    PriceSearch.Saved.insert state8227_0603 verified8227_0603 (
    PriceSearch.Saved.insert state8227_0604 verified8227_0604 (
    PriceSearch.Saved.insert state8227_0605 verified8227_0605 (
    PriceSearch.Saved.insert state8227_0606 verified8227_0606 (
    PriceSearch.Saved.insert state8227_0607 verified8227_0607 (
    PriceSearch.Saved.insert state8227_0608 verified8227_0608 (
    PriceSearch.Saved.insert state8227_0609 verified8227_0609 (
    PriceSearch.Saved.insert state8227_0610 verified8227_0610 (
    PriceSearch.Saved.insert state8227_0611 verified8227_0611 (
    PriceSearch.Saved.insert state8227_0612 verified8227_0612 (
    PriceSearch.Saved.insert state8227_0613 verified8227_0613 (
    PriceSearch.Saved.insert state8227_0614 verified8227_0614 (
    PriceSearch.Saved.insert state8227_0615 verified8227_0615 (
    PriceSearch.Saved.insert state8227_0616 verified8227_0616 (
    PriceSearch.Saved.insert state8227_0617 verified8227_0617 (
    PriceSearch.Saved.insert state8227_0618 verified8227_0618 (
    PriceSearch.Saved.insert state8227_0619 verified8227_0619 (
    PriceSearch.Saved.insert state8227_0620 verified8227_0620 (
    PriceSearch.Saved.insert state8227_0621 verified8227_0621 (
    PriceSearch.Saved.insert state8227_0622 verified8227_0622 (
    PriceSearch.Saved.insert state8227_0623 verified8227_0623 (
    PriceSearch.Saved.insert state8227_0624 verified8227_0624 (
    PriceSearch.Saved.insert state8227_0625 verified8227_0625 (
    PriceSearch.Saved.insert state8227_0626 verified8227_0626 (
    PriceSearch.Saved.insert state8227_0627 verified8227_0627 (
    PriceSearch.Saved.insert state8227_0628 verified8227_0628 (
    PriceSearch.Saved.insert state8227_0629 verified8227_0629 (
    PriceSearch.Saved.insert state8227_0630 verified8227_0630 (
    PriceSearch.Saved.insert state8227_0631 verified8227_0631 (
    PriceSearch.Saved.insert state8227_0632 verified8227_0632 (
    PriceSearch.Saved.insert state8227_0633 verified8227_0633 (
    PriceSearch.Saved.insert state8227_0634 verified8227_0634 (
    PriceSearch.Saved.insert state8227_0635 verified8227_0635 (
    PriceSearch.Saved.insert state8227_0636 verified8227_0636 (
    PriceSearch.Saved.insert state8227_0637 verified8227_0637 (
    PriceSearch.Saved.insert state8227_0638 verified8227_0638 (
    PriceSearch.Saved.insert state8227_0639 verified8227_0639 (
    PriceSearch.Saved.insert state8227_0640 verified8227_0640 (
    PriceSearch.Saved.insert state8227_0641 verified8227_0641 (
    PriceSearch.Saved.insert state8227_0642 verified8227_0642 (
    PriceSearch.Saved.insert state8227_0643 verified8227_0643 (
    PriceSearch.Saved.insert state8227_0644 verified8227_0644 (
    PriceSearch.Saved.insert state8227_0645 verified8227_0645 (
    PriceSearch.Saved.insert state8227_0646 verified8227_0646 (
    PriceSearch.Saved.insert state8227_0647 verified8227_0647 (
    PriceSearch.Saved.insert state8227_0648 verified8227_0648 (
    PriceSearch.Saved.insert state8227_0649 verified8227_0649 (
    PriceSearch.Saved.insert state8227_0650 verified8227_0650 (
    PriceSearch.Saved.insert state8227_0651 verified8227_0651 (
    PriceSearch.Saved.insert state8227_0652 verified8227_0652 (
    PriceSearch.Saved.insert state8227_0653 verified8227_0653 (
    PriceSearch.Saved.insert state8227_0654 verified8227_0654 (
    PriceSearch.Saved.insert state8227_0655 verified8227_0655 (
    PriceSearch.Saved.insert state8227_0656 verified8227_0656 (
    PriceSearch.Saved.insert state8227_0657 verified8227_0657 (
    PriceSearch.Saved.insert state8227_0658 verified8227_0658 (
    PriceSearch.Saved.insert state8227_0659 verified8227_0659 (
    PriceSearch.Saved.insert state8227_0660 verified8227_0660 (
    PriceSearch.Saved.insert state8227_0661 verified8227_0661 (
    PriceSearch.Saved.insert state8227_0662 verified8227_0662 (
    PriceSearch.Saved.insert state8227_0663 verified8227_0663 (
    PriceSearch.Saved.insert state8227_0664 verified8227_0664 (
    PriceSearch.Saved.insert state8227_0665 verified8227_0665 (
    PriceSearch.Saved.insert state8227_0666 verified8227_0666 (
    PriceSearch.Saved.insert state8227_0667 verified8227_0667 (
    PriceSearch.Saved.insert state8227_0668 verified8227_0668 (
    PriceSearch.Saved.insert state8227_0669 verified8227_0669 (
    PriceSearch.Saved.insert state8227_0670 verified8227_0670 (
    PriceSearch.Saved.insert state8227_0671 verified8227_0671 (
    PriceSearch.Saved.insert state8227_0672 verified8227_0672 (
    PriceSearch.Saved.insert state8227_0673 verified8227_0673 (
    PriceSearch.Saved.insert state8227_0674 verified8227_0674 (
    PriceSearch.Saved.insert state8227_0675 verified8227_0675 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8227_1258 : state8227_1258.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1258 state8227_1258 (by kernel_check_true)

def state8227_1259 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],228360192⟩

private def saved8227_1259 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0407 verified8227_0407 (
    PriceSearch.Saved.insert state8227_0408 verified8227_0408 (
    PriceSearch.Saved.insert state8227_0409 verified8227_0409 (
    PriceSearch.Saved.insert state8227_0410 verified8227_0410 (
    PriceSearch.Saved.insert state8227_0411 verified8227_0411 (
    PriceSearch.Saved.insert state8227_0412 verified8227_0412 (
    PriceSearch.Saved.insert state8227_0413 verified8227_0413 (
    PriceSearch.Saved.insert state8227_0414 verified8227_0414 (
    PriceSearch.Saved.insert state8227_0415 verified8227_0415 (
    PriceSearch.Saved.insert state8227_0416 verified8227_0416 (
    PriceSearch.Saved.insert state8227_0417 verified8227_0417 (
    PriceSearch.Saved.insert state8227_0418 verified8227_0418 (
    PriceSearch.Saved.insert state8227_0419 verified8227_0419 (
    PriceSearch.Saved.insert state8227_0420 verified8227_0420 (
    PriceSearch.Saved.insert state8227_0421 verified8227_0421 (
    PriceSearch.Saved.insert state8227_0422 verified8227_0422 (
    PriceSearch.Saved.insert state8227_0423 verified8227_0423 (
    PriceSearch.Saved.insert state8227_0424 verified8227_0424 (
    PriceSearch.Saved.insert state8227_0425 verified8227_0425 (
    PriceSearch.Saved.insert state8227_0426 verified8227_0426 (
    PriceSearch.Saved.insert state8227_0427 verified8227_0427 (
    PriceSearch.Saved.insert state8227_0428 verified8227_0428 (
    PriceSearch.Saved.insert state8227_0429 verified8227_0429 (
    PriceSearch.Saved.insert state8227_0430 verified8227_0430 (
    PriceSearch.Saved.insert state8227_0431 verified8227_0431 (
    PriceSearch.Saved.insert state8227_0432 verified8227_0432 (
    PriceSearch.Saved.insert state8227_0433 verified8227_0433 (
    PriceSearch.Saved.insert state8227_0434 verified8227_0434 (
    PriceSearch.Saved.insert state8227_0435 verified8227_0435 (
    PriceSearch.Saved.insert state8227_0436 verified8227_0436 (
    PriceSearch.Saved.insert state8227_0437 verified8227_0437 (
    PriceSearch.Saved.insert state8227_0438 verified8227_0438 (
    PriceSearch.Saved.insert state8227_0439 verified8227_0439 (
    PriceSearch.Saved.insert state8227_0440 verified8227_0440 (
    PriceSearch.Saved.insert state8227_0441 verified8227_0441 (
    PriceSearch.Saved.insert state8227_0442 verified8227_0442 (
    PriceSearch.Saved.insert state8227_0443 verified8227_0443 (
    PriceSearch.Saved.insert state8227_0444 verified8227_0444 (
    PriceSearch.Saved.insert state8227_0445 verified8227_0445 (
    PriceSearch.Saved.insert state8227_0446 verified8227_0446 (
    PriceSearch.Saved.insert state8227_0447 verified8227_0447 (
    PriceSearch.Saved.insert state8227_0448 verified8227_0448 (
    PriceSearch.Saved.insert state8227_0449 verified8227_0449 (
    PriceSearch.Saved.insert state8227_0450 verified8227_0450 (
    PriceSearch.Saved.insert state8227_0451 verified8227_0451 (
    PriceSearch.Saved.insert state8227_0452 verified8227_0452 (
    PriceSearch.Saved.insert state8227_0453 verified8227_0453 (
    PriceSearch.Saved.insert state8227_0454 verified8227_0454 (
    PriceSearch.Saved.insert state8227_0455 verified8227_0455 (
    PriceSearch.Saved.insert state8227_0456 verified8227_0456 (
    PriceSearch.Saved.insert state8227_0457 verified8227_0457 (
    PriceSearch.Saved.insert state8227_0458 verified8227_0458 (
    PriceSearch.Saved.insert state8227_0459 verified8227_0459 (
    PriceSearch.Saved.insert state8227_0460 verified8227_0460 (
    PriceSearch.Saved.insert state8227_0461 verified8227_0461 (
    PriceSearch.Saved.insert state8227_0462 verified8227_0462 (
    PriceSearch.Saved.insert state8227_0463 verified8227_0463 (
    PriceSearch.Saved.insert state8227_0464 verified8227_0464 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8227_1259 : state8227_1259.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1259 state8227_1259 (by kernel_check_true)

def state8227_1260 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,3)],[0,2,3,4,5,6,7],219758592⟩

private def saved8227_1260 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0929 verified8227_0929 (
    PriceSearch.Saved.insert state8227_0930 verified8227_0930 (
    PriceSearch.Saved.insert state8227_0931 verified8227_0931 (
    PriceSearch.Saved.insert state8227_0932 verified8227_0932 (
    PriceSearch.Saved.insert state8227_0933 verified8227_0933 (
    PriceSearch.Saved.insert state8227_0934 verified8227_0934 (
    PriceSearch.Saved.insert state8227_0935 verified8227_0935 (
    PriceSearch.Saved.insert state8227_0936 verified8227_0936 (
    PriceSearch.Saved.insert state8227_0937 verified8227_0937 (
    PriceSearch.Saved.insert state8227_0938 verified8227_0938 (
    PriceSearch.Saved.insert state8227_0939 verified8227_0939 (
    PriceSearch.Saved.insert state8227_0940 verified8227_0940 (
    PriceSearch.Saved.insert state8227_0941 verified8227_0941 (
    PriceSearch.Saved.insert state8227_0942 verified8227_0942 (
    PriceSearch.Saved.insert state8227_0943 verified8227_0943 (
    PriceSearch.Saved.insert state8227_0944 verified8227_0944 (
    PriceSearch.Saved.insert state8227_0945 verified8227_0945 (
    PriceSearch.Saved.insert state8227_0946 verified8227_0946 (
    PriceSearch.Saved.insert state8227_0947 verified8227_0947 (
    PriceSearch.Saved.insert state8227_0948 verified8227_0948 (
    PriceSearch.Saved.insert state8227_0949 verified8227_0949 (
    PriceSearch.Saved.insert state8227_0950 verified8227_0950 (
    PriceSearch.Saved.insert state8227_0951 verified8227_0951 (
    PriceSearch.Saved.insert state8227_0952 verified8227_0952 (
    PriceSearch.Saved.insert state8227_0953 verified8227_0953 (
    PriceSearch.Saved.insert state8227_0954 verified8227_0954 (
    PriceSearch.Saved.insert state8227_0955 verified8227_0955 (
    PriceSearch.Saved.insert state8227_0956 verified8227_0956 (
    PriceSearch.Saved.insert state8227_0957 verified8227_0957 (
    PriceSearch.Saved.insert state8227_0958 verified8227_0958 (
    PriceSearch.Saved.insert state8227_0959 verified8227_0959 (
    PriceSearch.Saved.insert state8227_0960 verified8227_0960 (
    PriceSearch.Saved.insert state8227_0961 verified8227_0961 (
    PriceSearch.Saved.insert state8227_0962 verified8227_0962 (
    PriceSearch.Saved.insert state8227_0963 verified8227_0963 (
    PriceSearch.Saved.insert state8227_0964 verified8227_0964 (
    PriceSearch.Saved.insert state8227_0965 verified8227_0965 (
    PriceSearch.Saved.insert state8227_0966 verified8227_0966 (
    PriceSearch.Saved.insert state8227_0967 verified8227_0967 (
    PriceSearch.Saved.insert state8227_0968 verified8227_0968 (
    PriceSearch.Saved.insert state8227_0969 verified8227_0969 (
    PriceSearch.Saved.insert state8227_0970 verified8227_0970 (
    PriceSearch.Saved.insert state8227_0971 verified8227_0971 (
    PriceSearch.Saved.insert state8227_0972 verified8227_0972 (
    PriceSearch.Saved.insert state8227_0973 verified8227_0973 (
    PriceSearch.Saved.insert state8227_0974 verified8227_0974 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8227_1260 : state8227_1260.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1260 state8227_1260 (by kernel_check_true)

def state8227_1261 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,2)],[0,2,3,4,5,6,7],222216192⟩

private def saved8227_1261 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0730 verified8227_0730 (
    PriceSearch.Saved.insert state8227_0731 verified8227_0731 (
    PriceSearch.Saved.insert state8227_0732 verified8227_0732 (
    PriceSearch.Saved.insert state8227_0733 verified8227_0733 (
    PriceSearch.Saved.insert state8227_0734 verified8227_0734 (
    PriceSearch.Saved.insert state8227_0735 verified8227_0735 (
    PriceSearch.Saved.insert state8227_0736 verified8227_0736 (
    PriceSearch.Saved.insert state8227_0737 verified8227_0737 (
    PriceSearch.Saved.insert state8227_0738 verified8227_0738 (
    PriceSearch.Saved.insert state8227_0739 verified8227_0739 (
    PriceSearch.Saved.insert state8227_0740 verified8227_0740 (
    PriceSearch.Saved.insert state8227_0741 verified8227_0741 (
    PriceSearch.Saved.insert state8227_0742 verified8227_0742 (
    PriceSearch.Saved.insert state8227_0743 verified8227_0743 (
    PriceSearch.Saved.insert state8227_0744 verified8227_0744 (
    PriceSearch.Saved.insert state8227_0745 verified8227_0745 (
    PriceSearch.Saved.insert state8227_0746 verified8227_0746 (
    PriceSearch.Saved.insert state8227_0747 verified8227_0747 (
    PriceSearch.Saved.insert state8227_0748 verified8227_0748 (
    PriceSearch.Saved.insert state8227_0749 verified8227_0749 (
    PriceSearch.Saved.insert state8227_0750 verified8227_0750 (
    PriceSearch.Saved.insert state8227_0751 verified8227_0751 (
    PriceSearch.Saved.insert state8227_0752 verified8227_0752 (
    PriceSearch.Saved.insert state8227_0753 verified8227_0753 (
    PriceSearch.Saved.insert state8227_0754 verified8227_0754 (
    PriceSearch.Saved.insert state8227_0755 verified8227_0755 (
    PriceSearch.Saved.insert state8227_0756 verified8227_0756 (
    PriceSearch.Saved.insert state8227_0757 verified8227_0757 (
    PriceSearch.Saved.insert state8227_0758 verified8227_0758 (
    PriceSearch.Saved.insert state8227_0759 verified8227_0759 (
    PriceSearch.Saved.insert state8227_0760 verified8227_0760 (
    PriceSearch.Saved.insert state8227_0761 verified8227_0761 (
    PriceSearch.Saved.insert state8227_0762 verified8227_0762 (
    PriceSearch.Saved.insert state8227_0763 verified8227_0763 (
    PriceSearch.Saved.insert state8227_0764 verified8227_0764 (
    PriceSearch.Saved.insert state8227_0765 verified8227_0765 (
    PriceSearch.Saved.insert state8227_0766 verified8227_0766 (
    PriceSearch.Saved.insert state8227_0767 verified8227_0767 (
    PriceSearch.Saved.insert state8227_0768 verified8227_0768 (
    PriceSearch.Saved.insert state8227_0769 verified8227_0769 (
    PriceSearch.Saved.insert state8227_0770 verified8227_0770 (
    PriceSearch.Saved.insert state8227_0771 verified8227_0771 (
    PriceSearch.Saved.insert state8227_0772 verified8227_0772 (
    PriceSearch.Saved.insert state8227_0773 verified8227_0773 (
    PriceSearch.Saved.insert state8227_0774 verified8227_0774 (
    PriceSearch.Saved.insert state8227_0775 verified8227_0775 (
    PriceSearch.Saved.insert state8227_0776 verified8227_0776 (
    PriceSearch.Saved.insert state8227_0777 verified8227_0777 (
    PriceSearch.Saved.insert state8227_0778 verified8227_0778 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8227_1261 : state8227_1261.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1261 state8227_1261 (by kernel_check_true)

def state8227_1262 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,5)],[0,2,3,4,5,6,7],219758592⟩

private def saved8227_1262 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1025 verified8227_1025 (
    PriceSearch.Saved.insert state8227_1026 verified8227_1026 (
    PriceSearch.Saved.insert state8227_1027 verified8227_1027 (
    PriceSearch.Saved.insert state8227_1028 verified8227_1028 (
    PriceSearch.Saved.insert state8227_1029 verified8227_1029 (
    PriceSearch.Saved.insert state8227_1030 verified8227_1030 (
    PriceSearch.Saved.insert state8227_1031 verified8227_1031 (
    PriceSearch.Saved.insert state8227_1032 verified8227_1032 (
    PriceSearch.Saved.insert state8227_1033 verified8227_1033 (
    PriceSearch.Saved.insert state8227_1034 verified8227_1034 (
    PriceSearch.Saved.insert state8227_1035 verified8227_1035 (
    PriceSearch.Saved.insert state8227_1036 verified8227_1036 (
    PriceSearch.Saved.insert state8227_1037 verified8227_1037 (
    PriceSearch.Saved.insert state8227_1038 verified8227_1038 (
    PriceSearch.Saved.insert state8227_1039 verified8227_1039 (
    PriceSearch.Saved.insert state8227_1040 verified8227_1040 (
    PriceSearch.Saved.insert state8227_1041 verified8227_1041 (
    PriceSearch.Saved.insert state8227_1042 verified8227_1042 (
    PriceSearch.Saved.insert state8227_1043 verified8227_1043 (
    PriceSearch.Saved.insert state8227_1044 verified8227_1044 (
    PriceSearch.Saved.insert state8227_1045 verified8227_1045 (
    PriceSearch.Saved.insert state8227_1046 verified8227_1046 (
    PriceSearch.Saved.insert state8227_1047 verified8227_1047 (
    PriceSearch.Saved.insert state8227_1048 verified8227_1048 (
    PriceSearch.Saved.insert state8227_1049 verified8227_1049 (
    PriceSearch.Saved.insert state8227_1050 verified8227_1050 (
    PriceSearch.Saved.insert state8227_1051 verified8227_1051 (
    PriceSearch.Saved.insert state8227_1052 verified8227_1052 (
    PriceSearch.Saved.insert state8227_1053 verified8227_1053 (
    PriceSearch.Saved.insert state8227_1054 verified8227_1054 (
    PriceSearch.Saved.insert state8227_1055 verified8227_1055 (
    PriceSearch.Saved.insert state8227_1056 verified8227_1056 (
    PriceSearch.Saved.insert state8227_1057 verified8227_1057 (
    PriceSearch.Saved.insert state8227_1058 verified8227_1058 (
    PriceSearch.Saved.insert state8227_1059 verified8227_1059 (
    PriceSearch.Saved.insert state8227_1060 verified8227_1060 (
    PriceSearch.Saved.insert state8227_1061 verified8227_1061 (
    PriceSearch.Saved.insert state8227_1062 verified8227_1062 (
    PriceSearch.Saved.insert state8227_1063 verified8227_1063 (
    PriceSearch.Saved.insert state8227_1064 verified8227_1064 (
    PriceSearch.Saved.insert state8227_1065 verified8227_1065 (
    PriceSearch.Saved.insert state8227_1066 verified8227_1066 (
    PriceSearch.Saved.insert state8227_1067 verified8227_1067 (
    PriceSearch.Saved.insert state8227_1068 verified8227_1068 (
    PriceSearch.Saved.insert state8227_1069 verified8227_1069 (
    PriceSearch.Saved.insert state8227_1070 verified8227_1070 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8227_1262 : state8227_1262.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1262 state8227_1262 (by kernel_check_true)

def state8227_1263 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,8)],[0,2,3,4,5,6,7],222216192⟩

private def saved8227_1263 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0831 verified8227_0831 (
    PriceSearch.Saved.insert state8227_0832 verified8227_0832 (
    PriceSearch.Saved.insert state8227_0833 verified8227_0833 (
    PriceSearch.Saved.insert state8227_0834 verified8227_0834 (
    PriceSearch.Saved.insert state8227_0835 verified8227_0835 (
    PriceSearch.Saved.insert state8227_0836 verified8227_0836 (
    PriceSearch.Saved.insert state8227_0837 verified8227_0837 (
    PriceSearch.Saved.insert state8227_0838 verified8227_0838 (
    PriceSearch.Saved.insert state8227_0839 verified8227_0839 (
    PriceSearch.Saved.insert state8227_0840 verified8227_0840 (
    PriceSearch.Saved.insert state8227_0841 verified8227_0841 (
    PriceSearch.Saved.insert state8227_0842 verified8227_0842 (
    PriceSearch.Saved.insert state8227_0843 verified8227_0843 (
    PriceSearch.Saved.insert state8227_0844 verified8227_0844 (
    PriceSearch.Saved.insert state8227_0845 verified8227_0845 (
    PriceSearch.Saved.insert state8227_0846 verified8227_0846 (
    PriceSearch.Saved.insert state8227_0847 verified8227_0847 (
    PriceSearch.Saved.insert state8227_0848 verified8227_0848 (
    PriceSearch.Saved.insert state8227_0849 verified8227_0849 (
    PriceSearch.Saved.insert state8227_0850 verified8227_0850 (
    PriceSearch.Saved.insert state8227_0851 verified8227_0851 (
    PriceSearch.Saved.insert state8227_0852 verified8227_0852 (
    PriceSearch.Saved.insert state8227_0853 verified8227_0853 (
    PriceSearch.Saved.insert state8227_0854 verified8227_0854 (
    PriceSearch.Saved.insert state8227_0855 verified8227_0855 (
    PriceSearch.Saved.insert state8227_0856 verified8227_0856 (
    PriceSearch.Saved.insert state8227_0857 verified8227_0857 (
    PriceSearch.Saved.insert state8227_0858 verified8227_0858 (
    PriceSearch.Saved.insert state8227_0859 verified8227_0859 (
    PriceSearch.Saved.insert state8227_0860 verified8227_0860 (
    PriceSearch.Saved.insert state8227_0861 verified8227_0861 (
    PriceSearch.Saved.insert state8227_0862 verified8227_0862 (
    PriceSearch.Saved.insert state8227_0863 verified8227_0863 (
    PriceSearch.Saved.insert state8227_0864 verified8227_0864 (
    PriceSearch.Saved.insert state8227_0865 verified8227_0865 (
    PriceSearch.Saved.insert state8227_0866 verified8227_0866 (
    PriceSearch.Saved.insert state8227_0867 verified8227_0867 (
    PriceSearch.Saved.insert state8227_0868 verified8227_0868 (
    PriceSearch.Saved.insert state8227_0869 verified8227_0869 (
    PriceSearch.Saved.insert state8227_0870 verified8227_0870 (
    PriceSearch.Saved.insert state8227_0871 verified8227_0871 (
    PriceSearch.Saved.insert state8227_0872 verified8227_0872 (
    PriceSearch.Saved.insert state8227_0873 verified8227_0873 (
    PriceSearch.Saved.insert state8227_0874 verified8227_0874 (
    PriceSearch.Saved.insert state8227_0875 verified8227_0875 (
    PriceSearch.Saved.insert state8227_0876 verified8227_0876 (
    PriceSearch.Saved.insert state8227_0877 verified8227_0877 (
    PriceSearch.Saved.insert state8227_0878 verified8227_0878 (
    PriceSearch.Saved.insert state8227_0879 verified8227_0879 (
    PriceSearch.Saved.insert state8227_0880 verified8227_0880 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8227_1263 : state8227_1263.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1263 state8227_1263 (by kernel_check_true)

def state8227_1264 : PriceSearch.SearchPosition := ⟨7,10,[(1,1,4)],[0,2,3,4,5,6,7],154324992⟩

private def saved8227_1264 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1255 verified8227_1255 (
    PriceSearch.Saved.insert state8227_1256 verified8227_1256 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_1264 : state8227_1264.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1264 state8227_1264 (by kernel_check_true)

def state8227_1265 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],227131392⟩

private def saved8227_1265 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0493 verified8227_0493 (
    PriceSearch.Saved.insert state8227_0494 verified8227_0494 (
    PriceSearch.Saved.insert state8227_0495 verified8227_0495 (
    PriceSearch.Saved.insert state8227_0496 verified8227_0496 (
    PriceSearch.Saved.insert state8227_0497 verified8227_0497 (
    PriceSearch.Saved.insert state8227_0498 verified8227_0498 (
    PriceSearch.Saved.insert state8227_0499 verified8227_0499 (
    PriceSearch.Saved.insert state8227_0500 verified8227_0500 (
    PriceSearch.Saved.insert state8227_0501 verified8227_0501 (
    PriceSearch.Saved.insert state8227_0502 verified8227_0502 (
    PriceSearch.Saved.insert state8227_0503 verified8227_0503 (
    PriceSearch.Saved.insert state8227_0504 verified8227_0504 (
    PriceSearch.Saved.insert state8227_0505 verified8227_0505 (
    PriceSearch.Saved.insert state8227_0506 verified8227_0506 (
    PriceSearch.Saved.insert state8227_0507 verified8227_0507 (
    PriceSearch.Saved.insert state8227_0508 verified8227_0508 (
    PriceSearch.Saved.insert state8227_0509 verified8227_0509 (
    PriceSearch.Saved.insert state8227_0510 verified8227_0510 (
    PriceSearch.Saved.insert state8227_0511 verified8227_0511 (
    PriceSearch.Saved.insert state8227_0512 verified8227_0512 (
    PriceSearch.Saved.insert state8227_0513 verified8227_0513 (
    PriceSearch.Saved.insert state8227_0514 verified8227_0514 (
    PriceSearch.Saved.insert state8227_0515 verified8227_0515 (
    PriceSearch.Saved.insert state8227_0516 verified8227_0516 (
    PriceSearch.Saved.insert state8227_0517 verified8227_0517 (
    PriceSearch.Saved.insert state8227_0518 verified8227_0518 (
    PriceSearch.Saved.insert state8227_0519 verified8227_0519 (
    PriceSearch.Saved.insert state8227_0520 verified8227_0520 (
    PriceSearch.Saved.insert state8227_0521 verified8227_0521 (
    PriceSearch.Saved.insert state8227_0522 verified8227_0522 (
    PriceSearch.Saved.insert state8227_0523 verified8227_0523 (
    PriceSearch.Saved.insert state8227_0524 verified8227_0524 (
    PriceSearch.Saved.insert state8227_0525 verified8227_0525 (
    PriceSearch.Saved.insert state8227_0526 verified8227_0526 (
    PriceSearch.Saved.insert state8227_0527 verified8227_0527 (
    PriceSearch.Saved.insert state8227_0528 verified8227_0528 (
    PriceSearch.Saved.insert state8227_0529 verified8227_0529 (
    PriceSearch.Saved.insert state8227_0530 verified8227_0530 (
    PriceSearch.Saved.insert state8227_0531 verified8227_0531 (
    PriceSearch.Saved.insert state8227_0532 verified8227_0532 (
    PriceSearch.Saved.insert state8227_0533 verified8227_0533 (
    PriceSearch.Saved.insert state8227_0534 verified8227_0534 (
    PriceSearch.Saved.insert state8227_0535 verified8227_0535 (
    PriceSearch.Saved.insert state8227_0536 verified8227_0536 (
    PriceSearch.Saved.insert state8227_0537 verified8227_0537 (
    PriceSearch.Saved.insert state8227_0538 verified8227_0538 (
    PriceSearch.Saved.insert state8227_0539 verified8227_0539 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8227_1265 : state8227_1265.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1265 state8227_1265 (by kernel_check_true)

def state8227_1266 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,6)],[0,2,3,4,5,6,7],216686592⟩

private def saved8227_1266 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1085 verified8227_1085 (
    PriceSearch.Saved.insert state8227_1086 verified8227_1086 (
    PriceSearch.Saved.insert state8227_1087 verified8227_1087 (
    PriceSearch.Saved.insert state8227_1088 verified8227_1088 (
    PriceSearch.Saved.insert state8227_1089 verified8227_1089 (
    PriceSearch.Saved.insert state8227_1090 verified8227_1090 (
    PriceSearch.Saved.insert state8227_1091 verified8227_1091 (
    PriceSearch.Saved.insert state8227_1092 verified8227_1092 (
    PriceSearch.Saved.insert state8227_1093 verified8227_1093 (
    PriceSearch.Saved.insert state8227_1094 verified8227_1094 (
    PriceSearch.Saved.insert state8227_1095 verified8227_1095 (
    PriceSearch.Saved.insert state8227_1096 verified8227_1096 (
    PriceSearch.Saved.insert state8227_1097 verified8227_1097 (
    PriceSearch.Saved.insert state8227_1098 verified8227_1098 (
    PriceSearch.Saved.insert state8227_1099 verified8227_1099 (
    PriceSearch.Saved.insert state8227_1100 verified8227_1100 (
    PriceSearch.Saved.insert state8227_1101 verified8227_1101 (
    PriceSearch.Saved.insert state8227_1102 verified8227_1102 (
    PriceSearch.Saved.insert state8227_1103 verified8227_1103 (
    PriceSearch.Saved.insert state8227_1104 verified8227_1104 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))))))))))))

theorem verified8227_1266 : state8227_1266.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1266 state8227_1266 (by kernel_check_true)

def state8227_1267 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,4)],[0,2,3,4,5,6,7],268050432⟩

private def saved8227_1267 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0293 verified8227_0293 (
    PriceSearch.Saved.insert state8227_0294 verified8227_0294 (
    PriceSearch.Saved.insert state8227_0295 verified8227_0295 (
    PriceSearch.Saved.insert state8227_0296 verified8227_0296 (
    PriceSearch.Saved.insert state8227_0297 verified8227_0297 (
    PriceSearch.Saved.insert state8227_0298 verified8227_0298 (
    PriceSearch.Saved.insert state8227_0299 verified8227_0299 (
    PriceSearch.Saved.insert state8227_0300 verified8227_0300 (
    PriceSearch.Saved.insert state8227_0301 verified8227_0301 (
    PriceSearch.Saved.insert state8227_0302 verified8227_0302 (
    PriceSearch.Saved.insert state8227_0303 verified8227_0303 (
    PriceSearch.Saved.insert state8227_0304 verified8227_0304 (
    PriceSearch.Saved.insert state8227_0305 verified8227_0305 (
    PriceSearch.Saved.insert state8227_0306 verified8227_0306 (
    PriceSearch.Saved.insert state8227_0307 verified8227_0307 (
    PriceSearch.Saved.insert state8227_0308 verified8227_0308 (
    PriceSearch.Saved.insert state8227_0309 verified8227_0309 (
    PriceSearch.Saved.insert state8227_0310 verified8227_0310 (
    PriceSearch.Saved.insert state8227_0311 verified8227_0311 (
    PriceSearch.Saved.insert state8227_0312 verified8227_0312 (
    PriceSearch.Saved.insert state8227_0313 verified8227_0313 (
    PriceSearch.Saved.insert state8227_0314 verified8227_0314 (
    PriceSearch.Saved.insert state8227_0315 verified8227_0315 (
    PriceSearch.Saved.insert state8227_0316 verified8227_0316 (
    PriceSearch.Saved.insert state8227_0317 verified8227_0317 (
    PriceSearch.Saved.insert state8227_0318 verified8227_0318 (
    PriceSearch.Saved.insert state8227_0319 verified8227_0319 (
    PriceSearch.Saved.insert state8227_0320 verified8227_0320 (
    PriceSearch.Saved.insert state8227_0321 verified8227_0321 (
    PriceSearch.Saved.insert state8227_0322 verified8227_0322 (
    PriceSearch.Saved.insert state8227_0323 verified8227_0323 (
    PriceSearch.Saved.insert state8227_0324 verified8227_0324 (
    PriceSearch.Saved.insert state8227_0325 verified8227_0325 (
    PriceSearch.Saved.insert state8227_0326 verified8227_0326 (
    PriceSearch.Saved.insert state8227_0327 verified8227_0327 (
    PriceSearch.Saved.insert state8227_0328 verified8227_0328 (
    PriceSearch.Saved.insert state8227_0329 verified8227_0329 (
    PriceSearch.Saved.insert state8227_0330 verified8227_0330 (
    PriceSearch.Saved.insert state8227_0331 verified8227_0331 (
    PriceSearch.Saved.insert state8227_0332 verified8227_0332 (
    PriceSearch.Saved.insert state8227_0333 verified8227_0333 (
    PriceSearch.Saved.insert state8227_0334 verified8227_0334 (
    PriceSearch.Saved.insert state8227_0335 verified8227_0335 (
    PriceSearch.Saved.insert state8227_0336 verified8227_0336 (
    PriceSearch.Saved.insert state8227_0337 verified8227_0337 (
    PriceSearch.Saved.insert state8227_0338 verified8227_0338 (
    PriceSearch.Saved.insert state8227_0339 verified8227_0339 (
    PriceSearch.Saved.insert state8227_0340 verified8227_0340 (
    PriceSearch.Saved.insert state8227_0341 verified8227_0341 (
    PriceSearch.Saved.insert state8227_0342 verified8227_0342 (
    PriceSearch.Saved.insert state8227_0343 verified8227_0343 (
    PriceSearch.Saved.insert state8227_0344 verified8227_0344 (
    PriceSearch.Saved.insert state8227_0345 verified8227_0345 (
    PriceSearch.Saved.insert state8227_0346 verified8227_0346 (
    PriceSearch.Saved.insert state8227_0347 verified8227_0347 (
    PriceSearch.Saved.insert state8227_0348 verified8227_0348 (
    PriceSearch.Saved.insert state8227_0349 verified8227_0349 (
    PriceSearch.Saved.insert state8227_0350 verified8227_0350 (
    PriceSearch.Saved.insert state8227_0351 verified8227_0351 (
    PriceSearch.Saved.insert state8227_0352 verified8227_0352 (
    PriceSearch.Saved.insert state8227_0353 verified8227_0353 (
    PriceSearch.Saved.insert state8227_0354 verified8227_0354 (
    PriceSearch.Saved.insert state8227_0355 verified8227_0355 (
    PriceSearch.Saved.insert state8227_0356 verified8227_0356 (
    PriceSearch.Saved.insert state8227_0357 verified8227_0357 (
    PriceSearch.Saved.insert state8227_0358 verified8227_0358 (
    PriceSearch.Saved.insert state8227_0359 verified8227_0359 (
    PriceSearch.Saved.insert state8227_0360 verified8227_0360 (
    PriceSearch.Saved.insert state8227_0361 verified8227_0361 (
    PriceSearch.Saved.insert state8227_0362 verified8227_0362 (
    PriceSearch.Saved.insert state8227_0363 verified8227_0363 (
    PriceSearch.Saved.insert state8227_0364 verified8227_0364 (
    PriceSearch.Saved.insert state8227_0365 verified8227_0365 (
    PriceSearch.Saved.insert state8227_0366 verified8227_0366 (
    PriceSearch.Saved.insert state8227_0367 verified8227_0367 (
    PriceSearch.Saved.insert state8227_0368 verified8227_0368 (
    PriceSearch.Saved.insert state8227_0369 verified8227_0369 (
    PriceSearch.Saved.insert state8227_0370 verified8227_0370 (
    PriceSearch.Saved.insert state8227_0371 verified8227_0371 (
    PriceSearch.Saved.insert state8227_0372 verified8227_0372 (
    PriceSearch.Saved.insert state8227_0373 verified8227_0373 (
    PriceSearch.Saved.insert state8227_0374 verified8227_0374 (
    PriceSearch.Saved.insert state8227_0375 verified8227_0375 (
    PriceSearch.Saved.insert state8227_0376 verified8227_0376 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8227_1267 : state8227_1267.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1267 state8227_1267 (by kernel_check_true)

def state8227_1268 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,4)],[0,2,3,4,5,6,7],159240192⟩

private def saved8227_1268 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1251 verified8227_1251 (
    PriceSearch.Saved.insert state8227_1252 verified8227_1252 (
    PriceSearch.Saved.insert state8227_1253 verified8227_1253 (
    PriceSearch.Saved.insert state8227_1254 verified8227_1254 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))

theorem verified8227_1268 : state8227_1268.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1268 state8227_1268 (by kernel_check_true)

def state8227_1269 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,4)],[0,2,3,4,5,6,7],160899072⟩

private def saved8227_1269 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1229 verified8227_1229 (
    PriceSearch.Saved.insert state8227_1230 verified8227_1230 (
    PriceSearch.Saved.insert state8227_1231 verified8227_1231 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_1269 : state8227_1269.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1269 state8227_1269 (by kernel_check_true)

def state8227_1270 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,4)],[0,2,3,4,5,6,7],159240192⟩

private def saved8227_1270 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1246 verified8227_1246 (
    PriceSearch.Saved.insert state8227_1247 verified8227_1247 (
    PriceSearch.Saved.insert state8227_1248 verified8227_1248 (
    PriceSearch.Saved.insert state8227_1249 verified8227_1249 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))

theorem verified8227_1270 : state8227_1270.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1270 state8227_1270 (by kernel_check_true)

def state8227_1271 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,4)],[0,2,3,4,5,6,7],160223232⟩

private def saved8227_1271 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1240 verified8227_1240 (
    PriceSearch.Saved.insert state8227_1241 verified8227_1241 (
    PriceSearch.Saved.insert state8227_1242 verified8227_1242 (
    PriceSearch.Saved.insert state8227_1243 verified8227_1243 (
    PriceSearch.Saved.insert state8227_1244 verified8227_1244 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_1271 : state8227_1271.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1271 state8227_1271 (by kernel_check_true)

def state8227_1272 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,4)],[0,2,3,4,5,6,7],167503872⟩

private def saved8227_1272 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1204 verified8227_1204 (
    PriceSearch.Saved.insert state8227_1205 verified8227_1205 (
    PriceSearch.Saved.insert state8227_1206 verified8227_1206 (
    PriceSearch.Saved.insert state8227_1207 verified8227_1207 (
    PriceSearch.Saved.insert state8227_1208 verified8227_1208 (
    PriceSearch.Saved.insert state8227_1209 verified8227_1209 (
    PriceSearch.Saved.insert state8227_1210 verified8227_1210 (
    PriceSearch.Saved.insert state8227_1211 verified8227_1211 (
    PriceSearch.Saved.insert state8227_1212 verified8227_1212 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))

theorem verified8227_1272 : state8227_1272.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1272 state8227_1272 (by kernel_check_true)

def state8227_1273 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,4)],[0,2,3,4,5,6,7],160591872⟩

private def saved8227_1273 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1233 verified8227_1233 (
    PriceSearch.Saved.insert state8227_1234 verified8227_1234 (
    PriceSearch.Saved.insert state8227_1235 verified8227_1235 (
    PriceSearch.Saved.insert state8227_1236 verified8227_1236 (
    PriceSearch.Saved.insert state8227_1237 verified8227_1237 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_1273 : state8227_1273.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1273 state8227_1273 (by kernel_check_true)

def state8227_1274 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,4)],[0,2,3,4,5,6,7],160899072⟩

private def saved8227_1274 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1224 verified8227_1224 (
    PriceSearch.Saved.insert state8227_1225 verified8227_1225 (
    PriceSearch.Saved.insert state8227_1226 verified8227_1226 (
    PriceSearch.Saved.insert state8227_1227 verified8227_1227 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))

theorem verified8227_1274 : state8227_1274.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1274 state8227_1274 (by kernel_check_true)

def state8227_1275 : PriceSearch.SearchPosition := ⟨7,11,[(1,6,10)],[0,2,3,4,5,6,7],118106112⟩

theorem verified8227_1275 : state8227_1275.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1275 (by kernel_check_true)

def state8227_1276 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,4)],[0,2,3,4,5,6,7],165138432⟩

private def saved8227_1276 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1215 verified8227_1215 (
    PriceSearch.Saved.insert state8227_1216 verified8227_1216 (
    PriceSearch.Saved.insert state8227_1217 verified8227_1217 (
    PriceSearch.Saved.insert state8227_1218 verified8227_1218 (
    PriceSearch.Saved.insert state8227_1219 verified8227_1219 (
    PriceSearch.Saved.insert state8227_1220 verified8227_1220 (
    PriceSearch.Saved.insert state8227_1221 verified8227_1221 (
    PriceSearch.Saved.insert state8227_1222 verified8227_1222 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))

theorem verified8227_1276 : state8227_1276.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1276 state8227_1276 (by kernel_check_true)

def state8227_1277 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,7)],[0,2,3,4,5,6,7],115433472⟩

theorem verified8227_1277 : state8227_1277.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1277 (by kernel_check_true)

def state8227_1278 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,9)],[0,2,3,4,5,6,7],124035072⟩

theorem verified8227_1278 : state8227_1278.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1278 (by kernel_check_true)

def state8227_1279 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,9)],[0,2,3,4,5,6,7],117368832⟩

theorem verified8227_1279 : state8227_1279.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1279 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_1280 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,3)],[0,2,3,4,5,6,7],119427072⟩

theorem verified8227_1280 : state8227_1280.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1280 (by kernel_check_true)

def state8227_1281 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,5)],[0,2,3,4,5,6,7],119427072⟩

theorem verified8227_1281 : state8227_1281.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1281 (by kernel_check_true)

def state8227_1282 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,3)],[0,2,3,4,5,6,7],117000192⟩

theorem verified8227_1282 : state8227_1282.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1282 (by kernel_check_true)

def state8227_1283 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,5)],[0,2,3,4,5,6,7],117000192⟩

theorem verified8227_1283 : state8227_1283.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1283 (by kernel_check_true)

def state8227_1284 : PriceSearch.SearchPosition := ⟨7,11,[(1,1,10)],[0,2,3,4,5,6,7],114204672⟩

theorem verified8227_1284 : state8227_1284.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1284 (by kernel_check_true)

def state8227_1285 : PriceSearch.SearchPosition := ⟨7,11,[(1,7,10)],[0,2,3,4,5,6,7],114665472⟩

theorem verified8227_1285 : state8227_1285.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1285 (by kernel_check_true)

def state8227_1286 : PriceSearch.SearchPosition := ⟨7,12,[(1,10,11)],[0,2,3,4,5,6,7],113359872⟩

theorem verified8227_1286 : state8227_1286.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1286 (by kernel_check_true)

def state8227_1287 : PriceSearch.SearchPosition := ⟨7,11,[(1,2,10)],[0,2,3,4,5,6,7],113958912⟩

theorem verified8227_1287 : state8227_1287.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1287 (by kernel_check_true)

def state8227_1288 : PriceSearch.SearchPosition := ⟨7,11,[(1,8,10)],[0,2,3,4,5,6,7],113958912⟩

theorem verified8227_1288 : state8227_1288.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1288 (by kernel_check_true)

def state8227_1289 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,8)],[0,2,3,4,5,6,7],112760832⟩

theorem verified8227_1289 : state8227_1289.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1289 (by kernel_check_true)

def state8227_1290 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,2)],[0,2,3,4,5,6,7],112760832⟩

theorem verified8227_1290 : state8227_1290.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1290 (by kernel_check_true)

def state8227_1291 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,1)],[0,2,3,4,5,6,7],117952512⟩

theorem verified8227_1291 : state8227_1291.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1291 (by kernel_check_true)

def state8227_1292 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,3)],[0,2,3,4,5,6,7],116723712⟩

theorem verified8227_1292 : state8227_1292.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1292 (by kernel_check_true)

def state8227_1293 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,5)],[0,2,3,4,5,6,7],116723712⟩

theorem verified8227_1293 : state8227_1293.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1293 (by kernel_check_true)

def state8227_1294 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,8)],[0,2,3,4,5,6,7],112730112⟩

theorem verified8227_1294 : state8227_1294.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1294 (by kernel_check_true)

def state8227_1295 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,2)],[0,2,3,4,5,6,7],112730112⟩

theorem verified8227_1295 : state8227_1295.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1295 (by kernel_check_true)

def state8227_1296 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,3)],[0,2,3,4,5,6,7],116969472⟩

theorem verified8227_1296 : state8227_1296.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1296 (by kernel_check_true)

def state8227_1297 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,7)],[0,2,3,4,5,6,7],112054272⟩

theorem verified8227_1297 : state8227_1297.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1297 (by kernel_check_true)

def state8227_1298 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,3)],[0,2,3,4,5,6,7],117153792⟩

theorem verified8227_1298 : state8227_1298.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1298 (by kernel_check_true)

def state8227_1299 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,9)],[0,2,3,4,5,6,7],118566912⟩

theorem verified8227_1299 : state8227_1299.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1299 (by kernel_check_true)

def state8227_1300 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,7)],[0,2,3,4,5,6,7],114659328⟩

theorem verified8227_1300 : state8227_1300.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1300 (by kernel_check_true)

def state8227_1301 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,9)],[0,2,3,4,5,6,7],122923008⟩

theorem verified8227_1301 : state8227_1301.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1301 (by kernel_check_true)

def state8227_1302 : PriceSearch.SearchPosition := ⟨7,11,[(1,9,10)],[0,2,3,4,5,6,7],109350912⟩

theorem verified8227_1302 : state8227_1302.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1302 (by kernel_check_true)

def state8227_1303 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,9)],[0,2,3,4,5,6,7],118566912⟩

theorem verified8227_1303 : state8227_1303.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1303 (by kernel_check_true)

def state8227_1304 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,5)],[0,2,3,4,5,6,7],117153792⟩

theorem verified8227_1304 : state8227_1304.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1304 (by kernel_check_true)

def state8227_1305 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,5)],[0,2,3,4,5,6,7],116969472⟩

theorem verified8227_1305 : state8227_1305.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1305 (by kernel_check_true)

def state8227_1306 : PriceSearch.SearchPosition := ⟨7,11,[(1,5,10)],[0,2,3,4,5,6,7],109719552⟩

theorem verified8227_1306 : state8227_1306.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1306 (by kernel_check_true)

def state8227_1307 : PriceSearch.SearchPosition := ⟨7,10,[(1,1,7)],[0,2,3,4,5,6,7],117030912⟩

theorem verified8227_1307 : state8227_1307.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1307 (by kernel_check_true)

def state8227_1308 : PriceSearch.SearchPosition := ⟨7,10,[(1,1,3)],[0,2,3,4,5,6,7],114628608⟩

theorem verified8227_1308 : state8227_1308.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1308 (by kernel_check_true)

def state8227_1309 : PriceSearch.SearchPosition := ⟨7,11,[(1,3,10)],[0,2,3,4,5,6,7],109719552⟩

theorem verified8227_1309 : state8227_1309.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1309 (by kernel_check_true)

def state8227_1310 : PriceSearch.SearchPosition := ⟨7,10,[(1,1,5)],[0,2,3,4,5,6,7],114628608⟩

theorem verified8227_1310 : state8227_1310.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1310 (by kernel_check_true)

def state8227_1311 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,1)],[0,2,3,4,5,6,7],112515072⟩

theorem verified8227_1311 : state8227_1311.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1311 (by kernel_check_true)

def state8227_1312 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,8)],[0,2,3,4,5,6,7],109350912⟩

theorem verified8227_1312 : state8227_1312.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1312 (by kernel_check_true)

def state8227_1313 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,2)],[0,2,3,4,5,6,7],109350912⟩

theorem verified8227_1313 : state8227_1313.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1313 (by kernel_check_true)

def state8227_1314 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,2)],[0,2,3,4,5,6,7],108675072⟩

theorem verified8227_1314 : state8227_1314.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1314 (by kernel_check_true)

def state8227_1315 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,8)],[0,2,3,4,5,6,7],108675072⟩

theorem verified8227_1315 : state8227_1315.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1315 (by kernel_check_true)

def state8227_1316 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,7)],[0,2,3,4,5,6,7],106831872⟩

theorem verified8227_1316 : state8227_1316.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1316 (by kernel_check_true)

def state8227_1317 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,8)],[0,2,3,4,5,6,7],108490752⟩

theorem verified8227_1317 : state8227_1317.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1317 (by kernel_check_true)

def state8227_1318 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,9)],[0,2,3,4,5,6,7],111071232⟩

theorem verified8227_1318 : state8227_1318.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1318 (by kernel_check_true)

def state8227_1319 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,7)],[0,2,3,4,5,6,7],106831872⟩

theorem verified8227_1319 : state8227_1319.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1319 (by kernel_check_true)

def state8227_1320 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,1)],[0,2,3,4,5,6,7],106094592⟩

theorem verified8227_1320 : state8227_1320.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1320 (by kernel_check_true)

def state8227_1321 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,2)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8227_1321 : state8227_1321.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1321 (by kernel_check_true)

def state8227_1322 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,7)],[0,2,3,4,5,6,7],111255552⟩

theorem verified8227_1322 : state8227_1322.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1322 (by kernel_check_true)

def state8227_1323 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,5)],[0,2,3,4,5,6,7],110333952⟩

theorem verified8227_1323 : state8227_1323.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1323 (by kernel_check_true)

def state8227_1324 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,3)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8227_1324 : state8227_1324.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1324 (by kernel_check_true)

def state8227_1325 : PriceSearch.SearchPosition := ⟨7,11,[(1,10,6)],[0,2,3,4,5,6,7],108613632⟩

theorem verified8227_1325 : state8227_1325.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1325 (by kernel_check_true)

def state8227_1326 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,5)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8227_1326 : state8227_1326.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1326 (by kernel_check_true)

def state8227_1327 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,6)],[0,2,3,4,5,6,7],106524672⟩

theorem verified8227_1327 : state8227_1327.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1327 (by kernel_check_true)

def state8227_1328 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,2)],[0,2,3,4,5,6,7],108490752⟩

theorem verified8227_1328 : state8227_1328.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1328 (by kernel_check_true)

def state8227_1329 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,9)],[0,2,3,4,5,6,7],111071232⟩

theorem verified8227_1329 : state8227_1329.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1329 (by kernel_check_true)

def state8227_1330 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,8)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8227_1330 : state8227_1330.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1330 (by kernel_check_true)

def state8227_1331 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,1)],[0,2,3,4,5,6,7],100196352⟩

theorem verified8227_1331 : state8227_1331.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1331 (by kernel_check_true)

def state8227_1332 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,7)],[0,2,3,4,5,6,7],111255552⟩

theorem verified8227_1332 : state8227_1332.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1332 (by kernel_check_true)

def state8227_1333 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,3)],[0,2,3,4,5,6,7],110333952⟩

theorem verified8227_1333 : state8227_1333.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1333 (by kernel_check_true)

def state8227_1334 : PriceSearch.SearchPosition := ⟨7,10,[(1,1,2)],[0,2,3,4,5,6,7],104312832⟩

theorem verified8227_1334 : state8227_1334.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1334 (by kernel_check_true)

def state8227_1335 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,8)],[0,2,3,4,5,6,7],112668672⟩

theorem verified8227_1335 : state8227_1335.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1335 (by kernel_check_true)

def state8227_1336 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,2)],[0,2,3,4,5,6,7],112668672⟩

theorem verified8227_1336 : state8227_1336.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1336 (by kernel_check_true)

def state8227_1337 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,1)],[0,2,3,4,5,6,7],106278912⟩

theorem verified8227_1337 : state8227_1337.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1337 (by kernel_check_true)

def state8227_1338 : PriceSearch.SearchPosition := ⟨7,10,[(1,1,8)],[0,2,3,4,5,6,7],104312832⟩

theorem verified8227_1338 : state8227_1338.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1338 (by kernel_check_true)

def state8227_1339 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,1)],[0,2,3,4,5,6,7],106278912⟩

theorem verified8227_1339 : state8227_1339.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1339 (by kernel_check_true)

def state8227_1340 : PriceSearch.SearchPosition := ⟨7,10,[(1,1,6)],[0,2,3,4,5,6,7],98291712⟩

theorem verified8227_1340 : state8227_1340.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1340 (by kernel_check_true)

def state8227_1341 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,6)],[0,2,3,4,5,6,7],102653952⟩

theorem verified8227_1341 : state8227_1341.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1341 (by kernel_check_true)

def state8227_1342 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,1)],[0,2,3,4,5,6,7],103821312⟩

theorem verified8227_1342 : state8227_1342.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1342 (by kernel_check_true)

def state8227_1343 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,6)],[0,2,3,4,5,6,7],104435712⟩

theorem verified8227_1343 : state8227_1343.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1343 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
