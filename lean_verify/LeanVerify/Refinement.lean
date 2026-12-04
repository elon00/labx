import LeanVerify.Correctness
namespace LeanVerify
def labxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (labxMint labxInit 2 (2 * labxUnitCostWei)).isSome = true := by decide
example : labxMint { labxInit with locked := 2 } 1 labxUnitCostWei = none := by decide
example : labxAcceptOwner labxInit 0 = none := by decide
end LeanVerify
