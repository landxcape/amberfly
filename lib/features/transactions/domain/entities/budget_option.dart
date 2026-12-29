class EditorBudgetOption {
  const EditorBudgetOption({
    required this.id,
    required this.name,
    this.active = true,
  });

  final String id;
  final String name;
  final bool active;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EditorBudgetOption &&
          other.id == id &&
          other.name == name &&
          other.active == active);

  @override
  int get hashCode => Object.hash(id, name, active);
}
