def stats(data: list[int]) -> dict:
    return {
        "count": len(data),
        "min": min(data),
        "max": max(data),
        "mean": sum(data) / len(data),
    }


def main() -> None:
    scores = [42, 87, 19, 65, 93, 31, 78, 55, 12, 100]

    print("=== Score Stats ===")
    for key, val in stats(scores).items():
        print(f"  {key:<7}: {val}")
    print("===================")


if __name__ == "__main__":
    main()
