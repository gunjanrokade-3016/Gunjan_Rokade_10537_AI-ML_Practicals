# Experiment 14: Course Advisory System

interests = ["AI", "Programming"]
skills = ["Python", "Mathematics"]

courses = {
    "Machine Learning": ["AI", "Python"],
    "Web Development": ["Programming", "HTML"],
    "Data Science": ["Python", "Mathematics"],
    "Robotics": ["AI", "Mathematics"]
}

print("Recommended Courses:")

for course, requirements in courses.items():
    if any(x in interests or x in skills
           for x in requirements):
        print(course)