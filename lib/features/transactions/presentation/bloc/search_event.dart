sealed class SearchEvent {
  const SearchEvent();
}

final class SearchStarted extends SearchEvent {
  const SearchStarted({
    this.initialCategoryId,
    this.initialBudgetId,
    this.initialTag,
    this.initialUnbudgetedOnly = false,
    this.initialStartDate,
    this.initialEndDate,
  });

  final String? initialCategoryId;
  final String? initialBudgetId;
  final String? initialTag;
  final bool initialUnbudgetedOnly;
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
}

final class SearchQueryChanged extends SearchEvent {
  const SearchQueryChanged(this.query);

  final String query;
}

final class SearchDebouncedTriggered extends SearchEvent {
  const SearchDebouncedTriggered();
}

final class SearchTypeToggled extends SearchEvent {
  const SearchTypeToggled(this.type);

  final String type;
}

final class SearchPendingToggled extends SearchEvent {
  const SearchPendingToggled();
}

final class SearchBudgetFilterChanged extends SearchEvent {
  const SearchBudgetFilterChanged(this.budgetId);

  final String? budgetId;
}

final class SearchTagFilterChanged extends SearchEvent {
  const SearchTagFilterChanged(this.tag);

  final String? tag;
}

final class SearchUnbudgetedToggled extends SearchEvent {
  const SearchUnbudgetedToggled(this.unbudgetedOnly);

  final bool unbudgetedOnly;
}

final class SearchCategoryCleared extends SearchEvent {
  const SearchCategoryCleared();
}

final class SearchDateCleared extends SearchEvent {
  const SearchDateCleared();
}

final class SearchAllCleared extends SearchEvent {
  const SearchAllCleared();
}

final class SearchRefreshed extends SearchEvent {
  const SearchRefreshed();
}

final class SearchDeleteRequested extends SearchEvent {
  const SearchDeleteRequested(this.localId);

  final String localId;
}

final class SearchRestoreRequested extends SearchEvent {
  const SearchRestoreRequested(this.localId);

  final String localId;
}

final class SearchEffectCleared extends SearchEvent {
  const SearchEffectCleared();
}
