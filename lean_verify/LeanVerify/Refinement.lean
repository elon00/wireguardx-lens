import LeanVerify.Correctness
namespace LeanVerify
def wireguardx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wireguardx_lensMint wireguardx_lensInit 2 (2 * wireguardx_lensUnitCostWei)).isSome = true := by decide
example : wireguardx_lensMint { wireguardx_lensInit with locked := 2 } 1 wireguardx_lensUnitCostWei = none := by decide
example : wireguardx_lensAcceptOwner wireguardx_lensInit 0 = none := by decide
end LeanVerify
