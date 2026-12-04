import LeanVerify.Correctness
namespace LeanVerify
def battleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (battleMint battleInit 2 (2 * battleUnitCostWei)).isSome = true := by decide
example : battleMint { battleInit with locked := 2 } 1 battleUnitCostWei = none := by decide
example : battleAcceptOwner battleInit 0 = none := by decide
end LeanVerify
