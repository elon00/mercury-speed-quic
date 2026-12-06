import LeanVerify.Transitions
namespace LeanVerify
def mercury_speed_quicSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mercury_speed_quicMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
