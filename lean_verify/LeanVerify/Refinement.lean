import LeanVerify.Correctness
namespace LeanVerify
def solidxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solidxMint solidxInit 2 (2 * solidxUnitCostWei)).isSome = true := by decide
example : solidxMint { solidxInit with locked := 2 } 1 solidxUnitCostWei = none := by decide
example : solidxAcceptOwner solidxInit 0 = none := by decide
end LeanVerify
