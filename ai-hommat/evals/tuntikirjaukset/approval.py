def approve(actor, owner, same_team=True, manager=True, state="submitted"):
    if not manager or not same_team or actor == owner:
        return "denied"
    if state != "submitted":
        return "invalid state"
    return "approved"


if __name__ == "__main__":
    print("A:", approve("Mira", "Eli"))
    print("B:", approve("Mira", "Mira"))
    print("C:", approve("Mira", "Eli", state="draft"))
