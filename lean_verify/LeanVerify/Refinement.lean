import LeanVerify.Correctness
namespace LeanVerify
def autofx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (autofx_lensMint autofx_lensInit 2 (2 * autofx_lensUnitCostWei)).isSome = true := by decide
example : autofx_lensMint { autofx_lensInit with locked := 2 } 1 autofx_lensUnitCostWei = none := by decide
example : autofx_lensAcceptOwner autofx_lensInit 0 = none := by decide
end LeanVerify
