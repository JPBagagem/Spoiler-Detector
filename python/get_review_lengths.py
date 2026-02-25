import json
from collections import defaultdict
from matplotlib import pyplot as plt

with open("data/reviewsSimplified.json", "r") as f:
    reviews = json.load(f)
    lens = [len(review["text"]) for review in reviews]

print(f"max = {max(lens)}")
print(f"min = {min(lens)}")
print(f"avg = {sum(lens)/len(lens)}")

len_dict = defaultdict(int)

for l in lens:
    len_dict[l] += 1

keys_sorted = sorted(len_dict)
values_sorted = [len_dict[k] for k in keys_sorted]

print(f"total reviews: {len(lens)}")

plt.plot(keys_sorted, values_sorted)
plt.show()
