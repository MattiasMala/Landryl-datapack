"""What a check found: a few lines for each expectation that failed, then the count.

    from game.report import check, near, run

    def acies():
        check("the stab hits the enemy in front", hits, [(3, "front", 1000)])

    run(acies, gladius)      # ends the program: exit code 1 when a check failed
"""
import sys

failures = []
passed = 0


def check(label, got, wanted):
    """One expectation of a case. Nothing is printed when it holds."""
    global passed
    if got == wanted:
        passed += 1
    else:
        failures.append(label)
        print(f"FAIL {label}\n     got    {got}\n     wanted {wanted}")


def near(label, got, wanted, tolerance=0.02):
    """check() for numbers: each within the tolerance."""
    close = got is not None and len(got) == len(wanted) and all(abs(a - b) <= tolerance for a, b in zip(got, wanted))
    check(label, "close" if close else got, "close" if close else tuple(wanted))


def run(*cases):
    """Runs the cases (functions made of check() calls) one by one, prints the result of each
    and the total, and ends the program."""
    for case in cases:
        before = len(failures)
        case()
        print(f"{case.__name__}: {'ok' if len(failures) == before else f'{len(failures) - before} failed'}")
    print()
    print(f"{passed} checks passed, {len(failures)} failed")
    for label in failures:
        print("  -", label)
    sys.exit(1 if failures else 0)
