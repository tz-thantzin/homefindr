// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get nav_rent => 'Rent';

  @override
  String get nav_buy => 'Buy';

  @override
  String get nav_projects => 'New projects';

  @override
  String get nav_contact => 'Contact';

  @override
  String get nav_saved => 'Saved homes';

  @override
  String get site_promise => 'If it\'s here, you can still have it.';

  @override
  String get site_rule =>
      'Agents confirm each home at least every 14 days. When they don\'t, it leaves search until they do.';

  @override
  String get site_sample => 'Design preview. Every home, building and price here is invented.';

  @override
  String get site_station_source => 'Station positions © OpenStreetMap contributors.';

  @override
  String get site_explore => 'Explore';

  @override
  String site_copyright(String brand) {
    return '© 2026 $brand. All rights reserved.';
  }

  @override
  String get site_language => 'Language';

  @override
  String site_change_city(String city) {
    return '$city. Change city';
  }

  @override
  String get failure_title => 'This page did not load';

  @override
  String get failure_advice => 'The fault is ours. Trying again often works.';

  @override
  String get failure_retry => 'Try again';

  @override
  String get not_found_title => 'There is no page at this address';

  @override
  String get not_found_advice => 'The link may be old or mistyped.';

  @override
  String get not_found_home => 'Go to the home page';

  @override
  String get a_month => 'a month';

  @override
  String listing_lead(int bedrooms, String size, String deal, String where, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      bedrooms,
      locale: localeName,
      other: '$bedrooms bedrooms',
      one: '$bedrooms bedroom',
      zero: 'Studio',
    );
    String _temp1 = intl.Intl.selectLogic(deal, {'rent': 'to rent', 'other': 'for sale'});
    String _temp2 = intl.Intl.selectLogic(where, {'station': 'near', 'other': 'in'});
    return '$_temp0, $size sqm $_temp1 $_temp2 $place';
  }

  @override
  String price_per_sqm(String price) {
    return '$price per sqm';
  }

  @override
  String deposit_months(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '$months month',
    );
    return 'Deposit, $_temp0';
  }

  @override
  String advance_months(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '$months month',
    );
    return 'Advance rent, $_temp0';
  }

  @override
  String get agent_fee => 'Agent fee';

  @override
  String get no_agent_fee => 'None';

  @override
  String get move_in_total => 'To move in';

  @override
  String get deposit_returns => 'The deposit comes back when you leave, less any damage.';

  @override
  String get booking_deposit => 'Deposit to reserve';

  @override
  String down_payment(int percent) {
    return 'Down payment, $percent%';
  }

  @override
  String down_payment_usual(int percent) {
    return 'Down payment, if $percent%';
  }

  @override
  String get full_price => 'Full price';

  @override
  String get monthly_loan => 'Each month, about';

  @override
  String monthly_loan_how(int years, String rate) {
    return 'With a loan over $years years at $rate%.';
  }

  @override
  String get ask_agent_short => 'Ask the agent';

  @override
  String terms_rent(int deposit, int advance) {
    String _temp0 = intl.Intl.pluralLogic(
      deposit,
      locale: localeName,
      other: '$deposit months deposit',
      one: '$deposit month deposit',
      zero: 'No deposit',
    );
    String _temp1 = intl.Intl.pluralLogic(
      advance,
      locale: localeName,
      other: '$advance months',
      one: '$advance month',
    );
    return '$_temp0, $_temp1 advance';
  }

  @override
  String terms_loan(int percent, String monthly) {
    return '$percent% down, about $monthly a month';
  }

  @override
  String get size => 'Size';

  @override
  String size_value(String size) {
    return '$size sqm';
  }

  @override
  String get bedrooms => 'Bedrooms';

  @override
  String bedrooms_value(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
      zero: 'Studio',
    );
    return '$_temp0';
  }

  @override
  String get bathrooms => 'Bathrooms';

  @override
  String get floor => 'Floor';

  @override
  String floor_value(int floor, int total) {
    return '$floor of $total';
  }

  @override
  String get floor_unknown => 'Ask the agent';

  @override
  String get furnishing => 'Furnishing';

  @override
  String get pets => 'Pets';

  @override
  String get pets_yes => 'Allowed';

  @override
  String get pets_no => 'Not allowed';

  @override
  String get built => 'Built';

  @override
  String get lease => 'Shortest lease';

  @override
  String lease_value(int months) {
    return '$months months';
  }

  @override
  String get quota => 'Ownership quota';

  @override
  String get facing => 'Main window faces';

  @override
  String get nearest_stations => 'Nearest stations';

  @override
  String get nearest_shopping_center => 'Nearest shopping center';

  @override
  String metres_value(int metres) {
    return '$metres m';
  }

  @override
  String get straight_line => 'Measured in a straight line. The walk is longer.';

  @override
  String get similar_homes => 'Similar homes nearby';

  @override
  String get chat_on_line => 'Chat on LINE';

  @override
  String get line_id => 'LINE ID';

  @override
  String get send_enquiry => 'Send enquiry';

  @override
  String bedrooms_short(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beds',
      one: '$count bed',
      zero: 'Studio',
    );
    return '$_temp0';
  }

  @override
  String bathrooms_short(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baths',
      one: '$count bath',
    );
    return '$_temp0';
  }

  @override
  String floor_short(int floor) {
    return 'Floor $floor';
  }

  @override
  String to_station(int metres, String station) {
    return '$metres m to $station';
  }

  @override
  String all_photos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'See all $count photos',
      one: 'See the photo',
    );
    return '$_temp0';
  }

  @override
  String get close_photos => 'Close photos';

  @override
  String photo_of(int number, int total) {
    return '$number of $total';
  }

  @override
  String get verified => 'Identity checked';

  @override
  String speaks(String languages) {
    return 'Speaks $languages';
  }

  @override
  String get in_building => 'In the building';

  @override
  String above_floors(int below, int above) {
    return '$below floors below, $above above';
  }

  @override
  String see_building(String building) {
    return 'See all homes in $building';
  }

  @override
  String get loan_title => 'What a loan would cost';

  @override
  String get loan_down => 'Down payment';

  @override
  String loan_down_value(int percent, String amount) {
    return '$percent% ($amount)';
  }

  @override
  String get loan_years => 'Loan length';

  @override
  String loan_years_value(int count) {
    return '$count years';
  }

  @override
  String get loan_rate => 'Interest rate';

  @override
  String loan_rate_value(String rate) {
    return '$rate% a year';
  }

  @override
  String get loan_borrowed => 'Borrowed';

  @override
  String get loan_interest => 'Total interest';

  @override
  String get loan_estimate =>
      'An estimate with a fixed rate. Your bank sets the real rate, fees and limits.';

  @override
  String confirmed_days(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Confirmed $days days ago',
      one: 'Confirmed yesterday',
      zero: 'Confirmed today',
    );
    return '$_temp0';
  }

  @override
  String get no_photo => 'No photo yet';

  @override
  String get next_photo => 'Next photo';

  @override
  String get previous_photo => 'Previous photo';

  @override
  String get independent_agent => 'Independent agent';

  @override
  String in_district(String district, String city) {
    return '$district, $city';
  }

  @override
  String get place => 'Where';

  @override
  String get no_place => 'Nothing matches. Try a district or station.';

  @override
  String get deal_rent => 'Rent';

  @override
  String get deal_sale => 'Buy';

  @override
  String get any => 'Any';

  @override
  String get budget => 'Budget';

  @override
  String up_to(String price) {
    return 'Up to $price';
  }

  @override
  String get any_price => 'Any price';

  @override
  String show_results(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count homes',
      one: 'Show $count home',
    );
    return '$_temp0';
  }

  @override
  String homes_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count homes, all confirmed available',
      one: '$count home, confirmed available',
      zero: 'No homes match',
    );
    return '$_temp0';
  }

  @override
  String anywhere(String city) {
    return 'Anywhere in $city';
  }

  @override
  String bedrooms_option(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '3 or more',
      two: '2 bedrooms',
      one: '1 bedroom',
      zero: 'Studio',
    );
    return '$_temp0';
  }

  @override
  String get sort_by => 'Sort by';

  @override
  String get sort_confirmed => 'Confirmed most recently';

  @override
  String get sort_price_low => 'Lowest price first';

  @override
  String get sort_price_high => 'Highest price first';

  @override
  String get sort_size => 'Largest first';

  @override
  String get empty_title => 'No homes match all of that';

  @override
  String get empty_advice => 'Nothing that fits every filter is confirmed here right now.';

  @override
  String get empty_action => 'Remove all other filters';

  @override
  String empty_under(String price) {
    return 'No homes up to $price here';
  }

  @override
  String empty_lowest(String price) {
    return 'The lowest price that matches the rest of your search is $price.';
  }

  @override
  String raise_budget(String price) {
    return 'Raise the budget to $price';
  }

  @override
  String get map_label => 'Map of matching homes';

  @override
  String pin_label(String building, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count homes',
      one: '$count home',
    );
    return '$building, $_temp0';
  }

  @override
  String get next_homes => 'Next 20 homes';

  @override
  String get show_list => 'List';

  @override
  String get show_map => 'Map';

  @override
  String search_heading(String deal, String where, int stops, String place, String city) {
    String _temp0 = intl.Intl.selectLogic(deal, {
      'rent': 'Homes to rent',
      'other': 'Homes for sale',
    });
    String _temp1 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: 'within $stops stops of',
      one: 'within $stops stop of',
      zero: 'near',
    );
    String _temp2 = intl.Intl.selectLogic(where, {
      'station': '$_temp1 $place',
      'line': 'on the $place',
      'mall': 'near $place',
      'anywhere': 'in $city',
      'other': 'in $place',
    });
    return '$_temp0 $_temp2';
  }

  @override
  String get place_example => 'District, station, mall or building';

  @override
  String get place_example_no_trains => 'District, mall or building';

  @override
  String get buildings => 'Buildings';

  @override
  String place_with_stops(String place, int stops) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: '$stops stops',
      one: '$stops stop',
    );
    return '$place, $_temp0';
  }

  @override
  String get budget_rent => 'Most you would pay a month';

  @override
  String get budget_sale => 'Most you would pay';

  @override
  String get more_filters => 'More filters';

  @override
  String get filters => 'Filters';

  @override
  String more_used(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in use',
      zero: 'None',
    );
    return '$_temp0';
  }

  @override
  String get show_nearby => 'Nothing fits yet. See what is close';

  @override
  String get close => 'Close';

  @override
  String get commute => 'How far you would ride';

  @override
  String stops_option(int stops) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: '$stops stops',
      one: '$stops stop',
      zero: 'At the station',
    );
    return '$_temp0';
  }

  @override
  String get clear_filters => 'Clear all filters';

  @override
  String remove_filter(String name) {
    return 'Remove filter: $name';
  }

  @override
  String get districts => 'Districts';

  @override
  String get shopping_centers => 'Shopping centers';

  @override
  String whole_line(String line) {
    return 'Whole $line';
  }

  @override
  String get updating => 'Updating…';

  @override
  String get extra_name_min_size => 'Size';

  @override
  String get extra_name_min_bathrooms => 'Bathrooms';

  @override
  String get extra_name_furnishing => 'Furnishing';

  @override
  String get extra_name_min_floor => 'Floor';

  @override
  String get extra_name_pets => 'Pets';

  @override
  String get extra_name_max_lease => 'Shortest lease';

  @override
  String get extra_name_quota => 'Ownership quota';

  @override
  String get extra_name_built_after => 'Building age';

  @override
  String get extra_name_max_metres => 'Distance to the station';

  @override
  String extra_min_size(String value) {
    return '$value sqm or more';
  }

  @override
  String extra_min_bathrooms(String value) {
    return '$value bathrooms or more';
  }

  @override
  String extra_furnishing(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'furnished': 'Furnished',
      'partly': 'Partly furnished',
      'other': 'Unfurnished',
    });
    return '$_temp0';
  }

  @override
  String extra_min_floor(String value) {
    return 'Floor $value or higher';
  }

  @override
  String get extra_pets => 'Pets allowed';

  @override
  String extra_max_lease(String value) {
    return 'From $value months';
  }

  @override
  String extra_quota(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'foreign': 'Foreign quota',
      'other': 'Thai quota',
    });
    return '$_temp0';
  }

  @override
  String extra_built_after(String value) {
    return 'Built in $value or later';
  }

  @override
  String extra_max_metres(String value) {
    return 'Up to $value m to the station';
  }

  @override
  String get save => 'Save';

  @override
  String get saved => 'Saved';

  @override
  String line_about(String home) {
    return 'LINE: ask about $home';
  }

  @override
  String home_headline(String city) {
    return 'Find a home in $city that is really available';
  }

  @override
  String get home_promise => 'Every home here was confirmed by its agent in the last 14 days.';

  @override
  String get next_home => 'Next home';

  @override
  String get latest => 'Just confirmed';

  @override
  String get commute_title => 'How far will you ride?';

  @override
  String get commute_how =>
      'Choose the station you travel to every day. We count the homes within reach.';

  @override
  String get commute_from => 'Your station';

  @override
  String get commute_ride => 'Longest ride';

  @override
  String commute_stops(int stops) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: '$stops stops',
      one: '$stops stop',
      zero: 'walk from the station',
    );
    return '$_temp0';
  }

  @override
  String homes_to_rent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'homes to rent',
      one: 'home to rent',
    );
    return '$_temp0';
  }

  @override
  String homes_to_buy(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'homes for sale',
      one: 'home for sale',
    );
    return '$_temp0';
  }

  @override
  String get commute_show => 'Show these homes';

  @override
  String get busiest_buildings => 'Buildings with the most homes';

  @override
  String building_place(int floors, String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': 'near', 'other': 'in'});
    return '$floors floors, $_temp0 $place';
  }

  @override
  String homes_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count homes',
      one: '$count home',
    );
    return '$_temp0';
  }

  @override
  String building_from(String price) {
    return 'Rent from $price';
  }

  @override
  String see_all_homes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'See all $count homes',
      one: 'See $count home',
    );
    return '$_temp0';
  }

  @override
  String get popular_stations => 'Popular stations';

  @override
  String get popular_districts => 'Popular districts';

  @override
  String get browse_districts => 'Browse by district';

  @override
  String from_price(String price) {
    return 'From $price';
  }

  @override
  String get popular_searches => 'Popular searches';

  @override
  String get by_station => 'By station';

  @override
  String get by_budget => 'By budget';

  @override
  String get by_bedrooms => 'By bedrooms';

  @override
  String get by_district => 'By district';

  @override
  String get facilities => 'Facilities';

  @override
  String projects_title(String city) {
    return 'New projects in $city';
  }

  @override
  String get projects_how =>
      'New condos and houses, sold by their developers. Our team confirms each project at least every 30 days.';

  @override
  String project_from(String price) {
    return 'From $price';
  }

  @override
  String get project_ready => 'Ready to move in';

  @override
  String project_ready_in(String month) {
    return 'Ready in $month';
  }

  @override
  String get project_still_built => 'Still being built';

  @override
  String get project_type => 'Type';

  @override
  String get project_ready_name => 'Ready';

  @override
  String projects_empty(String city) {
    return 'No new projects in $city right now';
  }

  @override
  String see_all_projects(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'See all $count projects',
      one: 'See $count project',
    );
    return '$_temp0';
  }

  @override
  String project_lead(String kind, String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': 'near', 'other': 'in'});
    return '$kind $_temp0 $place';
  }

  @override
  String project_confirmed(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Confirmed on sale $days days ago',
      one: 'Confirmed on sale yesterday',
      zero: 'Confirmed on sale today',
    );
    return '$_temp0';
  }

  @override
  String get project_developer => 'Developer';

  @override
  String project_bedrooms_same(int fewest) {
    String _temp0 = intl.Intl.pluralLogic(
      fewest,
      locale: localeName,
      other: '$fewest bedrooms',
      one: '$fewest bedroom',
      zero: 'Studio',
    );
    return '$_temp0';
  }

  @override
  String project_bedrooms_range(int fewest, int most) {
    String _temp0 = intl.Intl.pluralLogic(
      fewest,
      locale: localeName,
      other: '$fewest',
      zero: 'Studio',
    );
    String _temp1 = intl.Intl.pluralLogic(
      most,
      locale: localeName,
      other: '$most bedrooms',
      one: '$most bedroom',
    );
    return '$_temp0 to $_temp1';
  }

  @override
  String project_size_range(String from, String to) {
    return '$from to $to sqm';
  }

  @override
  String get project_homes => 'Homes in the project';

  @override
  String get project_floors => 'Floors';

  @override
  String get project_district => 'District';

  @override
  String get project_foreigners => 'Foreign buyers';

  @override
  String get project_foreigners_yes => 'Can buy here';

  @override
  String get project_about => 'About the project';

  @override
  String get project_plan => 'How you pay';

  @override
  String get project_plan_how =>
      'For the cheapest home. The booking fee is usually part of the price. The developer sets the final terms.';

  @override
  String get project_booking => 'Booking fee';

  @override
  String project_down(int percent) {
    return 'Down payment, $percent%';
  }

  @override
  String project_rest(int percent) {
    return 'When you move in, $percent%';
  }

  @override
  String get project_rest_how => 'From your savings or with a loan from a bank.';

  @override
  String project_later(int percent) {
    return 'After moving in, $percent%';
  }

  @override
  String project_later_free(int months, String amount) {
    return 'To the developer over $months months, about $amount a month without interest.';
  }

  @override
  String project_later_rate(int months, String rate) {
    return 'To the developer over $months months, with $rate% interest a year.';
  }

  @override
  String project_later_open(int months) {
    return 'To the developer over $months months. Ask us about the interest.';
  }

  @override
  String get project_ask => 'Ask about this project';

  @override
  String project_others(String city) {
    return 'More new projects in $city';
  }

  @override
  String get nav_account => 'Account';

  @override
  String get nav_compare => 'Compare homes';

  @override
  String get nav_agents => 'For agents';

  @override
  String site_powered_by(String name) {
    return 'Powered by $name';
  }

  @override
  String get site_policies => 'Please read:';

  @override
  String get site_notice => 'Notice';

  @override
  String page_changed(String date) {
    return 'Last changed: $date';
  }

  @override
  String get page_draft => 'First version. A lawyer has not checked this page yet.';

  @override
  String get account_title => 'Your account';

  @override
  String signed_in_as(String email) {
    return 'Signed in as $email';
  }

  @override
  String get sign_in_title => 'Sign in';

  @override
  String get sign_in_how =>
      'Save homes and searches. We email you a code, so there is no password.';

  @override
  String get account_email => 'Email';

  @override
  String get send_code => 'Email me a code';

  @override
  String get sending_code => 'Sending…';

  @override
  String get account_privacy =>
      'We keep your email address, what you save and the messages you send. You can download or delete all of it.';

  @override
  String code_sent(String email) {
    return 'We sent a code to $email. It works for one hour.';
  }

  @override
  String get sign_in_code => 'Six-digit code';

  @override
  String get sign_in => 'Sign in';

  @override
  String get signing_in => 'Signing in…';

  @override
  String get other_email => 'Use another email address';

  @override
  String get sign_out => 'Sign out';

  @override
  String get saved_homes_empty => 'Press the heart on a home to keep it here.';

  @override
  String saved_homes_hidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved homes are hidden until their agents confirm them again.',
      one: '$count saved home is hidden until its agent confirms it again.',
    );
    return '$_temp0';
  }

  @override
  String get find_homes => 'Find homes';

  @override
  String get saved_searches => 'Saved searches';

  @override
  String get saved_searches_empty =>
      'Save a search to come back to it, or to hear about new homes.';

  @override
  String get email_new_homes => 'Email me new homes';

  @override
  String get remove => 'Remove';

  @override
  String remove_named(String name) {
    return 'Remove: $name';
  }

  @override
  String get sent_enquiries => 'Messages you sent';

  @override
  String get sent_enquiries_empty => 'Messages you send to agents while signed in appear here.';

  @override
  String get home_hidden => 'A home that is not shown now';

  @override
  String get account_data => 'Your data';

  @override
  String get account_data_how => 'Download everything we keep about you, or delete it all.';

  @override
  String get download_data => 'Download my data';

  @override
  String get delete_account => 'Delete my account';

  @override
  String narrower_bedrooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '3 or more bedrooms',
      two: '2 bedrooms',
      one: '1 bedroom',
      zero: 'Studio',
    );
    return '$_temp0';
  }

  @override
  String with_bedrooms(String heading, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '3 or more bedrooms',
      two: '2 bedrooms',
      one: '1 bedroom',
      zero: 'studios',
    );
    return '$heading: $_temp0';
  }

  @override
  String with_budget(String heading, String price) {
    return '$heading, up to $price';
  }

  @override
  String narrower_searches(String place) {
    return 'More searches for $place';
  }

  @override
  String widen_stops(int stops) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: 'Look within $stops stops',
      one: 'Look within $stops stop',
    );
    return '$_temp0';
  }

  @override
  String get save_search => 'Save this search';

  @override
  String get email_me => 'Email me when a new home matches. I can stop this at any time.';

  @override
  String get search_saved => 'Search saved';

  @override
  String get see_saved_searches => 'See your saved searches';

  @override
  String get searches_full => 'You have 30 saved searches. Remove one first.';

  @override
  String get save_failed => 'The search was not saved. Try again in a minute.';

  @override
  String get compare => 'Compare';

  @override
  String get compare_full => 'You can compare three homes at a time';

  @override
  String get compare_tray => 'Homes to compare';

  @override
  String compare_homes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Compare $count homes',
      one: 'Compare $count home',
    );
    return '$_temp0';
  }

  @override
  String get compare_clear => 'Clear';

  @override
  String get compare_title => 'Compare homes';

  @override
  String get compare_empty =>
      'Tick Compare on up to three homes, and they appear here side by side.';

  @override
  String get compare_price => 'Price';

  @override
  String get compare_per_sqm => 'Price per sqm';

  @override
  String get compare_station => 'Nearest station';

  @override
  String get compare_best => 'Lowest';

  @override
  String compare_remove(String home) {
    return 'Remove $home';
  }

  @override
  String get compare_advance => 'Advance rent';

  @override
  String get compare_deposit => 'Deposit';

  @override
  String get loan_change => 'Change the loan';

  @override
  String place_away(String place, int metres) {
    return '$place, $metres m';
  }

  @override
  String get something_wrong => 'Something wrong with this page?';

  @override
  String get commute_whole => 'Show every line';

  @override
  String get commute_closer => 'Look closer';

  @override
  String get train_lines => 'Train lines';

  @override
  String building_lead(String where, int metres, String place, int floors, String year) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': '$metres m from', 'other': 'In'});
    return '$_temp0 $place, $floors floors, built in $year';
  }

  @override
  String get rent_range => 'Rent';

  @override
  String get sale_range => 'Sale price';

  @override
  String price_range(String from, String to) {
    return '$from to $to';
  }

  @override
  String get none_to_rent => 'None to rent now';

  @override
  String get none_for_sale => 'None for sale now';

  @override
  String get lift_title => 'Take the lift';

  @override
  String get lift_how => 'Drag the lift, or use the arrow keys. Lit floors have a home available.';

  @override
  String floor_homes(int floor, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count homes available',
      one: '$count home available',
      zero: 'no homes available',
    );
    return 'Floor $floor, $_temp0';
  }

  @override
  String building_all_homes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $count homes available',
      one: '$count home available',
      zero: 'No homes available now',
    );
    return '$_temp0';
  }

  @override
  String building_empty(String place) {
    return 'Other buildings around $place may have one.';
  }

  @override
  String homes_nearby(String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': 'near', 'other': 'in'});
    return 'See homes $_temp0 $place';
  }

  @override
  String get to_buy => 'to buy';

  @override
  String get floor_on_request => 'Floor on request';

  @override
  String get lit_floors => 'Floors with homes';

  @override
  String go_to_floor(int floor) {
    return 'Go to floor $floor';
  }

  @override
  String get projects_clear => 'Clear the filters';

  @override
  String projects_empty_search(String city) {
    return 'No project in $city fits these filters';
  }

  @override
  String get projects_elsewhere => 'New projects in other cities';

  @override
  String furnishing_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'furnished': 'Furnished',
      'partly': 'Partly furnished',
      'other': 'Unfurnished',
    });
    return '$_temp0';
  }

  @override
  String quota_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {'foreign': 'Foreign', 'other': 'Thai'});
    return '$_temp0';
  }

  @override
  String facing_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'n': 'North',
      'ne': 'North-east',
      'e': 'East',
      'se': 'South-east',
      's': 'South',
      'sw': 'South-west',
      'w': 'West',
      'other': 'North-west',
    });
    return '$_temp0';
  }

  @override
  String listing_gone(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'rented': 'This home has been rented.',
      'sold': 'This home has been sold.',
      'other': 'The agent has not confirmed this home in the last 14 days.',
    });
    return '$_temp0';
  }

  @override
  String listing_gone_short(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'rented': 'Rented',
      'sold': 'Sold',
      'other': 'Not confirmed lately',
    });
    return '$_temp0';
  }

  @override
  String facility(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'lift': 'Lift',
      'pool': 'Pool',
      'gym': 'Gym',
      'parking': 'Parking',
      'security': 'Security staff',
      'shuttle': 'Free shuttle bus',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String project_kind(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'condo': 'Condo',
      'house': 'Houses',
      'other': 'Townhouses',
    });
    return '$_temp0';
  }

  @override
  String sign_in_problem(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'email': 'Write an email address, like name@example.com.',
      'robot': 'We could not check that you are a person. Wait a moment, then try again.',
      'often': 'Too many tries in the last hour. Try again a little later.',
      'wrong': 'That code is wrong or out of date. Check the latest email.',
      'other': 'That did not work. The fault is ours. Try again in a minute.',
    });
    return '$_temp0';
  }

  @override
  String country_name(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {'mm': 'Myanmar', 'other': 'Thailand'});
    return '$_temp0';
  }

  @override
  String language_name(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'th': 'Thai',
      'en': 'English',
      'my': 'Burmese',
      'zh': 'Chinese',
      'ja': 'Japanese',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String get zoom_in => 'Zoom in';

  @override
  String get zoom_out => 'Zoom out';
}
