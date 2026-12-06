import LeanVerify.Transitions
namespace LeanVerify
def wireguardx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wireguardx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
