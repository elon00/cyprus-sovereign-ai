import LeanVerify.Transitions
namespace LeanVerify
def cyprus_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= cyprus_sovereign_aiQuotaCap
end LeanVerify
