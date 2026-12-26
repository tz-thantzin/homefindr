// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Burmese (`my`).
class AppLocalizationsMy extends AppLocalizations {
  AppLocalizationsMy([String locale = 'my']) : super(locale);

  @override
  String get nav_rent => 'ငှားရန်';

  @override
  String get nav_buy => 'ဝယ်ရန်';

  @override
  String get nav_projects => 'ပရောဂျက်အသစ်များ';

  @override
  String get nav_contact => 'ဆက်သွယ်ရန်';

  @override
  String get nav_saved => 'သိမ်းထားသော အခန်းများ';

  @override
  String get site_promise => 'ဒီမှာတွေ့ရင် အခန်းအားသေးတယ်။';

  @override
  String get site_rule =>
      'အကျိုးဆောင်များက အခန်းတိုင်းကို အနည်းဆုံး 14 ရက်တစ်ကြိမ် အတည်ပြုရသည်။ အတည်မပြုပါက ပြန်အတည်ပြုသည့်အထိ ရှာဖွေမှုတွင် မပေါ်ပါ။';

  @override
  String get site_sample =>
      'ဒီဇိုင်းနမူနာသာ ဖြစ်သည်။ အခန်း၊ အဆောက်အအုံနှင့် ဈေးနှုန်းအားလုံးသည် စိတ်ကူးသက်သက် ဖြစ်သည်။';

  @override
  String get site_station_source => 'ဘူတာတည်နေရာ © OpenStreetMap contributors';

  @override
  String get site_explore => 'ရှာဖွေရန်';

  @override
  String site_copyright(String brand) {
    return '© 2026 $brand. All rights reserved.';
  }

  @override
  String get site_language => 'ဘာသာစကား';

  @override
  String site_change_city(String city) {
    return '$city။ မြို့ပြောင်းရန်';
  }

  @override
  String get failure_title => 'ဤစာမျက်နှာ မပွင့်ပါ';

  @override
  String get failure_advice => 'ကျွန်ုပ်တို့ဘက်မှ ချို့ယွင်းချက်ဖြစ်သည်။ ထပ်ကြိုးစားလျှင် ရတတ်သည်။';

  @override
  String get failure_retry => 'ထပ်ကြိုးစားမည်';

  @override
  String get not_found_title => 'ဤစာမျက်နှာကို ရှာမတွေ့ပါ';

  @override
  String get not_found_advice => 'လင့်ခ် ဟောင်းနေခြင်း သို့မဟုတ် စာရိုက်မှားခြင်း ဖြစ်နိုင်သည်။';

  @override
  String get not_found_home => 'ပင်မစာမျက်နှာသို့';

  @override
  String get a_month => 'တစ်လ';

  @override
  String listing_lead(int bedrooms, String size, String deal, String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': ' အနီး', 'other': ''});
    String _temp1 = intl.Intl.pluralLogic(
      bedrooms,
      locale: localeName,
      other: 'အိပ်ခန်း $bedrooms ခန်း',
      zero: 'စတူဒီယို',
    );
    String _temp2 = intl.Intl.selectLogic(deal, {'rent': 'ငှားရန်', 'other': 'ရောင်းရန်'});
    return '$place$_temp0၊ $_temp1၊ $size m²၊ $_temp2';
  }

  @override
  String price_per_sqm(String price) {
    return '1 m² လျှင် $price';
  }

  @override
  String deposit_months(int months) {
    return 'စပေါ်ငွေ $months လစာ';
  }

  @override
  String advance_months(int months) {
    return 'ကြိုတင်ငှားခ $months လစာ';
  }

  @override
  String get agent_fee => 'အကျိုးဆောင်ခ';

  @override
  String get no_agent_fee => 'မရှိ';

  @override
  String get move_in_total => 'ဝင်နေချိန် စုစုပေါင်း';

  @override
  String get deposit_returns => 'ပျက်စီးမှုရှိက နုတ်ပြီး စပေါ်ငွေကို ပြန်ထွက်ချိန်တွင် ပြန်ရမည်။';

  @override
  String get booking_deposit => 'စရန်ငွေ';

  @override
  String down_payment(int percent) {
    return 'ပထမပေးငွေ $percent%';
  }

  @override
  String down_payment_usual(int percent) {
    return 'ပထမပေးငွေ $percent% ဆိုလျှင်';
  }

  @override
  String get full_price => 'ဈေးနှုန်း အပြည့်';

  @override
  String get monthly_loan => 'လစဉ် ခန့်မှန်းခြေ';

  @override
  String monthly_loan_how(int years, String rate) {
    return 'အတိုးနှုန်း $rate% ဖြင့် $years နှစ် ချေးလျှင်။';
  }

  @override
  String get ask_agent_short => 'အကျိုးဆောင်ကို မေးပါ';

  @override
  String terms_rent(int deposit, int advance) {
    String _temp0 = intl.Intl.pluralLogic(
      deposit,
      locale: localeName,
      other: 'စပေါ်ငွေ $deposit လ',
      zero: 'စပေါ်ငွေ မလို',
    );
    return '$_temp0၊ ကြိုတင်ငှားခ $advance လ';
  }

  @override
  String terms_loan(int percent, String monthly) {
    return 'ပထမပေးငွေ $percent%၊ တစ်လ $monthly ခန့်';
  }

  @override
  String get size => 'အကျယ်';

  @override
  String size_value(String size) {
    return '$size m²';
  }

  @override
  String get bedrooms => 'အိပ်ခန်း';

  @override
  String bedrooms_value(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
      zero: 'စတူဒီယို',
    );
    return '$_temp0';
  }

  @override
  String get bathrooms => 'ရေချိုးခန်း';

  @override
  String get floor => 'အထပ်';

  @override
  String floor_value(int floor, int total) {
    return '$total ထပ်အနက် $floor ထပ်';
  }

  @override
  String get floor_unknown => 'အကျိုးဆောင်ကို မေးပါ';

  @override
  String get furnishing => 'ပရိဘောဂ';

  @override
  String get pets => 'အိမ်မွေးတိရစ္ဆာန်';

  @override
  String get pets_yes => 'ခွင့်ပြုသည်';

  @override
  String get pets_no => 'ခွင့်မပြုပါ';

  @override
  String get built => 'ဆောက်ပြီးသည့်နှစ်';

  @override
  String get lease => 'အနည်းဆုံး စာချုပ်';

  @override
  String lease_value(int months) {
    return '$months လ';
  }

  @override
  String get quota => 'ပိုင်ဆိုင်ခွင့် ခွဲတမ်း';

  @override
  String get facing => 'အဓိကပြတင်းပေါက် မျက်နှာမူရာ';

  @override
  String get nearest_stations => 'အနီးဆုံး ဘူတာများ';

  @override
  String get nearest_shopping_center => 'အနီးဆုံး ဈေးဝယ်စင်တာ';

  @override
  String metres_value(int metres) {
    return '$metres မီတာ';
  }

  @override
  String get straight_line => 'မျဉ်းဖြောင့်အတိုင်း တိုင်းထားသည်။ လမ်းလျှောက်ရလျှင် ပိုဝေးသည်။';

  @override
  String get similar_homes => 'အနီးရှိ ဆင်တူအခန်းများ';

  @override
  String get chat_on_line => 'LINE ဖြင့် ဆက်သွယ်မည်';

  @override
  String get line_id => 'LINE ID';

  @override
  String get send_enquiry => 'စုံစမ်းမည်';

  @override
  String bedrooms_short(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'အိပ်ခန်း $count',
      zero: 'စတူဒီယို',
    );
    return '$_temp0';
  }

  @override
  String bathrooms_short(int count) {
    return 'ရေချိုးခန်း $count';
  }

  @override
  String floor_short(int floor) {
    return '$floor ထပ်';
  }

  @override
  String to_station(int metres, String station) {
    return '$station သို့ $metres မီတာ';
  }

  @override
  String all_photos(int count) {
    return 'ဓာတ်ပုံ $count ပုံ ကြည့်မည်';
  }

  @override
  String get close_photos => 'ဓာတ်ပုံများ ပိတ်မည်';

  @override
  String photo_of(int number, int total) {
    return '$total ပုံအနက် $number';
  }

  @override
  String get verified => 'မည်သူမည်ဝါ စစ်ဆေးပြီး';

  @override
  String speaks(String languages) {
    return 'ပြောနိုင်သော ဘာသာစကား $languages';
  }

  @override
  String get in_building => 'အဆောက်အအုံထဲတွင်';

  @override
  String above_floors(int below, int above) {
    return 'အောက်တွင် $below ထပ်၊ အပေါ်တွင် $above ထပ်';
  }

  @override
  String see_building(String building) {
    return '$building ရှိ အခန်းအားလုံး ကြည့်မည်';
  }

  @override
  String get loan_title => 'ချေးငွေဖြင့် ဝယ်လျှင် ကုန်ကျမည့်ငွေ';

  @override
  String get loan_down => 'ပထမပေးငွေ';

  @override
  String loan_down_value(int percent, String amount) {
    return '$percent% ($amount)';
  }

  @override
  String get loan_years => 'ချေးငွေကာလ';

  @override
  String loan_years_value(int count) {
    return '$count နှစ်';
  }

  @override
  String get loan_rate => 'အတိုးနှုန်း';

  @override
  String loan_rate_value(String rate) {
    return 'တစ်နှစ် $rate%';
  }

  @override
  String get loan_borrowed => 'ချေးငွေပမာဏ';

  @override
  String get loan_interest => 'စုစုပေါင်း အတိုး';

  @override
  String get loan_estimate =>
      'ပုံသေအတိုးနှုန်းဖြင့် ခန့်မှန်းချက်ဖြစ်သည်။ တကယ့်အတိုးနှုန်း၊ ဝန်ဆောင်ခနှင့် ကန့်သတ်ချက်ကို ဘဏ်က သတ်မှတ်သည်။';

  @override
  String confirmed_days(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ရက်က အတည်ပြုပြီး',
      one: 'မနေ့က အတည်ပြုပြီး',
      zero: 'ယနေ့ အတည်ပြုပြီး',
    );
    return '$_temp0';
  }

  @override
  String get no_photo => 'ဓာတ်ပုံ မရှိသေးပါ';

  @override
  String get next_photo => 'နောက်ဓာတ်ပုံ';

  @override
  String get previous_photo => 'ရှေ့ဓာတ်ပုံ';

  @override
  String get independent_agent => 'သီးခြား အကျိုးဆောင်';

  @override
  String in_district(String district, String city) {
    return '$city၊ $district';
  }

  @override
  String get place => 'နေရာ';

  @override
  String get no_place => 'ရှာမတွေ့ပါ။ မြို့နယ် သို့မဟုတ် ဘူတာအမည်ဖြင့် ရှာကြည့်ပါ။';

  @override
  String get deal_rent => 'ငှားရန်';

  @override
  String get deal_sale => 'ဝယ်ရန်';

  @override
  String get any => 'အားလုံး';

  @override
  String get budget => 'ဘတ်ဂျက်';

  @override
  String up_to(String price) {
    return '$price အထိ';
  }

  @override
  String get any_price => 'ဈေးအားလုံး';

  @override
  String show_results(int count) {
    return '$count ခန်း ပြပါ';
  }

  @override
  String homes_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ခန်း၊ အားလုံး အခန်းအားကြောင်း အတည်ပြုပြီး',
      zero: 'ကိုက်ညီသော အခန်း မရှိပါ',
    );
    return '$_temp0';
  }

  @override
  String anywhere(String city) {
    return '$city တစ်မြို့လုံး';
  }

  @override
  String bedrooms_option(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '3 ခန်းနှင့်အထက်',
      two: 'အိပ်ခန်း 2',
      one: 'အိပ်ခန်း 1',
      zero: 'စတူဒီယို',
    );
    return '$_temp0';
  }

  @override
  String get sort_by => 'စီရန်';

  @override
  String get sort_confirmed => 'အတည်ပြုချိန် နောက်ဆုံး';

  @override
  String get sort_price_low => 'ဈေးသက်သာသည်မှ';

  @override
  String get sort_price_high => 'ဈေးကြီးသည်မှ';

  @override
  String get sort_size => 'ကျယ်သည်မှ';

  @override
  String get empty_title => 'အားလုံးနှင့် ကိုက်ညီသော အခန်း မရှိပါ';

  @override
  String get empty_advice =>
      'စစ်ထုတ်ချက်အားလုံးနှင့် ကိုက်ညီပြီး အတည်ပြုထားသော အခန်း လောလောဆယ် မရှိပါ။';

  @override
  String get empty_action => 'အခြား စစ်ထုတ်ချက်အားလုံး ဖယ်မည်';

  @override
  String empty_under(String price) {
    return '$price အထိ အခန်း ဒီမှာ မရှိပါ';
  }

  @override
  String empty_lowest(String price) {
    return 'ကျန်ရှာဖွေမှုနှင့် ကိုက်ညီသော အနည်းဆုံးဈေးမှာ $price ဖြစ်သည်။';
  }

  @override
  String raise_budget(String price) {
    return 'ဘတ်ဂျက်ကို $price သို့ တိုးမည်';
  }

  @override
  String get map_label => 'ကိုက်ညီသော အခန်းများ မြေပုံ';

  @override
  String pin_label(String building, int count) {
    return '$building၊ $count ခန်း';
  }

  @override
  String get next_homes => 'နောက် 20 ခန်း';

  @override
  String get show_list => 'စာရင်း';

  @override
  String get show_map => 'မြေပုံ';

  @override
  String search_heading(String deal, String where, int stops, String place, String city) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: '$place မှ $stops ဘူတာအတွင်း',
      zero: '$place အနီး',
    );
    String _temp1 = intl.Intl.selectLogic(where, {
      'station': '$_temp0',
      'line': '$place တစ်လျှောက်',
      'mall': '$place အနီး',
      'anywhere': '$city ရှိ',
      'other': '$place ရှိ',
    });
    String _temp2 = intl.Intl.selectLogic(deal, {
      'rent': 'ငှားရန် အခန်းများ',
      'other': 'ရောင်းရန် အခန်းများ',
    });
    return '$_temp1 $_temp2';
  }

  @override
  String get place_example => 'မြို့နယ်၊ ဘူတာ၊ ဈေးဝယ်စင်တာ၊ အဆောက်အအုံ';

  @override
  String get place_example_no_trains => 'မြို့နယ်၊ ဈေးဝယ်စင်တာ သို့မဟုတ် အဆောက်အအုံ';

  @override
  String get buildings => 'အဆောက်အအုံများ';

  @override
  String place_with_stops(String place, int stops) {
    return '$place၊ $stops ဘူတာ';
  }

  @override
  String get budget_rent => 'တစ်လ အများဆုံး ပေးနိုင်သည့်ငွေ';

  @override
  String get budget_sale => 'အများဆုံး ပေးနိုင်သည့်ငွေ';

  @override
  String get more_filters => 'အခြား';

  @override
  String get filters => 'စစ်ထုတ်';

  @override
  String more_used(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ခု သုံးထား',
      zero: 'မရှိ',
    );
    return '$_temp0';
  }

  @override
  String get show_nearby => 'ကိုက်ညီတာ မရှိသေး။ နီးစပ်တာ ကြည့်မည်';

  @override
  String get close => 'ပိတ်မည်';

  @override
  String get commute => 'ရထားစီးမည့် အကွာအဝေး';

  @override
  String stops_option(int stops) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: '$stops ဘူတာ',
      zero: 'ဘူတာအနီး',
    );
    return '$_temp0';
  }

  @override
  String get clear_filters => 'စစ်ထုတ်ချက်အားလုံး ရှင်းမည်';

  @override
  String remove_filter(String name) {
    return 'စစ်ထုတ်ချက် ဖယ်မည်: $name';
  }

  @override
  String get districts => 'မြို့နယ်များ';

  @override
  String get shopping_centers => 'ဈေးဝယ်စင်တာများ';

  @override
  String whole_line(String line) {
    return '$line တစ်လိုင်းလုံး';
  }

  @override
  String get updating => 'ပြင်ဆင်နေသည်…';

  @override
  String get extra_name_min_size => 'အကျယ်';

  @override
  String get extra_name_min_bathrooms => 'ရေချိုးခန်း';

  @override
  String get extra_name_furnishing => 'ပရိဘောဂ';

  @override
  String get extra_name_min_floor => 'အထပ်';

  @override
  String get extra_name_pets => 'အိမ်မွေးတိရစ္ဆာန်';

  @override
  String get extra_name_max_lease => 'အနည်းဆုံး စာချုပ်';

  @override
  String get extra_name_quota => 'ပိုင်ဆိုင်ခွင့် ခွဲတမ်း';

  @override
  String get extra_name_built_after => 'အဆောက်အအုံ သက်တမ်း';

  @override
  String get extra_name_max_metres => 'ဘူတာ အကွာအဝေး';

  @override
  String extra_min_size(String value) {
    return '$value m² နှင့်အထက်';
  }

  @override
  String extra_min_bathrooms(String value) {
    return 'ရေချိုးခန်း $value ခန်းနှင့်အထက်';
  }

  @override
  String extra_furnishing(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'furnished': 'ပရိဘောဂ အပြည့်အစုံပါ',
      'partly': 'ပရိဘောဂ တစ်စိတ်တစ်ပိုင်းပါ',
      'other': 'ပရိဘောဂ မပါ',
    });
    return '$_temp0';
  }

  @override
  String extra_min_floor(String value) {
    return '$value ထပ်နှင့်အထက်';
  }

  @override
  String get extra_pets => 'တိရစ္ဆာန် ခွင့်ပြုသည်';

  @override
  String extra_max_lease(String value) {
    return '$value လမှ';
  }

  @override
  String extra_quota(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'foreign': 'နိုင်ငံခြားသား ခွဲတမ်း',
      'other': 'ထိုင်း ခွဲတမ်း',
    });
    return '$_temp0';
  }

  @override
  String extra_built_after(String value) {
    return '$value နှင့် နောက်ပိုင်း ဆောက်';
  }

  @override
  String extra_max_metres(String value) {
    return 'ဘူတာသို့ $value မီတာအတွင်း';
  }

  @override
  String get save => 'သိမ်းမည်';

  @override
  String get saved => 'သိမ်းပြီး';

  @override
  String line_about(String home) {
    return 'LINE - $home အကြောင်း မေးမည်';
  }

  @override
  String home_headline(String city) {
    return '$city မှာ တကယ်အားတဲ့ အခန်းကို ရှာပါ';
  }

  @override
  String get home_promise =>
      'ဒီမှာရှိသော အခန်းတိုင်းကို လွန်ခဲ့သော 14 ရက်အတွင်း အကျိုးဆောင်က အတည်ပြုထားသည်။';

  @override
  String get next_home => 'နောက်အခန်း';

  @override
  String get latest => 'ခုတင် အတည်ပြုထားသည်များ';

  @override
  String get commute_title => 'ဘယ်လောက်အဝေးထိ စီးမလဲ။';

  @override
  String get commute_how =>
      'နေ့စဉ်သွားသော ဘူတာကို ရွေးပါ။ ရောက်နိုင်သော အခန်းများကို ရေတွက်ပေးမည်။';

  @override
  String get commute_from => 'သင့်ဘူတာ';

  @override
  String get commute_ride => 'အဝေးဆုံး ခရီး';

  @override
  String commute_stops(int stops) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: '$stops ဘူတာ',
      zero: 'ဘူတာမှ လမ်းလျှောက်',
    );
    return '$_temp0';
  }

  @override
  String homes_to_rent(int count) {
    return 'ခန်း ငှားရန်';
  }

  @override
  String homes_to_buy(int count) {
    return 'ခန်း ရောင်းရန်';
  }

  @override
  String get commute_show => 'ဤအခန်းများ ပြပါ';

  @override
  String get busiest_buildings => 'အခန်းအများဆုံး အဆောက်အအုံများ';

  @override
  String building_place(int floors, String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': ' အနီး', 'other': ''});
    return '$floors ထပ်၊ $place$_temp0';
  }

  @override
  String homes_count(int count) {
    return '$count ခန်း';
  }

  @override
  String building_from(String price) {
    return 'ငှားခ $price မှ';
  }

  @override
  String see_all_homes(int count) {
    return '$count ခန်းလုံး ကြည့်မည်';
  }

  @override
  String get popular_stations => 'လူကြိုက်များသော ဘူတာများ';

  @override
  String get popular_districts => 'လူကြိုက်များသော မြို့နယ်များ';

  @override
  String get browse_districts => 'မြို့နယ်အလိုက် ကြည့်မည်';

  @override
  String from_price(String price) {
    return '$price မှ';
  }

  @override
  String get popular_searches => 'လူရှာများသည်များ';

  @override
  String get by_station => 'ဘူတာအလိုက်';

  @override
  String get by_budget => 'ဘတ်ဂျက်အလိုက်';

  @override
  String get by_bedrooms => 'အိပ်ခန်းအလိုက်';

  @override
  String get by_district => 'မြို့နယ်အလိုက်';

  @override
  String get facilities => 'အဆောက်အအုံ အထောက်အကူများ';

  @override
  String projects_title(String city) {
    return '$city ရှိ ပရောဂျက်အသစ်များ';
  }

  @override
  String get projects_how =>
      'ဆောက်လုပ်သူက တိုက်ရိုက်ရောင်းသော ကွန်ဒိုသစ်နှင့် အိမ်သစ်များ ဖြစ်သည်။ ကျွန်ုပ်တို့အဖွဲ့က ပရောဂျက်တိုင်းကို အနည်းဆုံး ရက် 30 တစ်ကြိမ် အတည်ပြုသည်။';

  @override
  String project_from(String price) {
    return '$price မှ စ၍';
  }

  @override
  String get project_ready => 'ယခု ပြောင်းနေနိုင်သည်';

  @override
  String project_ready_in(String month) {
    return '$month တွင် ပြီးမည်';
  }

  @override
  String get project_still_built => 'ဆောက်လုပ်ဆဲ';

  @override
  String get project_type => 'အမျိုးအစား';

  @override
  String get project_ready_name => 'ပြောင်းနေနိုင်ချိန်';

  @override
  String projects_empty(String city) {
    return 'ယခု $city တွင် ပရောဂျက်အသစ် မရှိသေးပါ';
  }

  @override
  String see_all_projects(int count) {
    return 'ပရောဂျက် $count ခုလုံး ကြည့်မည်';
  }

  @override
  String project_lead(String kind, String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': ' အနီး', 'other': ''});
    return '$place$_temp0ရှိ $kind';
  }

  @override
  String project_confirmed(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ရောင်းနေဆဲဟု $days ရက်က အတည်ပြုပြီး',
      one: 'ရောင်းနေဆဲဟု မနေ့က အတည်ပြုပြီး',
      zero: 'ရောင်းနေဆဲဟု ယနေ့ အတည်ပြုပြီး',
    );
    return '$_temp0';
  }

  @override
  String get project_developer => 'ဆောက်လုပ်သူ';

  @override
  String project_bedrooms_same(int fewest) {
    String _temp0 = intl.Intl.pluralLogic(
      fewest,
      locale: localeName,
      other: 'အိပ်ခန်း $fewest ခန်း',
      zero: 'စတူဒီယို',
    );
    return '$_temp0';
  }

  @override
  String project_bedrooms_range(int fewest, int most) {
    String _temp0 = intl.Intl.pluralLogic(
      fewest,
      locale: localeName,
      other: 'အိပ်ခန်း $fewest ခန်း',
      zero: 'စတူဒီယို',
    );
    return '$_temp0 မှ $most ခန်းအထိ';
  }

  @override
  String project_size_range(String from, String to) {
    return '$from မှ $to m²';
  }

  @override
  String get project_homes => 'ပရောဂျက်ရှိ အခန်းအရေအတွက်';

  @override
  String get project_floors => 'အထပ်';

  @override
  String get project_district => 'ခရိုင်';

  @override
  String get project_foreigners => 'နိုင်ငံခြားသား ဝယ်သူ';

  @override
  String get project_foreigners_yes => 'ဝယ်နိုင်သည်';

  @override
  String get project_about => 'ပရောဂျက်အကြောင်း';

  @override
  String get project_plan => 'ဘယ်လို ပေးချေရမလဲ';

  @override
  String get project_plan_how =>
      'ဈေးအသက်သာဆုံး အခန်းအတွက် ဖြစ်သည်။ စရန်ငွေသည် များသောအားဖြင့် ဈေးနှုန်းထဲ ပါပြီးဖြစ်သည်။ နောက်ဆုံး စည်းကမ်းချက်များကို ဆောက်လုပ်သူက သတ်မှတ်သည်။';

  @override
  String get project_booking => 'စရန်ငွေ';

  @override
  String project_down(int percent) {
    return 'ပထမပေးငွေ $percent%';
  }

  @override
  String project_rest(int percent) {
    return 'ပြောင်းနေချိန်တွင် $percent%';
  }

  @override
  String get project_rest_how => 'စုဆောင်းငွေ သို့မဟုတ် ဘဏ်ချေးငွေဖြင့် ပေးနိုင်သည်။';

  @override
  String project_later(int percent) {
    return 'ပြောင်းနေပြီးနောက် $percent%';
  }

  @override
  String project_later_free(int months, String amount) {
    return 'ဆောက်လုပ်သူထံ $months လအတွင်း အတိုးမပါဘဲ တစ်လလျှင် $amount ခန့် ပေးရသည်။';
  }

  @override
  String project_later_rate(int months, String rate) {
    return 'ဆောက်လုပ်သူထံ $months လအတွင်း တစ်နှစ်လျှင် အတိုး $rate% ဖြင့် ပေးရသည်။';
  }

  @override
  String project_later_open(int months) {
    return 'ဆောက်လုပ်သူထံ $months လအတွင်း ပေးရသည်။ အတိုးနှုန်းကို ကျွန်ုပ်တို့အား မေးပါ။';
  }

  @override
  String get project_ask => 'ဤပရောဂျက်အကြောင်း မေးရန်';

  @override
  String project_others(String city) {
    return '$city ရှိ အခြား ပရောဂျက်အသစ်များ';
  }

  @override
  String get nav_account => 'အကောင့်';

  @override
  String get nav_compare => 'အခန်းများ နှိုင်းယှဉ်ရန်';

  @override
  String get nav_agents => 'အကျိုးဆောင်များအတွက်';

  @override
  String site_powered_by(String name) {
    return 'ဖန်တီးသူ $name';
  }

  @override
  String get site_policies => 'ဖတ်ရှုပါ -';

  @override
  String get site_notice => 'အသိပေးချက်';

  @override
  String page_changed(String date) {
    return 'နောက်ဆုံး ပြင်ဆင်သည့်ရက် - $date';
  }

  @override
  String get page_draft => 'ပထမမူကြမ်း ဖြစ်သည်။ ဤစာမျက်နှာကို ရှေ့နေ မစစ်ဆေးရသေးပါ။';

  @override
  String get account_title => 'သင့်အကောင့်';

  @override
  String signed_in_as(String email) {
    return '$email ဖြင့် ဝင်ထားသည်';
  }

  @override
  String get sign_in_title => 'အကောင့်ဝင်ရန်';

  @override
  String get sign_in_how =>
      'အခန်းများနှင့် ရှာဖွေမှုများကို သိမ်းထားနိုင်သည်။ အီးမေးလ်ဖြင့် ကုဒ်ပို့ပေးမည်ဖြစ်၍ စကားဝှက် မလိုပါ။';

  @override
  String get account_email => 'အီးမေးလ်';

  @override
  String get send_code => 'ကုဒ်ပို့ပါ';

  @override
  String get sending_code => 'ပို့နေသည်…';

  @override
  String get account_privacy =>
      'သင့်အီးမေးလ်၊ သိမ်းထားသည်များနှင့် ပို့ခဲ့သော စာများကို ကျွန်ုပ်တို့ သိမ်းထားသည်။ အားလုံးကို ဒေါင်းလုဒ်လုပ်နိုင်၊ ဖျက်နိုင်သည်။';

  @override
  String code_sent(String email) {
    return '$email သို့ ကုဒ်ပို့ပြီးပါပြီ။ တစ်နာရီအတွင်း သုံးနိုင်သည်။';
  }

  @override
  String get sign_in_code => 'ဂဏန်း 6 လုံးကုဒ်';

  @override
  String get sign_in => 'ဝင်မည်';

  @override
  String get signing_in => 'ဝင်နေသည်…';

  @override
  String get other_email => 'အခြားအီးမေးလ် သုံးမည်';

  @override
  String get sign_out => 'ထွက်မည်';

  @override
  String get saved_homes_empty => 'အခန်းပေါ်ရှိ အသည်းပုံကို နှိပ်ပါက ဒီမှာ သိမ်းထားမည်။';

  @override
  String saved_homes_hidden(int count) {
    return 'သိမ်းထားသော အခန်း $count ခန်းကို အကျိုးဆောင်က ပြန်အတည်ပြုသည့်အထိ ဖျောက်ထားသည်။';
  }

  @override
  String get find_homes => 'အခန်းရှာမည်';

  @override
  String get saved_searches => 'သိမ်းထားသော ရှာဖွေမှုများ';

  @override
  String get saved_searches_empty =>
      'ရှာဖွေမှုကို သိမ်းထားပါက နောက်မှ ပြန်ကြည့်နိုင်ပြီး အခန်းသစ်များကို အသိပေးချက် ရနိုင်သည်။';

  @override
  String get email_new_homes => 'အခန်းသစ်များကို အီးမေးလ်ပို့ပါ';

  @override
  String get remove => 'ဖယ်ရှားမည်';

  @override
  String remove_named(String name) {
    return 'ဖယ်ရှားမည်: $name';
  }

  @override
  String get sent_enquiries => 'သင်ပို့ခဲ့သော စာများ';

  @override
  String get sent_enquiries_empty =>
      'အကောင့်ဝင်ထားစဉ် အကျိုးဆောင်များထံ ပို့သော စာများ ဒီမှာ ပေါ်မည်။';

  @override
  String get home_hidden => 'ယခု မပြထားသော အခန်း';

  @override
  String get account_data => 'သင့်အချက်အလက်';

  @override
  String get account_data_how =>
      'သင့်အကြောင်း သိမ်းထားသမျှကို ဒေါင်းလုဒ်လုပ်နိုင်၊ အားလုံး ဖျက်နိုင်သည်။';

  @override
  String get download_data => 'အချက်အလက် ဒေါင်းလုဒ်လုပ်မည်';

  @override
  String get delete_account => 'အကောင့်ဖျက်မည်';

  @override
  String narrower_bedrooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'အိပ်ခန်း 3 ခန်းနှင့်အထက်',
      two: 'အိပ်ခန်း 2 ခန်း',
      one: 'အိပ်ခန်း 1 ခန်း',
      zero: 'စတူဒီယို',
    );
    return '$_temp0';
  }

  @override
  String with_bedrooms(String heading, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'အိပ်ခန်း 3 ခန်းနှင့်အထက်',
      two: 'အိပ်ခန်း 2 ခန်း',
      one: 'အိပ်ခန်း 1 ခန်း',
      zero: 'စတူဒီယို',
    );
    return '$heading: $_temp0';
  }

  @override
  String with_budget(String heading, String price) {
    return '$heading၊ $price အထိ';
  }

  @override
  String narrower_searches(String place) {
    return '$place အတွက် နောက်ထပ် ရှာဖွေမှုများ';
  }

  @override
  String widen_stops(int stops) {
    return '$stops ဘူတာအတွင်း ရှာမည်';
  }

  @override
  String get save_search => 'ဤရှာဖွေမှုကို သိမ်းမည်';

  @override
  String get email_me => 'ကိုက်ညီသော အခန်းသစ်ရှိက အီးမေးလ်ပို့ပါ။ အချိန်မရွေး ရပ်နိုင်သည်။';

  @override
  String get search_saved => 'ရှာဖွေမှု သိမ်းပြီးပါပြီ';

  @override
  String get see_saved_searches => 'သိမ်းထားသော ရှာဖွေမှုများ ကြည့်မည်';

  @override
  String get searches_full => 'သိမ်းထားသော ရှာဖွေမှု 30 ပြည့်နေပြီ။ တစ်ခု အရင်ဖယ်ပါ။';

  @override
  String get save_failed => 'ရှာဖွေမှု မသိမ်းရသေးပါ။ တစ်မိနစ်အကြာတွင် ထပ်ကြိုးစားပါ။';

  @override
  String get compare => 'နှိုင်းယှဉ်မည်';

  @override
  String get compare_full => 'တစ်ကြိမ်လျှင် သုံးခန်းသာ နှိုင်းယှဉ်နိုင်သည်';

  @override
  String get compare_tray => 'နှိုင်းယှဉ်မည့် အခန်းများ';

  @override
  String compare_homes(int count) {
    return '$count ခန်း နှိုင်းယှဉ်မည်';
  }

  @override
  String get compare_clear => 'ရှင်းမည်';

  @override
  String get compare_title => 'အခန်းများ နှိုင်းယှဉ်ခြင်း';

  @override
  String get compare_empty =>
      'အခန်း သုံးခန်းအထိ «နှိုင်းယှဉ်မည်» ကို အမှန်ခြစ်ပါက ဒီမှာ ဘေးချင်းယှဉ် ပေါ်မည်။';

  @override
  String get compare_price => 'ဈေးနှုန်း';

  @override
  String get compare_per_sqm => '1 m² ဈေး';

  @override
  String get compare_station => 'အနီးဆုံး ဘူတာ';

  @override
  String get compare_best => 'အနည်းဆုံး';

  @override
  String compare_remove(String home) {
    return '$home ကို ဖယ်မည်';
  }

  @override
  String get compare_advance => 'ကြိုတင်ငှားခ';

  @override
  String get compare_deposit => 'စပေါ်ငွေ';

  @override
  String get loan_change => 'ချေးငွေ ပြောင်းတွက်မည်';

  @override
  String place_away(String place, int metres) {
    return '$place၊ $metres မီတာ';
  }

  @override
  String get something_wrong => 'ဤစာမျက်နှာတွင် အမှား ရှိပါသလား။';

  @override
  String get commute_whole => 'လိုင်းအားလုံး ပြပါ';

  @override
  String get commute_closer => 'အနီးကပ် ကြည့်မည်';

  @override
  String get train_lines => 'ရထားလိုင်းများ';

  @override
  String building_lead(String where, int metres, String place, int floors, String year) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'station': '$place မှ $metres မီတာ',
      'other': '$place',
    });
    return '$_temp0၊ $floors ထပ်၊ $year တွင် ဆောက်';
  }

  @override
  String get rent_range => 'ငှားခ';

  @override
  String get sale_range => 'ရောင်းဈေး';

  @override
  String price_range(String from, String to) {
    return '$from မှ $to';
  }

  @override
  String get none_to_rent => 'ယခု ငှားရန် မရှိပါ';

  @override
  String get none_for_sale => 'ယခု ရောင်းရန် မရှိပါ';

  @override
  String get lift_title => 'ဓာတ်လှေကား စီးကြည့်ပါ';

  @override
  String get lift_how =>
      'ဓာတ်လှေကားကို ဆွဲပါ သို့မဟုတ် မြှားခလုတ် သုံးပါ။ မီးလင်းသော အထပ်တွင် အခန်းအား ရှိသည်။';

  @override
  String floor_homes(int floor, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'အခန်းအား $count ခန်း',
      zero: 'အခန်းအား မရှိ',
    );
    return '$floor ထပ်၊ $_temp0';
  }

  @override
  String building_all_homes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'အခန်းအား $count ခန်းလုံး',
      zero: 'ယခု အခန်းအား မရှိပါ',
    );
    return '$_temp0';
  }

  @override
  String building_empty(String place) {
    return '$place တစ်ဝိုက်ရှိ အခြားအဆောက်အအုံများတွင် ရှိနိုင်သည်။';
  }

  @override
  String homes_nearby(String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': 'အနီး', 'other': 'ရှိ'});
    return '$place $_temp0 အခန်းများ ကြည့်မည်';
  }

  @override
  String get to_buy => 'ဝယ်ရန်';

  @override
  String get floor_on_request => 'အထပ်ကို မေးမြန်းပါ';

  @override
  String get lit_floors => 'အခန်းရှိသော အထပ်များ';

  @override
  String go_to_floor(int floor) {
    return '$floor ထပ်သို့ သွားမည်';
  }

  @override
  String get projects_clear => 'စစ်ထုတ်မှုများ ဖယ်ရှားမည်';

  @override
  String projects_empty_search(String city) {
    return '$city တွင် ဤစစ်ထုတ်မှုနှင့် ကိုက်ညီသော ပရောဂျက် မရှိပါ';
  }

  @override
  String get projects_elsewhere => 'အခြားမြို့များရှိ ပရောဂျက်အသစ်များ';

  @override
  String furnishing_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'furnished': 'အပြည့်အစုံပါ',
      'partly': 'တစ်စိတ်တစ်ပိုင်းပါ',
      'other': 'မပါ',
    });
    return '$_temp0';
  }

  @override
  String quota_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {'foreign': 'နိုင်ငံခြားသား', 'other': 'ထိုင်း'});
    return '$_temp0';
  }

  @override
  String facing_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'n': 'မြောက်',
      'ne': 'အရှေ့မြောက်',
      'e': 'အရှေ့',
      'se': 'အရှေ့တောင်',
      's': 'တောင်',
      'sw': 'အနောက်တောင်',
      'w': 'အနောက်',
      'other': 'အနောက်မြောက်',
    });
    return '$_temp0';
  }

  @override
  String listing_gone(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'rented': 'ဤအခန်းကို ငှားပြီးပါပြီ။',
      'sold': 'ဤအခန်းကို ရောင်းပြီးပါပြီ။',
      'other': 'လွန်ခဲ့သော 14 ရက်အတွင်း အကျိုးဆောင်က ဤအခန်းကို အတည်မပြုရသေးပါ။',
    });
    return '$_temp0';
  }

  @override
  String listing_gone_short(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'rented': 'ငှားပြီး',
      'sold': 'ရောင်းပြီး',
      'other': 'မကြာမီက အတည်မပြုထား',
    });
    return '$_temp0';
  }

  @override
  String facility(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'lift': 'ဓာတ်လှေကား',
      'pool': 'ရေကူးကန်',
      'gym': 'အားကစားခန်း',
      'parking': 'ကားပါကင်',
      'security': 'လုံခြုံရေး',
      'shuttle': 'အခမဲ့ အကြိုအပို့ကား',
      'other': 'အခြား',
    });
    return '$_temp0';
  }

  @override
  String project_kind(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'condo': 'ကွန်ဒို',
      'house': 'လုံးချင်းအိမ်',
      'other': 'တိုက်တန်းအိမ်',
    });
    return '$_temp0';
  }

  @override
  String sign_in_problem(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'email': 'name@example.com ကဲ့သို့ အီးမေးလ်လိပ်စာ ရေးပါ။',
      'robot': 'လူဟုတ်မဟုတ် စစ်ဆေး၍ မရပါ။ ခဏစောင့်ပြီး ထပ်ကြိုးစားပါ။',
      'often': 'လွန်ခဲ့သော တစ်နာရီအတွင်း အကြိမ်များလွန်းနေသည်။ နောက်မှ ထပ်ကြိုးစားပါ။',
      'wrong': 'ကုဒ်မှားနေသည် သို့မဟုတ် သက်တမ်းကုန်သွားပြီ။ နောက်ဆုံးရ အီးမေးလ်ကို ကြည့်ပါ။',
      'other':
          'မအောင်မြင်ပါ။ ကျွန်ုပ်တို့ဘက်မှ ချို့ယွင်းချက်ဖြစ်သည်။ တစ်မိနစ်အကြာတွင် ထပ်ကြိုးစားပါ။',
    });
    return '$_temp0';
  }

  @override
  String country_name(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {'mm': 'မြန်မာ', 'other': 'ထိုင်း'});
    return '$_temp0';
  }

  @override
  String language_name(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'th': 'ထိုင်း',
      'en': 'အင်္ဂလိပ်',
      'my': 'မြန်မာ',
      'zh': 'တရုတ်',
      'ja': 'ဂျပန်',
      'other': 'အခြား',
    });
    return '$_temp0';
  }

  @override
  String get zoom_in => 'ချဲ့ကြည့်ရန်';

  @override
  String get zoom_out => 'ချုံ့ကြည့်ရန်';
}
