import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_defi_auto_hedge_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_defi_auto_hedge_aiMint st amt val = none := by
  simp [ethmumbai_defi_auto_hedge_aiMint, hLock]

theorem ethmumbai_defi_auto_hedge_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_defi_auto_hedge_aiUnitCostWei) : ethmumbai_defi_auto_hedge_aiMint st amt val = none := by
  unfold ethmumbai_defi_auto_hedge_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_defi_auto_hedge_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_defi_auto_hedge_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_defi_auto_hedge_aiAcceptOwner]
end LeanVerify
