import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_defi_auto_hedge_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_defi_auto_hedge_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
