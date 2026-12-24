# Experiment 19: Bayes Theorem

P_D = 0.01
P_Pos_D = 0.90
P_Pos_NotD = 0.05

P_NotD = 1 - P_D

P_Pos = (P_Pos_D * P_D) + (P_Pos_NotD * P_NotD)

P_D_Pos = (P_Pos_D * P_D) / P_Pos

print("Probability of Disease:", P_D)
print("Probability of Positive Test:", P_Pos)
print("Posterior Probability:", round(P_D_Pos, 4))
print("Percentage:", round(P_D_Pos * 100, 2), "%")