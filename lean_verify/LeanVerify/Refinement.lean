import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_defi_auto_hedge_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_defi_auto_hedge_aiMint ethmumbai_defi_auto_hedge_aiInit 2 (2 * ethmumbai_defi_auto_hedge_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_defi_auto_hedge_aiMint { ethmumbai_defi_auto_hedge_aiInit with locked := 2 } 1 ethmumbai_defi_auto_hedge_aiUnitCostWei = none := by decide
example : ethmumbai_defi_auto_hedge_aiAcceptOwner ethmumbai_defi_auto_hedge_aiInit 0 = none := by decide
end LeanVerify
