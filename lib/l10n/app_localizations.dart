import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_my.dart';
import 'app_localizations_th.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('my'),
    Locale('th'),
    Locale('zh'),
  ];

  /// No description provided for @nav_rent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get nav_rent;

  /// No description provided for @nav_buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get nav_buy;

  /// No description provided for @nav_projects.
  ///
  /// In en, this message translates to:
  /// **'New projects'**
  String get nav_projects;

  /// No description provided for @nav_contact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get nav_contact;

  /// No description provided for @nav_saved.
  ///
  /// In en, this message translates to:
  /// **'Saved homes'**
  String get nav_saved;

  /// No description provided for @site_promise.
  ///
  /// In en, this message translates to:
  /// **'If it\'s here, you can still have it.'**
  String get site_promise;

  /// No description provided for @site_rule.
  ///
  /// In en, this message translates to:
  /// **'Agents confirm each home at least every 14 days. When they don\'t, it leaves search until they do.'**
  String get site_rule;

  /// No description provided for @site_sample.
  ///
  /// In en, this message translates to:
  /// **'Design preview. Every home, building and price here is invented.'**
  String get site_sample;

  /// No description provided for @site_station_source.
  ///
  /// In en, this message translates to:
  /// **'Station positions © OpenStreetMap contributors.'**
  String get site_station_source;

  /// No description provided for @site_explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get site_explore;

  /// No description provided for @site_copyright.
  ///
  /// In en, this message translates to:
  /// **'© 2026 {brand}. All rights reserved.'**
  String site_copyright(String brand);

  /// No description provided for @site_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get site_language;

  /// No description provided for @site_change_city.
  ///
  /// In en, this message translates to:
  /// **'{city}. Change city'**
  String site_change_city(String city);

  /// No description provided for @failure_title.
  ///
  /// In en, this message translates to:
  /// **'This page did not load'**
  String get failure_title;

  /// No description provided for @failure_advice.
  ///
  /// In en, this message translates to:
  /// **'The fault is ours. Trying again often works.'**
  String get failure_advice;

  /// No description provided for @failure_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get failure_retry;

  /// No description provided for @not_found_title.
  ///
  /// In en, this message translates to:
  /// **'There is no page at this address'**
  String get not_found_title;

  /// No description provided for @not_found_advice.
  ///
  /// In en, this message translates to:
  /// **'The link may be old or mistyped.'**
  String get not_found_advice;

  /// No description provided for @not_found_home.
  ///
  /// In en, this message translates to:
  /// **'Go to the home page'**
  String get not_found_home;

  /// No description provided for @a_month.
  ///
  /// In en, this message translates to:
  /// **'a month'**
  String get a_month;

  /// No description provided for @listing_lead.
  ///
  /// In en, this message translates to:
  /// **'{bedrooms, plural, =0 {Studio} one {{bedrooms} bedroom} other {{bedrooms} bedrooms}}, {size} sqm {deal, select, rent {to rent} other {for sale}} {where, select, station {near} other {in}} {place}'**
  String listing_lead(int bedrooms, String size, String deal, String where, String place);

  /// No description provided for @price_per_sqm.
  ///
  /// In en, this message translates to:
  /// **'{price} per sqm'**
  String price_per_sqm(String price);

  /// No description provided for @deposit_months.
  ///
  /// In en, this message translates to:
  /// **'Deposit, {months, plural, one {{months} month} other {{months} months}}'**
  String deposit_months(int months);

  /// No description provided for @advance_months.
  ///
  /// In en, this message translates to:
  /// **'Advance rent, {months, plural, one {{months} month} other {{months} months}}'**
  String advance_months(int months);

  /// No description provided for @agent_fee.
  ///
  /// In en, this message translates to:
  /// **'Agent fee'**
  String get agent_fee;

  /// No description provided for @no_agent_fee.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get no_agent_fee;

  /// No description provided for @move_in_total.
  ///
  /// In en, this message translates to:
  /// **'To move in'**
  String get move_in_total;

  /// No description provided for @deposit_returns.
  ///
  /// In en, this message translates to:
  /// **'The deposit comes back when you leave, less any damage.'**
  String get deposit_returns;

  /// No description provided for @booking_deposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit to reserve'**
  String get booking_deposit;

  /// No description provided for @down_payment.
  ///
  /// In en, this message translates to:
  /// **'Down payment, {percent}%'**
  String down_payment(int percent);

  /// No description provided for @down_payment_usual.
  ///
  /// In en, this message translates to:
  /// **'Down payment, if {percent}%'**
  String down_payment_usual(int percent);

  /// No description provided for @full_price.
  ///
  /// In en, this message translates to:
  /// **'Full price'**
  String get full_price;

  /// No description provided for @monthly_loan.
  ///
  /// In en, this message translates to:
  /// **'Each month, about'**
  String get monthly_loan;

  /// No description provided for @monthly_loan_how.
  ///
  /// In en, this message translates to:
  /// **'With a loan over {years} years at {rate}%.'**
  String monthly_loan_how(int years, String rate);

  /// No description provided for @ask_agent_short.
  ///
  /// In en, this message translates to:
  /// **'Ask the agent'**
  String get ask_agent_short;

  /// No description provided for @terms_rent.
  ///
  /// In en, this message translates to:
  /// **'{deposit, plural, =0 {No deposit} one {{deposit} month deposit} other {{deposit} months deposit}}, {advance, plural, one {{advance} month} other {{advance} months}} advance'**
  String terms_rent(int deposit, int advance);

  /// No description provided for @terms_loan.
  ///
  /// In en, this message translates to:
  /// **'{percent}% down, about {monthly} a month'**
  String terms_loan(int percent, String monthly);

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @size_value.
  ///
  /// In en, this message translates to:
  /// **'{size} sqm'**
  String size_value(String size);

  /// No description provided for @bedrooms.
  ///
  /// In en, this message translates to:
  /// **'Bedrooms'**
  String get bedrooms;

  /// No description provided for @bedrooms_value.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {Studio} other {{count}}}'**
  String bedrooms_value(int count);

  /// No description provided for @bathrooms.
  ///
  /// In en, this message translates to:
  /// **'Bathrooms'**
  String get bathrooms;

  /// No description provided for @floor.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get floor;

  /// No description provided for @floor_value.
  ///
  /// In en, this message translates to:
  /// **'{floor} of {total}'**
  String floor_value(int floor, int total);

  /// No description provided for @floor_unknown.
  ///
  /// In en, this message translates to:
  /// **'Ask the agent'**
  String get floor_unknown;

  /// No description provided for @furnishing.
  ///
  /// In en, this message translates to:
  /// **'Furnishing'**
  String get furnishing;

  /// No description provided for @pets.
  ///
  /// In en, this message translates to:
  /// **'Pets'**
  String get pets;

  /// No description provided for @pets_yes.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get pets_yes;

  /// No description provided for @pets_no.
  ///
  /// In en, this message translates to:
  /// **'Not allowed'**
  String get pets_no;

  /// No description provided for @built.
  ///
  /// In en, this message translates to:
  /// **'Built'**
  String get built;

  /// No description provided for @lease.
  ///
  /// In en, this message translates to:
  /// **'Shortest lease'**
  String get lease;

  /// No description provided for @lease_value.
  ///
  /// In en, this message translates to:
  /// **'{months} months'**
  String lease_value(int months);

  /// No description provided for @quota.
  ///
  /// In en, this message translates to:
  /// **'Ownership quota'**
  String get quota;

  /// No description provided for @facing.
  ///
  /// In en, this message translates to:
  /// **'Main window faces'**
  String get facing;

  /// No description provided for @nearest_stations.
  ///
  /// In en, this message translates to:
  /// **'Nearest stations'**
  String get nearest_stations;

  /// No description provided for @nearest_shopping_center.
  ///
  /// In en, this message translates to:
  /// **'Nearest shopping center'**
  String get nearest_shopping_center;

  /// No description provided for @metres_value.
  ///
  /// In en, this message translates to:
  /// **'{metres} m'**
  String metres_value(int metres);

  /// No description provided for @straight_line.
  ///
  /// In en, this message translates to:
  /// **'Measured in a straight line. The walk is longer.'**
  String get straight_line;

  /// No description provided for @similar_homes.
  ///
  /// In en, this message translates to:
  /// **'Similar homes nearby'**
  String get similar_homes;

  /// No description provided for @chat_on_line.
  ///
  /// In en, this message translates to:
  /// **'Chat on LINE'**
  String get chat_on_line;

  /// No description provided for @line_id.
  ///
  /// In en, this message translates to:
  /// **'LINE ID'**
  String get line_id;

  /// No description provided for @send_enquiry.
  ///
  /// In en, this message translates to:
  /// **'Send enquiry'**
  String get send_enquiry;

  /// No description provided for @bedrooms_short.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {Studio} one {{count} bed} other {{count} beds}}'**
  String bedrooms_short(int count);

  /// No description provided for @bathrooms_short.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {{count} bath} other {{count} baths}}'**
  String bathrooms_short(int count);

  /// No description provided for @floor_short.
  ///
  /// In en, this message translates to:
  /// **'Floor {floor}'**
  String floor_short(int floor);

  /// No description provided for @to_station.
  ///
  /// In en, this message translates to:
  /// **'{metres} m to {station}'**
  String to_station(int metres, String station);

  /// No description provided for @all_photos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {See the photo} other {See all {count} photos}}'**
  String all_photos(int count);

  /// No description provided for @close_photos.
  ///
  /// In en, this message translates to:
  /// **'Close photos'**
  String get close_photos;

  /// No description provided for @photo_of.
  ///
  /// In en, this message translates to:
  /// **'{number} of {total}'**
  String photo_of(int number, int total);

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'Identity checked'**
  String get verified;

  /// No description provided for @speaks.
  ///
  /// In en, this message translates to:
  /// **'Speaks {languages}'**
  String speaks(String languages);

  /// No description provided for @in_building.
  ///
  /// In en, this message translates to:
  /// **'In the building'**
  String get in_building;

  /// No description provided for @above_floors.
  ///
  /// In en, this message translates to:
  /// **'{below} floors below, {above} above'**
  String above_floors(int below, int above);

  /// No description provided for @see_building.
  ///
  /// In en, this message translates to:
  /// **'See all homes in {building}'**
  String see_building(String building);

  /// No description provided for @loan_title.
  ///
  /// In en, this message translates to:
  /// **'What a loan would cost'**
  String get loan_title;

  /// No description provided for @loan_down.
  ///
  /// In en, this message translates to:
  /// **'Down payment'**
  String get loan_down;

  /// No description provided for @loan_down_value.
  ///
  /// In en, this message translates to:
  /// **'{percent}% ({amount})'**
  String loan_down_value(int percent, String amount);

  /// No description provided for @loan_years.
  ///
  /// In en, this message translates to:
  /// **'Loan length'**
  String get loan_years;

  /// No description provided for @loan_years_value.
  ///
  /// In en, this message translates to:
  /// **'{count} years'**
  String loan_years_value(int count);

  /// No description provided for @loan_rate.
  ///
  /// In en, this message translates to:
  /// **'Interest rate'**
  String get loan_rate;

  /// No description provided for @loan_rate_value.
  ///
  /// In en, this message translates to:
  /// **'{rate}% a year'**
  String loan_rate_value(String rate);

  /// No description provided for @loan_borrowed.
  ///
  /// In en, this message translates to:
  /// **'Borrowed'**
  String get loan_borrowed;

  /// No description provided for @loan_interest.
  ///
  /// In en, this message translates to:
  /// **'Total interest'**
  String get loan_interest;

  /// No description provided for @loan_estimate.
  ///
  /// In en, this message translates to:
  /// **'An estimate with a fixed rate. Your bank sets the real rate, fees and limits.'**
  String get loan_estimate;

  /// No description provided for @confirmed_days.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0 {Confirmed today} =1 {Confirmed yesterday} other {Confirmed {days} days ago}}'**
  String confirmed_days(int days);

  /// No description provided for @no_photo.
  ///
  /// In en, this message translates to:
  /// **'No photo yet'**
  String get no_photo;

  /// No description provided for @next_photo.
  ///
  /// In en, this message translates to:
  /// **'Next photo'**
  String get next_photo;

  /// No description provided for @previous_photo.
  ///
  /// In en, this message translates to:
  /// **'Previous photo'**
  String get previous_photo;

  /// No description provided for @independent_agent.
  ///
  /// In en, this message translates to:
  /// **'Independent agent'**
  String get independent_agent;

  /// No description provided for @in_district.
  ///
  /// In en, this message translates to:
  /// **'{district}, {city}'**
  String in_district(String district, String city);

  /// No description provided for @place.
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get place;

  /// No description provided for @no_place.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches. Try a district or station.'**
  String get no_place;

  /// No description provided for @deal_rent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get deal_rent;

  /// No description provided for @deal_sale.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get deal_sale;

  /// No description provided for @any.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get any;

  /// No description provided for @budget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get budget;

  /// No description provided for @up_to.
  ///
  /// In en, this message translates to:
  /// **'Up to {price}'**
  String up_to(String price);

  /// No description provided for @any_price.
  ///
  /// In en, this message translates to:
  /// **'Any price'**
  String get any_price;

  /// No description provided for @show_results.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {Show {count} home} other {Show {count} homes}}'**
  String show_results(int count);

  /// No description provided for @homes_found.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No homes match} one {{count} home, confirmed available} other {{count} homes, all confirmed available}}'**
  String homes_found(int count);

  /// No description provided for @anywhere.
  ///
  /// In en, this message translates to:
  /// **'Anywhere in {city}'**
  String anywhere(String city);

  /// No description provided for @bedrooms_option.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {Studio} =1 {1 bedroom} =2 {2 bedrooms} other {3 or more}}'**
  String bedrooms_option(int count);

  /// No description provided for @sort_by.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sort_by;

  /// No description provided for @sort_confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed most recently'**
  String get sort_confirmed;

  /// No description provided for @sort_price_low.
  ///
  /// In en, this message translates to:
  /// **'Lowest price first'**
  String get sort_price_low;

  /// No description provided for @sort_price_high.
  ///
  /// In en, this message translates to:
  /// **'Highest price first'**
  String get sort_price_high;

  /// No description provided for @sort_size.
  ///
  /// In en, this message translates to:
  /// **'Largest first'**
  String get sort_size;

  /// No description provided for @empty_title.
  ///
  /// In en, this message translates to:
  /// **'No homes match all of that'**
  String get empty_title;

  /// No description provided for @empty_advice.
  ///
  /// In en, this message translates to:
  /// **'Nothing that fits every filter is confirmed here right now.'**
  String get empty_advice;

  /// No description provided for @empty_action.
  ///
  /// In en, this message translates to:
  /// **'Remove all other filters'**
  String get empty_action;

  /// No description provided for @empty_under.
  ///
  /// In en, this message translates to:
  /// **'No homes up to {price} here'**
  String empty_under(String price);

  /// No description provided for @empty_lowest.
  ///
  /// In en, this message translates to:
  /// **'The lowest price that matches the rest of your search is {price}.'**
  String empty_lowest(String price);

  /// No description provided for @raise_budget.
  ///
  /// In en, this message translates to:
  /// **'Raise the budget to {price}'**
  String raise_budget(String price);

  /// No description provided for @map_label.
  ///
  /// In en, this message translates to:
  /// **'Map of matching homes'**
  String get map_label;

  /// No description provided for @pin_label.
  ///
  /// In en, this message translates to:
  /// **'{building}, {count, plural, one {{count} home} other {{count} homes}}'**
  String pin_label(String building, int count);

  /// No description provided for @next_homes.
  ///
  /// In en, this message translates to:
  /// **'Next 20 homes'**
  String get next_homes;

  /// No description provided for @show_list.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get show_list;

  /// No description provided for @show_map.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get show_map;

  /// No description provided for @search_heading.
  ///
  /// In en, this message translates to:
  /// **'{deal, select, rent {Homes to rent} other {Homes for sale}} {where, select, station {{stops, plural, =0 {near} one {within {stops} stop of} other {within {stops} stops of}} {place}} line {on the {place}} mall {near {place}} anywhere {in {city}} other {in {place}}}'**
  String search_heading(String deal, String where, int stops, String place, String city);

  /// No description provided for @place_example.
  ///
  /// In en, this message translates to:
  /// **'District, station, mall or building'**
  String get place_example;

  /// No description provided for @place_example_no_trains.
  ///
  /// In en, this message translates to:
  /// **'District, mall or building'**
  String get place_example_no_trains;

  /// No description provided for @buildings.
  ///
  /// In en, this message translates to:
  /// **'Buildings'**
  String get buildings;

  /// No description provided for @place_with_stops.
  ///
  /// In en, this message translates to:
  /// **'{place}, {stops, plural, one {{stops} stop} other {{stops} stops}}'**
  String place_with_stops(String place, int stops);

  /// No description provided for @budget_rent.
  ///
  /// In en, this message translates to:
  /// **'Most you would pay a month'**
  String get budget_rent;

  /// No description provided for @budget_sale.
  ///
  /// In en, this message translates to:
  /// **'Most you would pay'**
  String get budget_sale;

  /// No description provided for @more_filters.
  ///
  /// In en, this message translates to:
  /// **'More filters'**
  String get more_filters;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @more_used.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {None} other {{count} in use}}'**
  String more_used(int count);

  /// No description provided for @show_nearby.
  ///
  /// In en, this message translates to:
  /// **'Nothing fits yet. See what is close'**
  String get show_nearby;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @commute.
  ///
  /// In en, this message translates to:
  /// **'How far you would ride'**
  String get commute;

  /// No description provided for @stops_option.
  ///
  /// In en, this message translates to:
  /// **'{stops, plural, =0 {At the station} one {{stops} stop} other {{stops} stops}}'**
  String stops_option(int stops);

  /// No description provided for @clear_filters.
  ///
  /// In en, this message translates to:
  /// **'Clear all filters'**
  String get clear_filters;

  /// No description provided for @remove_filter.
  ///
  /// In en, this message translates to:
  /// **'Remove filter: {name}'**
  String remove_filter(String name);

  /// No description provided for @districts.
  ///
  /// In en, this message translates to:
  /// **'Districts'**
  String get districts;

  /// No description provided for @shopping_centers.
  ///
  /// In en, this message translates to:
  /// **'Shopping centers'**
  String get shopping_centers;

  /// No description provided for @whole_line.
  ///
  /// In en, this message translates to:
  /// **'Whole {line}'**
  String whole_line(String line);

  /// No description provided for @updating.
  ///
  /// In en, this message translates to:
  /// **'Updating…'**
  String get updating;

  /// No description provided for @extra_name_min_size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get extra_name_min_size;

  /// No description provided for @extra_name_min_bathrooms.
  ///
  /// In en, this message translates to:
  /// **'Bathrooms'**
  String get extra_name_min_bathrooms;

  /// No description provided for @extra_name_furnishing.
  ///
  /// In en, this message translates to:
  /// **'Furnishing'**
  String get extra_name_furnishing;

  /// No description provided for @extra_name_min_floor.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get extra_name_min_floor;

  /// No description provided for @extra_name_pets.
  ///
  /// In en, this message translates to:
  /// **'Pets'**
  String get extra_name_pets;

  /// No description provided for @extra_name_max_lease.
  ///
  /// In en, this message translates to:
  /// **'Shortest lease'**
  String get extra_name_max_lease;

  /// No description provided for @extra_name_quota.
  ///
  /// In en, this message translates to:
  /// **'Ownership quota'**
  String get extra_name_quota;

  /// No description provided for @extra_name_built_after.
  ///
  /// In en, this message translates to:
  /// **'Building age'**
  String get extra_name_built_after;

  /// No description provided for @extra_name_max_metres.
  ///
  /// In en, this message translates to:
  /// **'Distance to the station'**
  String get extra_name_max_metres;

  /// No description provided for @extra_min_size.
  ///
  /// In en, this message translates to:
  /// **'{value} sqm or more'**
  String extra_min_size(String value);

  /// No description provided for @extra_min_bathrooms.
  ///
  /// In en, this message translates to:
  /// **'{value} bathrooms or more'**
  String extra_min_bathrooms(String value);

  /// No description provided for @extra_furnishing.
  ///
  /// In en, this message translates to:
  /// **'{value, select, furnished {Furnished} partly {Partly furnished} other {Unfurnished}}'**
  String extra_furnishing(String value);

  /// No description provided for @extra_min_floor.
  ///
  /// In en, this message translates to:
  /// **'Floor {value} or higher'**
  String extra_min_floor(String value);

  /// No description provided for @extra_pets.
  ///
  /// In en, this message translates to:
  /// **'Pets allowed'**
  String get extra_pets;

  /// No description provided for @extra_max_lease.
  ///
  /// In en, this message translates to:
  /// **'From {value} months'**
  String extra_max_lease(String value);

  /// No description provided for @extra_quota.
  ///
  /// In en, this message translates to:
  /// **'{value, select, foreign {Foreign quota} other {Thai quota}}'**
  String extra_quota(String value);

  /// No description provided for @extra_built_after.
  ///
  /// In en, this message translates to:
  /// **'Built in {value} or later'**
  String extra_built_after(String value);

  /// No description provided for @extra_max_metres.
  ///
  /// In en, this message translates to:
  /// **'Up to {value} m to the station'**
  String extra_max_metres(String value);

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @line_about.
  ///
  /// In en, this message translates to:
  /// **'LINE: ask about {home}'**
  String line_about(String home);

  /// No description provided for @home_headline.
  ///
  /// In en, this message translates to:
  /// **'Find a home in {city} that is really available'**
  String home_headline(String city);

  /// No description provided for @home_promise.
  ///
  /// In en, this message translates to:
  /// **'Every home here was confirmed by its agent in the last 14 days.'**
  String get home_promise;

  /// No description provided for @next_home.
  ///
  /// In en, this message translates to:
  /// **'Next home'**
  String get next_home;

  /// No description provided for @latest.
  ///
  /// In en, this message translates to:
  /// **'Just confirmed'**
  String get latest;

  /// No description provided for @commute_title.
  ///
  /// In en, this message translates to:
  /// **'How far will you ride?'**
  String get commute_title;

  /// No description provided for @commute_how.
  ///
  /// In en, this message translates to:
  /// **'Choose the station you travel to every day. We count the homes within reach.'**
  String get commute_how;

  /// No description provided for @commute_from.
  ///
  /// In en, this message translates to:
  /// **'Your station'**
  String get commute_from;

  /// No description provided for @commute_ride.
  ///
  /// In en, this message translates to:
  /// **'Longest ride'**
  String get commute_ride;

  /// No description provided for @commute_stops.
  ///
  /// In en, this message translates to:
  /// **'{stops, plural, =0 {walk from the station} one {{stops} stop} other {{stops} stops}}'**
  String commute_stops(int stops);

  /// No description provided for @homes_to_rent.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {home to rent} other {homes to rent}}'**
  String homes_to_rent(int count);

  /// No description provided for @homes_to_buy.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {home for sale} other {homes for sale}}'**
  String homes_to_buy(int count);

  /// No description provided for @commute_show.
  ///
  /// In en, this message translates to:
  /// **'Show these homes'**
  String get commute_show;

  /// No description provided for @busiest_buildings.
  ///
  /// In en, this message translates to:
  /// **'Buildings with the most homes'**
  String get busiest_buildings;

  /// No description provided for @building_place.
  ///
  /// In en, this message translates to:
  /// **'{floors} floors, {where, select, station {near} other {in}} {place}'**
  String building_place(int floors, String where, String place);

  /// No description provided for @homes_count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {{count} home} other {{count} homes}}'**
  String homes_count(int count);

  /// No description provided for @building_from.
  ///
  /// In en, this message translates to:
  /// **'Rent from {price}'**
  String building_from(String price);

  /// No description provided for @see_all_homes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {See {count} home} other {See all {count} homes}}'**
  String see_all_homes(int count);

  /// No description provided for @popular_stations.
  ///
  /// In en, this message translates to:
  /// **'Popular stations'**
  String get popular_stations;

  /// No description provided for @popular_districts.
  ///
  /// In en, this message translates to:
  /// **'Popular districts'**
  String get popular_districts;

  /// No description provided for @browse_districts.
  ///
  /// In en, this message translates to:
  /// **'Browse by district'**
  String get browse_districts;

  /// No description provided for @from_price.
  ///
  /// In en, this message translates to:
  /// **'From {price}'**
  String from_price(String price);

  /// No description provided for @popular_searches.
  ///
  /// In en, this message translates to:
  /// **'Popular searches'**
  String get popular_searches;

  /// No description provided for @by_station.
  ///
  /// In en, this message translates to:
  /// **'By station'**
  String get by_station;

  /// No description provided for @by_budget.
  ///
  /// In en, this message translates to:
  /// **'By budget'**
  String get by_budget;

  /// No description provided for @by_bedrooms.
  ///
  /// In en, this message translates to:
  /// **'By bedrooms'**
  String get by_bedrooms;

  /// No description provided for @by_district.
  ///
  /// In en, this message translates to:
  /// **'By district'**
  String get by_district;

  /// No description provided for @facilities.
  ///
  /// In en, this message translates to:
  /// **'Facilities'**
  String get facilities;

  /// No description provided for @projects_title.
  ///
  /// In en, this message translates to:
  /// **'New projects in {city}'**
  String projects_title(String city);

  /// No description provided for @projects_how.
  ///
  /// In en, this message translates to:
  /// **'New condos and houses, sold by their developers. Our team confirms each project at least every 30 days.'**
  String get projects_how;

  /// No description provided for @project_from.
  ///
  /// In en, this message translates to:
  /// **'From {price}'**
  String project_from(String price);

  /// No description provided for @project_ready.
  ///
  /// In en, this message translates to:
  /// **'Ready to move in'**
  String get project_ready;

  /// No description provided for @project_ready_in.
  ///
  /// In en, this message translates to:
  /// **'Ready in {month}'**
  String project_ready_in(String month);

  /// No description provided for @project_still_built.
  ///
  /// In en, this message translates to:
  /// **'Still being built'**
  String get project_still_built;

  /// No description provided for @project_type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get project_type;

  /// No description provided for @project_ready_name.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get project_ready_name;

  /// No description provided for @projects_empty.
  ///
  /// In en, this message translates to:
  /// **'No new projects in {city} right now'**
  String projects_empty(String city);

  /// No description provided for @see_all_projects.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {See {count} project} other {See all {count} projects}}'**
  String see_all_projects(int count);

  /// No description provided for @project_lead.
  ///
  /// In en, this message translates to:
  /// **'{kind} {where, select, station {near} other {in}} {place}'**
  String project_lead(String kind, String where, String place);

  /// No description provided for @project_confirmed.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0 {Confirmed on sale today} =1 {Confirmed on sale yesterday} other {Confirmed on sale {days} days ago}}'**
  String project_confirmed(int days);

  /// No description provided for @project_developer.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get project_developer;

  /// No description provided for @project_bedrooms_same.
  ///
  /// In en, this message translates to:
  /// **'{fewest, plural, =0 {Studio} one {{fewest} bedroom} other {{fewest} bedrooms}}'**
  String project_bedrooms_same(int fewest);

  /// No description provided for @project_bedrooms_range.
  ///
  /// In en, this message translates to:
  /// **'{fewest, plural, =0 {Studio} other {{fewest}}} to {most, plural, one {{most} bedroom} other {{most} bedrooms}}'**
  String project_bedrooms_range(int fewest, int most);

  /// No description provided for @project_size_range.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to} sqm'**
  String project_size_range(String from, String to);

  /// No description provided for @project_homes.
  ///
  /// In en, this message translates to:
  /// **'Homes in the project'**
  String get project_homes;

  /// No description provided for @project_floors.
  ///
  /// In en, this message translates to:
  /// **'Floors'**
  String get project_floors;

  /// No description provided for @project_district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get project_district;

  /// No description provided for @project_foreigners.
  ///
  /// In en, this message translates to:
  /// **'Foreign buyers'**
  String get project_foreigners;

  /// No description provided for @project_foreigners_yes.
  ///
  /// In en, this message translates to:
  /// **'Can buy here'**
  String get project_foreigners_yes;

  /// No description provided for @project_about.
  ///
  /// In en, this message translates to:
  /// **'About the project'**
  String get project_about;

  /// No description provided for @project_plan.
  ///
  /// In en, this message translates to:
  /// **'How you pay'**
  String get project_plan;

  /// No description provided for @project_plan_how.
  ///
  /// In en, this message translates to:
  /// **'For the cheapest home. The booking fee is usually part of the price. The developer sets the final terms.'**
  String get project_plan_how;

  /// No description provided for @project_booking.
  ///
  /// In en, this message translates to:
  /// **'Booking fee'**
  String get project_booking;

  /// No description provided for @project_down.
  ///
  /// In en, this message translates to:
  /// **'Down payment, {percent}%'**
  String project_down(int percent);

  /// No description provided for @project_rest.
  ///
  /// In en, this message translates to:
  /// **'When you move in, {percent}%'**
  String project_rest(int percent);

  /// No description provided for @project_rest_how.
  ///
  /// In en, this message translates to:
  /// **'From your savings or with a loan from a bank.'**
  String get project_rest_how;

  /// No description provided for @project_later.
  ///
  /// In en, this message translates to:
  /// **'After moving in, {percent}%'**
  String project_later(int percent);

  /// No description provided for @project_later_free.
  ///
  /// In en, this message translates to:
  /// **'To the developer over {months} months, about {amount} a month without interest.'**
  String project_later_free(int months, String amount);

  /// No description provided for @project_later_rate.
  ///
  /// In en, this message translates to:
  /// **'To the developer over {months} months, with {rate}% interest a year.'**
  String project_later_rate(int months, String rate);

  /// No description provided for @project_later_open.
  ///
  /// In en, this message translates to:
  /// **'To the developer over {months} months. Ask us about the interest.'**
  String project_later_open(int months);

  /// No description provided for @project_ask.
  ///
  /// In en, this message translates to:
  /// **'Ask about this project'**
  String get project_ask;

  /// No description provided for @project_others.
  ///
  /// In en, this message translates to:
  /// **'More new projects in {city}'**
  String project_others(String city);

  /// No description provided for @nav_account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get nav_account;

  /// No description provided for @nav_compare.
  ///
  /// In en, this message translates to:
  /// **'Compare homes'**
  String get nav_compare;

  /// No description provided for @nav_agents.
  ///
  /// In en, this message translates to:
  /// **'For agents'**
  String get nav_agents;

  /// No description provided for @site_powered_by.
  ///
  /// In en, this message translates to:
  /// **'Powered by {name}'**
  String site_powered_by(String name);

  /// No description provided for @site_policies.
  ///
  /// In en, this message translates to:
  /// **'Please read:'**
  String get site_policies;

  /// No description provided for @site_notice.
  ///
  /// In en, this message translates to:
  /// **'Notice'**
  String get site_notice;

  /// No description provided for @page_changed.
  ///
  /// In en, this message translates to:
  /// **'Last changed: {date}'**
  String page_changed(String date);

  /// No description provided for @page_draft.
  ///
  /// In en, this message translates to:
  /// **'First version. A lawyer has not checked this page yet.'**
  String get page_draft;

  /// No description provided for @account_title.
  ///
  /// In en, this message translates to:
  /// **'Your account'**
  String get account_title;

  /// No description provided for @signed_in_as.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {email}'**
  String signed_in_as(String email);

  /// No description provided for @sign_in_title.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get sign_in_title;

  /// No description provided for @sign_in_how.
  ///
  /// In en, this message translates to:
  /// **'Save homes and searches. We email you a code, so there is no password.'**
  String get sign_in_how;

  /// No description provided for @account_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get account_email;

  /// No description provided for @send_code.
  ///
  /// In en, this message translates to:
  /// **'Email me a code'**
  String get send_code;

  /// No description provided for @sending_code.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get sending_code;

  /// No description provided for @account_privacy.
  ///
  /// In en, this message translates to:
  /// **'We keep your email address, what you save and the messages you send. You can download or delete all of it.'**
  String get account_privacy;

  /// No description provided for @code_sent.
  ///
  /// In en, this message translates to:
  /// **'We sent a code to {email}. It works for one hour.'**
  String code_sent(String email);

  /// No description provided for @sign_in_code.
  ///
  /// In en, this message translates to:
  /// **'Six-digit code'**
  String get sign_in_code;

  /// No description provided for @sign_in.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get sign_in;

  /// No description provided for @signing_in.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get signing_in;

  /// No description provided for @other_email.
  ///
  /// In en, this message translates to:
  /// **'Use another email address'**
  String get other_email;

  /// No description provided for @sign_out.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get sign_out;

  /// No description provided for @saved_homes_empty.
  ///
  /// In en, this message translates to:
  /// **'Press the heart on a home to keep it here.'**
  String get saved_homes_empty;

  /// No description provided for @saved_homes_hidden.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {{count} saved home is hidden until its agent confirms it again.} other {{count} saved homes are hidden until their agents confirm them again.}}'**
  String saved_homes_hidden(int count);

  /// No description provided for @find_homes.
  ///
  /// In en, this message translates to:
  /// **'Find homes'**
  String get find_homes;

  /// No description provided for @saved_searches.
  ///
  /// In en, this message translates to:
  /// **'Saved searches'**
  String get saved_searches;

  /// No description provided for @saved_searches_empty.
  ///
  /// In en, this message translates to:
  /// **'Save a search to come back to it, or to hear about new homes.'**
  String get saved_searches_empty;

  /// No description provided for @email_new_homes.
  ///
  /// In en, this message translates to:
  /// **'Email me new homes'**
  String get email_new_homes;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @remove_named.
  ///
  /// In en, this message translates to:
  /// **'Remove: {name}'**
  String remove_named(String name);

  /// No description provided for @sent_enquiries.
  ///
  /// In en, this message translates to:
  /// **'Messages you sent'**
  String get sent_enquiries;

  /// No description provided for @sent_enquiries_empty.
  ///
  /// In en, this message translates to:
  /// **'Messages you send to agents while signed in appear here.'**
  String get sent_enquiries_empty;

  /// No description provided for @home_hidden.
  ///
  /// In en, this message translates to:
  /// **'A home that is not shown now'**
  String get home_hidden;

  /// No description provided for @account_data.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get account_data;

  /// No description provided for @account_data_how.
  ///
  /// In en, this message translates to:
  /// **'Download everything we keep about you, or delete it all.'**
  String get account_data_how;

  /// No description provided for @download_data.
  ///
  /// In en, this message translates to:
  /// **'Download my data'**
  String get download_data;

  /// No description provided for @delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get delete_account;

  /// No description provided for @narrower_bedrooms.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {Studio} =1 {1 bedroom} =2 {2 bedrooms} other {3 or more bedrooms}}'**
  String narrower_bedrooms(int count);

  /// No description provided for @with_bedrooms.
  ///
  /// In en, this message translates to:
  /// **'{heading}: {count, plural, =0 {studios} =1 {1 bedroom} =2 {2 bedrooms} other {3 or more bedrooms}}'**
  String with_bedrooms(String heading, int count);

  /// No description provided for @with_budget.
  ///
  /// In en, this message translates to:
  /// **'{heading}, up to {price}'**
  String with_budget(String heading, String price);

  /// No description provided for @narrower_searches.
  ///
  /// In en, this message translates to:
  /// **'More searches for {place}'**
  String narrower_searches(String place);

  /// No description provided for @widen_stops.
  ///
  /// In en, this message translates to:
  /// **'{stops, plural, one {Look within {stops} stop} other {Look within {stops} stops}}'**
  String widen_stops(int stops);

  /// No description provided for @save_search.
  ///
  /// In en, this message translates to:
  /// **'Save this search'**
  String get save_search;

  /// No description provided for @email_me.
  ///
  /// In en, this message translates to:
  /// **'Email me when a new home matches. I can stop this at any time.'**
  String get email_me;

  /// No description provided for @search_saved.
  ///
  /// In en, this message translates to:
  /// **'Search saved'**
  String get search_saved;

  /// No description provided for @see_saved_searches.
  ///
  /// In en, this message translates to:
  /// **'See your saved searches'**
  String get see_saved_searches;

  /// No description provided for @searches_full.
  ///
  /// In en, this message translates to:
  /// **'You have 30 saved searches. Remove one first.'**
  String get searches_full;

  /// No description provided for @save_failed.
  ///
  /// In en, this message translates to:
  /// **'The search was not saved. Try again in a minute.'**
  String get save_failed;

  /// No description provided for @compare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get compare;

  /// No description provided for @compare_full.
  ///
  /// In en, this message translates to:
  /// **'You can compare three homes at a time'**
  String get compare_full;

  /// No description provided for @compare_tray.
  ///
  /// In en, this message translates to:
  /// **'Homes to compare'**
  String get compare_tray;

  /// No description provided for @compare_homes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {Compare {count} home} other {Compare {count} homes}}'**
  String compare_homes(int count);

  /// No description provided for @compare_clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get compare_clear;

  /// No description provided for @compare_title.
  ///
  /// In en, this message translates to:
  /// **'Compare homes'**
  String get compare_title;

  /// No description provided for @compare_empty.
  ///
  /// In en, this message translates to:
  /// **'Tick Compare on up to three homes, and they appear here side by side.'**
  String get compare_empty;

  /// No description provided for @compare_price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get compare_price;

  /// No description provided for @compare_per_sqm.
  ///
  /// In en, this message translates to:
  /// **'Price per sqm'**
  String get compare_per_sqm;

  /// No description provided for @compare_station.
  ///
  /// In en, this message translates to:
  /// **'Nearest station'**
  String get compare_station;

  /// No description provided for @compare_best.
  ///
  /// In en, this message translates to:
  /// **'Lowest'**
  String get compare_best;

  /// No description provided for @compare_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove {home}'**
  String compare_remove(String home);

  /// No description provided for @compare_advance.
  ///
  /// In en, this message translates to:
  /// **'Advance rent'**
  String get compare_advance;

  /// No description provided for @compare_deposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get compare_deposit;

  /// No description provided for @loan_change.
  ///
  /// In en, this message translates to:
  /// **'Change the loan'**
  String get loan_change;

  /// No description provided for @place_away.
  ///
  /// In en, this message translates to:
  /// **'{place}, {metres} m'**
  String place_away(String place, int metres);

  /// No description provided for @something_wrong.
  ///
  /// In en, this message translates to:
  /// **'Something wrong with this page?'**
  String get something_wrong;

  /// No description provided for @commute_whole.
  ///
  /// In en, this message translates to:
  /// **'Show every line'**
  String get commute_whole;

  /// No description provided for @commute_closer.
  ///
  /// In en, this message translates to:
  /// **'Look closer'**
  String get commute_closer;

  /// No description provided for @train_lines.
  ///
  /// In en, this message translates to:
  /// **'Train lines'**
  String get train_lines;

  /// No description provided for @building_lead.
  ///
  /// In en, this message translates to:
  /// **'{where, select, station {{metres} m from} other {In}} {place}, {floors} floors, built in {year}'**
  String building_lead(String where, int metres, String place, int floors, String year);

  /// No description provided for @rent_range.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get rent_range;

  /// No description provided for @sale_range.
  ///
  /// In en, this message translates to:
  /// **'Sale price'**
  String get sale_range;

  /// No description provided for @price_range.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String price_range(String from, String to);

  /// No description provided for @none_to_rent.
  ///
  /// In en, this message translates to:
  /// **'None to rent now'**
  String get none_to_rent;

  /// No description provided for @none_for_sale.
  ///
  /// In en, this message translates to:
  /// **'None for sale now'**
  String get none_for_sale;

  /// No description provided for @lift_title.
  ///
  /// In en, this message translates to:
  /// **'Take the lift'**
  String get lift_title;

  /// No description provided for @lift_how.
  ///
  /// In en, this message translates to:
  /// **'Drag the lift, or use the arrow keys. Lit floors have a home available.'**
  String get lift_how;

  /// No description provided for @floor_homes.
  ///
  /// In en, this message translates to:
  /// **'Floor {floor}, {count, plural, =0 {no homes available} one {{count} home available} other {{count} homes available}}'**
  String floor_homes(int floor, int count);

  /// No description provided for @building_all_homes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No homes available now} one {{count} home available} other {All {count} homes available}}'**
  String building_all_homes(int count);

  /// No description provided for @building_empty.
  ///
  /// In en, this message translates to:
  /// **'Other buildings around {place} may have one.'**
  String building_empty(String place);

  /// No description provided for @homes_nearby.
  ///
  /// In en, this message translates to:
  /// **'See homes {where, select, station {near} other {in}} {place}'**
  String homes_nearby(String where, String place);

  /// No description provided for @to_buy.
  ///
  /// In en, this message translates to:
  /// **'to buy'**
  String get to_buy;

  /// No description provided for @floor_on_request.
  ///
  /// In en, this message translates to:
  /// **'Floor on request'**
  String get floor_on_request;

  /// No description provided for @lit_floors.
  ///
  /// In en, this message translates to:
  /// **'Floors with homes'**
  String get lit_floors;

  /// No description provided for @go_to_floor.
  ///
  /// In en, this message translates to:
  /// **'Go to floor {floor}'**
  String go_to_floor(int floor);

  /// No description provided for @projects_clear.
  ///
  /// In en, this message translates to:
  /// **'Clear the filters'**
  String get projects_clear;

  /// No description provided for @projects_empty_search.
  ///
  /// In en, this message translates to:
  /// **'No project in {city} fits these filters'**
  String projects_empty_search(String city);

  /// No description provided for @projects_elsewhere.
  ///
  /// In en, this message translates to:
  /// **'New projects in other cities'**
  String get projects_elsewhere;

  /// No description provided for @furnishing_value.
  ///
  /// In en, this message translates to:
  /// **'{value, select, furnished {Furnished} partly {Partly furnished} other {Unfurnished}}'**
  String furnishing_value(String value);

  /// No description provided for @quota_value.
  ///
  /// In en, this message translates to:
  /// **'{value, select, foreign {Foreign} other {Thai}}'**
  String quota_value(String value);

  /// No description provided for @facing_value.
  ///
  /// In en, this message translates to:
  /// **'{value, select, n {North} ne {North-east} e {East} se {South-east} s {South} sw {South-west} w {West} other {North-west}}'**
  String facing_value(String value);

  /// No description provided for @listing_gone.
  ///
  /// In en, this message translates to:
  /// **'{reason, select, rented {This home has been rented.} sold {This home has been sold.} other {The agent has not confirmed this home in the last 14 days.}}'**
  String listing_gone(String reason);

  /// No description provided for @listing_gone_short.
  ///
  /// In en, this message translates to:
  /// **'{reason, select, rented {Rented} sold {Sold} other {Not confirmed lately}}'**
  String listing_gone_short(String reason);

  /// No description provided for @facility.
  ///
  /// In en, this message translates to:
  /// **'{value, select, lift {Lift} pool {Pool} gym {Gym} parking {Parking} security {Security staff} shuttle {Free shuttle bus} other {Other}}'**
  String facility(String value);

  /// No description provided for @project_kind.
  ///
  /// In en, this message translates to:
  /// **'{value, select, condo {Condo} house {Houses} other {Townhouses}}'**
  String project_kind(String value);

  /// No description provided for @sign_in_problem.
  ///
  /// In en, this message translates to:
  /// **'{reason, select, email {Write an email address, like name@example.com.} robot {We could not check that you are a person. Wait a moment, then try again.} often {Too many tries in the last hour. Try again a little later.} wrong {That code is wrong or out of date. Check the latest email.} other {That did not work. The fault is ours. Try again in a minute.}}'**
  String sign_in_problem(String reason);

  /// No description provided for @country_name.
  ///
  /// In en, this message translates to:
  /// **'{code, select, mm {Myanmar} other {Thailand}}'**
  String country_name(String code);

  /// No description provided for @language_name.
  ///
  /// In en, this message translates to:
  /// **'{code, select, th {Thai} en {English} my {Burmese} zh {Chinese} ja {Japanese} other {Other}}'**
  String language_name(String code);

  /// No description provided for @zoom_in.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get zoom_in;

  /// No description provided for @zoom_out.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get zoom_out;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'my', 'th', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'my':
      return AppLocalizationsMy();
    case 'th':
      return AppLocalizationsTh();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
