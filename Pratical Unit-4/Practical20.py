# Experiment 20: Bayesian Network

P_B = 0.001
P_E = 0.002

P_A_B_E = 0.95
P_A_B_nE = 0.94
P_A_nB_E = 0.29
P_A_nB_nE = 0.001

# Joint Probability: Burglary, Earthquake and Alarm

P_joint = P_B * P_E * P_A_B_E

print("P(Burglary):", P_B)
print("P(Earthquake):", P_E)
print("P(Alarm | Burglary, Earthquake):", P_A_B_E)

print("Joint Probability:", P_joint)