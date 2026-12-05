import LeanVerify.Correctness
namespace LeanVerify
def cerc20_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cerc20_gateMint cerc20_gateInit 2 (2 * cerc20_gateUnitCostWei)).isSome = true := by decide
example : cerc20_gateMint { cerc20_gateInit with locked := 2 } 1 cerc20_gateUnitCostWei = none := by decide
example : cerc20_gateAcceptOwner cerc20_gateInit 0 = none := by decide
end LeanVerify
