# Experiment 24: Alpha-Beta Pruning

def alpha_beta(depth, node, alpha, beta, maximizing):

    if depth == 0:
        return node

    if maximizing:
        best = -float("inf")

        for child in node:
            value = alpha_beta(
                depth - 1, child, alpha, beta, False)

            best = max(best, value)
            alpha = max(alpha, best)

            if beta <= alpha:
                break

        return best

    else:
        best = float("inf")

        for child in node:
            value = alpha_beta(
                depth - 1, child, alpha, beta, True)

            best = min(best, value)
            beta = min(beta, best)

            if beta <= alpha:
                break

        return best

tree = [
    [3, 5],
    [6, 9]
]

result = alpha_beta(2, tree, -float("inf"),
                    float("inf"), True)

print("Optimal Value:", result)