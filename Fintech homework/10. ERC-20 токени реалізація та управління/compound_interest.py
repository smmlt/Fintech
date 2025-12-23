define = {
    '+': lambda a, b: a + b,
    '-': lambda a, b: a - b,
    '*': lambda a, b: a * b,
    '/': lambda a, b: a / b,
    '^': lambda a, b: a ** b
}

P = 21000
r = 0.08
n = 4
t = float(input("Введіть кількість років: "))

step1 = define['/'](r, n)
step2 = define['+'](1, step1)
step3 = define['*'](n, t)
step4 = define['^'](step2, step3)
A = define['*'](P, step4)

print(f"Кінцева сума: {A:.2f} грн")