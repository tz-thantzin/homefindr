import 'package:intl/intl.dart';

import '../../core/utils/money.dart';
import '../../domain/models/building.dart';
import '../../domain/models/city.dart';
import '../../domain/models/loan.dart';
import '../../domain/models/named.dart';
import '../../domain/models/place.dart';
import '../../domain/models/project.dart';
import '../../domain/models/property.dart';
import '../../domain/models/property_filters.dart';
import '../../l10n/app_localizations.dart';
import '../widgets/common/app_glyph.dart';

typedef Fact = ({String label, String value});

/// What someone pays, in the order they pay it. The total is the line to remember.
typedef Costs = ({List<Fact> lines, Fact total, String? note});

extension BuildingWhere on Building {
  /// Which of the two sentences about the place fits. The names are those of the translations.
  String get whereKind => station == null ? 'district' : 'station';
}

/// How a home is put into words. The translations have the sentences, this has the rules.
extension PropertyText on AppLocalizations {
  String pricePerSqm(Property property, City city) =>
      price_per_sqm(formatMoney(property.price / property.sizeSqm, city.currency));

  String confirmed(Property property) =>
      confirmed_days(property.daysSinceConfirmed(DateTime.now()));

  /// Metres to the station, or the district and city where there is no train.
  String placeOf(Building building, City city) {
    final station = building.station;
    final metres = building.metresToStation;
    if (station != null && metres != null) return to_station(metres, station.nameIn(localeName));
    final district = building.district;
    final cityName = city.nameIn(localeName);
    return district == null ? cityName : in_district(district.nameIn(localeName), cityName);
  }

  String buildingLead(Building building, City city) => building_lead(
    building.whereKind,
    building.metresToStation ?? 0,
    nameAround(building, city),
    building.floors,
    '${building.builtIn}',
  );

  /// The name to put after "near" or "in".
  String nameAround(Building building, City city) {
    final Named? around = building.station ?? building.district;
    return around?.nameIn(localeName) ?? city.nameIn(localeName);
  }

  String floorOf(Property property) => switch (property.floor) {
    final floor? => floor_value(floor, property.building.floors),
    null => floor_unknown,
  };

  String? shoppingCenterOf(Building building) {
    final (center, metres) = (building.shoppingCenter, building.metresToShoppingCenter);
    if (center == null || metres == null) return null;
    return place_away(center.nameIn(localeName), metres);
  }

  List<({AppGlyph glyph, String text})> shortFacts(Property property) => [
    (glyph: AppGlyph.bedrooms, text: bedrooms_short(property.bedrooms)),
    (glyph: AppGlyph.bathrooms, text: bathrooms_short(property.bathrooms)),
    (glyph: AppGlyph.size, text: size_value(formatSize(property.sizeSqm))),
    if (property.floor case final floor?) (glyph: AppGlyph.floor, text: floor_short(floor)),
  ];

  String leadOf(Property property, City city) => listing_lead(
    property.bedrooms,
    formatSize(property.sizeSqm),
    property.deal.name,
    property.building.whereKind,
    nameAround(property.building, city),
  );

  List<Fact> factsOf(Property property) => [
    (label: size, value: size_value(formatSize(property.sizeSqm))),
    (label: bedrooms, value: bedrooms_value(property.bedrooms)),
    (label: bathrooms, value: '${property.bathrooms}'),
    (label: floor, value: floorOf(property)),
    if (property.facing case final side?) (label: facing, value: facing_value(side)),
    (label: furnishing, value: furnishing_value(property.furnishing.name)),
    (label: pets, value: property.petsAllowed ? pets_yes : pets_no),
    (label: built, value: '${property.building.builtIn}'),
    if (property.minimumLeaseMonths case final months? when property.isRent)
      (label: lease, value: lease_value(months)),
    if (property.quota case final owner?) (label: quota, value: quota_value(owner)),
  ];

  /// The usual loan is one of Thailand, so elsewhere there is none to show.
  Loan? loanFor(Property property, City city) {
    if (property.isRent || !city.isInThailand) return null;
    return Loan(
      price: property.price,
      downPaymentPercent: property.downPaymentPercent ?? Loan.usualDownPayment,
    );
  }

  /// Deposit and advance, or down payment and monthly payments, in one line for a card.
  String? termsOf(Property property, City city) {
    if (property.isRent) {
      final (deposit, advance) = (property.depositMonths, property.advanceMonths);
      return deposit == null || advance == null ? null : terms_rent(deposit, advance);
    }
    final loan = loanFor(property, city);
    if (loan != null) {
      return terms_loan(loan.downPaymentPercent, formatMoney(loan.monthly, city.currency));
    }
    final percent = property.downPaymentPercent;
    return percent == null ? null : down_payment(percent);
  }

  Costs costsOf(Property property, City city) {
    String money(num amount) => formatMoney(amount, city.currency);

    if (property.isRent) {
      final advance = property.advanceMonths ?? 0;
      final deposit = property.depositMonths ?? 0;
      final fee = property.agentFee;
      return (
        lines: [
          (label: advance_months(advance), value: money(property.price * advance)),
          (label: deposit_months(deposit), value: money(property.price * deposit)),
          (label: agent_fee, value: fee == null || fee == 0 ? no_agent_fee : money(fee)),
        ],
        total: (label: move_in_total, value: money(property.moveInCost)),
        note: deposit_returns,
      );
    }

    final loan = loanFor(property, city);
    final booking = property.bookingDeposit;
    final percent = property.downPaymentPercent ?? loan?.downPaymentPercent;
    return (
      lines: [
        (label: booking_deposit, value: booking == null ? ask_agent_short : money(booking)),
        if (percent == null)
          (label: loan_down, value: ask_agent_short)
        else
          (
            label: property.downPaymentPercent == null
                ? down_payment_usual(percent)
                : down_payment(percent),
            value: money(property.price * percent / 100),
          ),
        if (loan != null) (label: loan_borrowed, value: money(loan.borrowed)),
      ],
      total: loan == null
          ? (label: full_price, value: money(property.price))
          : (label: monthly_loan, value: money(loan.monthly)),
      note: loan == null ? null : monthly_loan_how(loan.years, formatRate(loan.rate)),
    );
  }

  String speaksOf(Agent agent) => speaks(agent.languages.map(language_name).join(', '));
}

String formatRate(double rate) => NumberFormat('0.##', 'en_US').format(rate);

/// How a search is put into words.
extension FilterText on AppLocalizations {
  String placeLabel(Place place) {
    final name = place.name.nameIn(localeName);
    return place.kind == PlaceKind.line ? whole_line(name) : name;
  }

  String headingOf(PropertyFilters filters, City city, Place? place) => search_heading(
    filters.deal.name,
    place?.kind.name ?? 'anywhere',
    filters.stops,
    place?.name.nameIn(localeName) ?? '',
    city.nameIn(localeName),
  );

  /// The filters that the heading leaves out.
  List<String> detailsOf(PropertyFilters filters, City city) => [
    if (filters.maxPrice case final price?) up_to(formatMoney(price, city.currency)),
    if (filters.bedrooms case final count?) bedrooms_option(count),
    for (final MapEntry(:key, :value) in filters.extras.entries) extraValue(key, value),
  ];

  /// The heading of a search with an address in words, which says all of it.
  String landingHeadingOf(PropertyFilters filters, City city, Place? place) {
    final heading = headingOf(filters, city, place);
    if (filters.bedrooms case final count?) return with_bedrooms(heading, count);
    if (filters.maxPrice case final price?) {
      return with_budget(heading, formatMoney(price, city.currency));
    }
    return heading;
  }

  String extraName(ExtraFilter extra) => switch (extra) {
    ExtraFilter.minSize => extra_name_min_size,
    ExtraFilter.minBathrooms => extra_name_min_bathrooms,
    ExtraFilter.furnishing => extra_name_furnishing,
    ExtraFilter.minFloor => extra_name_min_floor,
    ExtraFilter.pets => extra_name_pets,
    ExtraFilter.maxLease => extra_name_max_lease,
    ExtraFilter.quota => extra_name_quota,
    ExtraFilter.builtAfter => extra_name_built_after,
    ExtraFilter.maxMetres => extra_name_max_metres,
  };

  String extraValue(ExtraFilter extra, String value) => switch (extra) {
    ExtraFilter.minSize => extra_min_size(value),
    ExtraFilter.minBathrooms => extra_min_bathrooms(value),
    ExtraFilter.furnishing => extra_furnishing(value),
    ExtraFilter.minFloor => extra_min_floor(value),
    ExtraFilter.pets => extra_pets,
    ExtraFilter.maxLease => extra_max_lease(value),
    ExtraFilter.quota => extra_quota(value),
    ExtraFilter.builtAfter => extra_built_after(value),
    ExtraFilter.maxMetres => extra_max_metres(value),
  };

  String sortName(PropertySort sort) => switch (sort) {
    PropertySort.confirmed => sort_confirmed,
    PropertySort.priceLow => sort_price_low,
    PropertySort.priceHigh => sort_price_high,
    PropertySort.size => sort_size,
  };
}

/// How a new project is put into words.
extension ProjectText on AppLocalizations {
  /// A month that is over is no news, and does not mean that people can move in.
  String readyOf(Project project) {
    if (project.isReady) return project_ready;
    final month = project.readyOn;
    final now = DateTime.now();
    if (month == null || month.isBefore(DateTime(now.year, now.month))) return project_still_built;
    return project_ready_in(DateFormat.yMMMM(localeName).format(month));
  }

  String? bedroomsOf(Project project) {
    final (from, to) = (project.bedroomsFrom, project.bedroomsTo);
    if (from == null || to == null) return null;
    return from == to ? project_bedrooms_same(from) : project_bedrooms_range(from, to);
  }

  String? sizesOf(Project project) {
    final (from, to) = (project.sizeFrom, project.sizeTo);
    if (from == null || to == null) return null;
    return from == to
        ? size_value(formatSize(from))
        : project_size_range(formatSize(from), formatSize(to));
  }

  List<Fact> projectFacts(Project project) => [
    (label: project_type, value: project_kind(project.kind)),
    (label: project_ready_name, value: readyOf(project)),
    if (project.developer case final developer?) (label: project_developer, value: developer),
    if (bedroomsOf(project) case final rooms?) (label: bedrooms, value: rooms),
    if (sizesOf(project) case final sizes?) (label: size, value: sizes),
    if (project.homes case final homes?) (label: project_homes, value: '$homes'),
    if (project.floors case final floors?) (label: project_floors, value: '$floors'),
    if (project.district case final district?)
      (label: project_district, value: district.nameIn(localeName)),
    if (project.sellsToForeigners) (label: project_foreigners, value: project_foreigners_yes),
  ];
}
