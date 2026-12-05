import LeanVerify.Transitions
namespace LeanVerify
def cerc20_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cerc20_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
