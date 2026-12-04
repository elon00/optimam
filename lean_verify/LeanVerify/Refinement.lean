import LeanVerify.Correctness
namespace LeanVerify
def optimamInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (optimamMint optimamInit 2 (2 * optimamUnitCostWei)).isSome = true := by decide
example : optimamMint { optimamInit with locked := 2 } 1 optimamUnitCostWei = none := by decide
example : optimamAcceptOwner optimamInit 0 = none := by decide
end LeanVerify
