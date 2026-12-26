// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get nav_rent => 'เช่า';

  @override
  String get nav_buy => 'ซื้อ';

  @override
  String get nav_projects => 'โครงการใหม่';

  @override
  String get nav_contact => 'ติดต่อเรา';

  @override
  String get nav_saved => 'ห้องที่บันทึกไว้';

  @override
  String get site_promise => 'ถ้าเห็นในนี้ แปลว่ายังว่าง';

  @override
  String get site_rule =>
      'เอเจนต์ต้องยืนยันทุกห้องอย่างน้อยทุก 14 วัน ถ้าไม่ยืนยัน ประกาศจะหายจากการค้นหาจนกว่าจะยืนยันใหม่';

  @override
  String get site_sample => 'หน้าตัวอย่างการออกแบบ บ้าน อาคาร และราคาทั้งหมดเป็นข้อมูลสมมติ';

  @override
  String get site_station_source => 'ตำแหน่งสถานี © ผู้ร่วมสร้าง OpenStreetMap';

  @override
  String get site_explore => 'สำรวจ';

  @override
  String site_copyright(String brand) {
    return '© 2026 $brand สงวนลิขสิทธิ์';
  }

  @override
  String get site_language => 'ภาษา';

  @override
  String site_change_city(String city) {
    return '$city เปลี่ยนเมือง';
  }

  @override
  String get failure_title => 'เปิดหน้านี้ไม่สำเร็จ';

  @override
  String get failure_advice => 'ปัญหาอยู่ที่ระบบของเรา ลองใหม่อีกครั้งมักจะได้';

  @override
  String get failure_retry => 'ลองใหม่';

  @override
  String get not_found_title => 'ไม่พบหน้านี้';

  @override
  String get not_found_advice => 'ลิงก์อาจเก่าหรือพิมพ์ผิด';

  @override
  String get not_found_home => 'ไปที่หน้าแรก';

  @override
  String get a_month => 'ต่อเดือน';

  @override
  String listing_lead(int bedrooms, String size, String deal, String where, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      bedrooms,
      locale: localeName,
      other: '$bedrooms ห้องนอน',
      zero: 'สตูดิโอ',
    );
    String _temp1 = intl.Intl.selectLogic(deal, {'rent': 'ให้เช่า', 'other': 'ขาย'});
    String _temp2 = intl.Intl.selectLogic(where, {'station': 'ใกล้', 'other': 'ใน'});
    return '$_temp0 $size ตร.ม. $_temp1 $_temp2$place';
  }

  @override
  String price_per_sqm(String price) {
    return 'ตร.ม. ละ $price';
  }

  @override
  String deposit_months(int months) {
    return 'เงินประกัน $months เดือน';
  }

  @override
  String advance_months(int months) {
    return 'ค่าเช่าล่วงหน้า $months เดือน';
  }

  @override
  String get agent_fee => 'ค่านายหน้า';

  @override
  String get no_agent_fee => 'ไม่มี';

  @override
  String get move_in_total => 'จ่ายวันเข้าอยู่';

  @override
  String get deposit_returns => 'ได้เงินประกันคืนเมื่อย้ายออก หักค่าเสียหายถ้ามี';

  @override
  String get booking_deposit => 'เงินจอง';

  @override
  String down_payment(int percent) {
    return 'เงินดาวน์ $percent%';
  }

  @override
  String down_payment_usual(int percent) {
    return 'เงินดาวน์ ถ้าวาง $percent%';
  }

  @override
  String get full_price => 'ราคาเต็ม';

  @override
  String get monthly_loan => 'ผ่อนต่อเดือน ประมาณ';

  @override
  String monthly_loan_how(int years, String rate) {
    return 'ถ้ากู้ $years ปี ดอกเบี้ย $rate%';
  }

  @override
  String get ask_agent_short => 'สอบถามเอเจนต์';

  @override
  String terms_rent(int deposit, int advance) {
    String _temp0 = intl.Intl.pluralLogic(
      deposit,
      locale: localeName,
      other: 'ประกัน $deposit เดือน',
      zero: 'ไม่มีเงินประกัน',
    );
    return '$_temp0 ล่วงหน้า $advance เดือน';
  }

  @override
  String terms_loan(int percent, String monthly) {
    return 'ดาวน์ $percent% ผ่อนประมาณ $monthly ต่อเดือน';
  }

  @override
  String get size => 'พื้นที่';

  @override
  String size_value(String size) {
    return '$size ตร.ม.';
  }

  @override
  String get bedrooms => 'ห้องนอน';

  @override
  String bedrooms_value(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
      zero: 'สตูดิโอ',
    );
    return '$_temp0';
  }

  @override
  String get bathrooms => 'ห้องน้ำ';

  @override
  String get floor => 'ชั้น';

  @override
  String floor_value(int floor, int total) {
    return '$floor จาก $total';
  }

  @override
  String get floor_unknown => 'สอบถามเอเจนต์';

  @override
  String get furnishing => 'เฟอร์นิเจอร์';

  @override
  String get pets => 'สัตว์เลี้ยง';

  @override
  String get pets_yes => 'เลี้ยงได้';

  @override
  String get pets_no => 'ห้ามเลี้ยง';

  @override
  String get built => 'สร้างเสร็จ';

  @override
  String get lease => 'สัญญาขั้นต่ำ';

  @override
  String lease_value(int months) {
    return '$months เดือน';
  }

  @override
  String get quota => 'โควตากรรมสิทธิ์';

  @override
  String get facing => 'หน้าต่างหลักหันไปทาง';

  @override
  String get nearest_stations => 'สถานีใกล้ที่สุด';

  @override
  String get nearest_shopping_center => 'ห้างใกล้ที่สุด';

  @override
  String metres_value(int metres) {
    return '$metres ม.';
  }

  @override
  String get straight_line => 'วัดเป็นเส้นตรง ระยะเดินจริงไกลกว่านี้';

  @override
  String get similar_homes => 'ห้องใกล้เคียงกัน';

  @override
  String get chat_on_line => 'แชทผ่าน LINE';

  @override
  String get line_id => 'LINE ID';

  @override
  String get send_enquiry => 'สอบถาม';

  @override
  String bedrooms_short(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ห้องนอน',
      zero: 'สตูดิโอ',
    );
    return '$_temp0';
  }

  @override
  String bathrooms_short(int count) {
    return '$count ห้องน้ำ';
  }

  @override
  String floor_short(int floor) {
    return 'ชั้น $floor';
  }

  @override
  String to_station(int metres, String station) {
    return 'ห่าง$station $metres ม.';
  }

  @override
  String all_photos(int count) {
    return 'ดูรูปทั้งหมด $count รูป';
  }

  @override
  String get close_photos => 'ปิดรูป';

  @override
  String photo_of(int number, int total) {
    return '$number จาก $total';
  }

  @override
  String get verified => 'ตรวจสอบตัวตนแล้ว';

  @override
  String speaks(String languages) {
    return 'พูด$languages';
  }

  @override
  String get in_building => 'ตำแหน่งในอาคาร';

  @override
  String above_floors(int below, int above) {
    return 'มี $below ชั้นด้านล่าง และ $above ชั้นด้านบน';
  }

  @override
  String see_building(String building) {
    return 'ดูทุกห้องใน$building';
  }

  @override
  String get loan_title => 'ถ้ากู้ซื้อ ต้องผ่อนเท่าไร';

  @override
  String get loan_down => 'เงินดาวน์';

  @override
  String loan_down_value(int percent, String amount) {
    return '$percent% ($amount)';
  }

  @override
  String get loan_years => 'ระยะเวลากู้';

  @override
  String loan_years_value(int count) {
    return '$count ปี';
  }

  @override
  String get loan_rate => 'อัตราดอกเบี้ย';

  @override
  String loan_rate_value(String rate) {
    return '$rate% ต่อปี';
  }

  @override
  String get loan_borrowed => 'ยอดกู้';

  @override
  String get loan_interest => 'ดอกเบี้ยรวม';

  @override
  String get loan_estimate =>
      'เป็นค่าประมาณแบบดอกเบี้ยคงที่ อัตรา ค่าธรรมเนียม และวงเงินจริงขึ้นอยู่กับธนาคาร';

  @override
  String confirmed_days(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ยืนยันเมื่อ $days วันก่อน',
      one: 'ยืนยันเมื่อวาน',
      zero: 'ยืนยันวันนี้',
    );
    return '$_temp0';
  }

  @override
  String get no_photo => 'ยังไม่มีรูป';

  @override
  String get next_photo => 'รูปถัดไป';

  @override
  String get previous_photo => 'รูปก่อนหน้า';

  @override
  String get independent_agent => 'เอเจนต์อิสระ';

  @override
  String in_district(String district, String city) {
    return '$district $city';
  }

  @override
  String get place => 'ที่ไหน';

  @override
  String get no_place => 'ไม่พบ ลองพิมพ์ชื่อเขตหรือสถานี';

  @override
  String get deal_rent => 'เช่า';

  @override
  String get deal_sale => 'ซื้อ';

  @override
  String get any => 'ทั้งหมด';

  @override
  String get budget => 'งบประมาณ';

  @override
  String up_to(String price) {
    return 'ไม่เกิน $price';
  }

  @override
  String get any_price => 'ทุกราคา';

  @override
  String show_results(int count) {
    return 'ดู $count ห้อง';
  }

  @override
  String homes_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ห้อง ยืนยันแล้วว่ายังว่าง',
      zero: 'ไม่มีห้องที่ตรง',
    );
    return '$_temp0';
  }

  @override
  String anywhere(String city) {
    return 'ทั่ว$city';
  }

  @override
  String bedrooms_option(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '3 ขึ้นไป',
      two: '2 ห้องนอน',
      one: '1 ห้องนอน',
      zero: 'สตูดิโอ',
    );
    return '$_temp0';
  }

  @override
  String get sort_by => 'เรียงตาม';

  @override
  String get sort_confirmed => 'ยืนยันล่าสุดก่อน';

  @override
  String get sort_price_low => 'ราคาต่ำสุดก่อน';

  @override
  String get sort_price_high => 'ราคาสูงสุดก่อน';

  @override
  String get sort_size => 'พื้นที่มากสุดก่อน';

  @override
  String get empty_title => 'ไม่มีห้องที่ตรงทุกข้อ';

  @override
  String get empty_advice => 'ตอนนี้แถวนี้ไม่มีห้องที่ตรงทุกตัวกรองและยืนยันแล้ว';

  @override
  String get empty_action => 'ล้างตัวกรองอื่นทั้งหมด';

  @override
  String empty_under(String price) {
    return 'แถวนี้ไม่มีห้องราคาไม่เกิน $price';
  }

  @override
  String empty_lowest(String price) {
    return 'ราคาต่ำสุดที่ตรงกับเงื่อนไขอื่นของคุณคือ $price';
  }

  @override
  String raise_budget(String price) {
    return 'เพิ่มงบเป็น $price';
  }

  @override
  String get map_label => 'แผนที่ห้องที่ตรงกับการค้นหา';

  @override
  String pin_label(String building, int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ห้อง');
    return '$building $_temp0';
  }

  @override
  String get next_homes => 'ดูอีก 20 ห้อง';

  @override
  String get show_list => 'รายการ';

  @override
  String get show_map => 'แผนที่';

  @override
  String search_heading(String deal, String where, int stops, String place, String city) {
    String _temp0 = intl.Intl.selectLogic(deal, {'rent': 'ห้องให้เช่า', 'other': 'ห้องขาย'});
    String _temp1 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: 'ไม่เกิน $stops สถานีจาก',
      zero: 'ใกล้',
    );
    String _temp2 = intl.Intl.selectLogic(where, {
      'station': '$_temp1$place',
      'line': 'ตามแนว$place',
      'mall': 'ใกล้$place',
      'anywhere': 'ใน$city',
      'other': 'ที่ $place',
    });
    return '$_temp0$_temp2';
  }

  @override
  String get place_example => 'เขต สถานี ห้าง หรืออาคาร';

  @override
  String get place_example_no_trains => 'ย่าน ห้าง หรืออาคาร';

  @override
  String get buildings => 'อาคาร';

  @override
  String place_with_stops(String place, int stops) {
    return '$place ไม่เกิน $stops สถานี';
  }

  @override
  String get budget_rent => 'จ่ายต่อเดือนได้ไม่เกิน';

  @override
  String get budget_sale => 'จ่ายได้ไม่เกิน';

  @override
  String get more_filters => 'ตัวกรองอื่น';

  @override
  String get filters => 'ตัวกรอง';

  @override
  String more_used(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใช้อยู่ $count',
      zero: 'ไม่มี',
    );
    return '$_temp0';
  }

  @override
  String get show_nearby => 'ยังไม่มีห้องที่ตรง ดูตัวเลือกใกล้เคียง';

  @override
  String get close => 'ปิด';

  @override
  String get commute => 'เดินทางได้ไกลแค่ไหน';

  @override
  String stops_option(int stops) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: '$stops สถานี',
      zero: 'ใกล้สถานี',
    );
    return '$_temp0';
  }

  @override
  String get clear_filters => 'ล้างตัวกรองทั้งหมด';

  @override
  String remove_filter(String name) {
    return 'เอาตัวกรองออก: $name';
  }

  @override
  String get districts => 'เขต';

  @override
  String get shopping_centers => 'ห้างสรรพสินค้า';

  @override
  String whole_line(String line) {
    return '$line ทั้งสาย';
  }

  @override
  String get updating => 'กำลังอัปเดต…';

  @override
  String get extra_name_min_size => 'พื้นที่';

  @override
  String get extra_name_min_bathrooms => 'ห้องน้ำ';

  @override
  String get extra_name_furnishing => 'เฟอร์นิเจอร์';

  @override
  String get extra_name_min_floor => 'ชั้น';

  @override
  String get extra_name_pets => 'สัตว์เลี้ยง';

  @override
  String get extra_name_max_lease => 'สัญญาขั้นต่ำ';

  @override
  String get extra_name_quota => 'โควตากรรมสิทธิ์';

  @override
  String get extra_name_built_after => 'อายุอาคาร';

  @override
  String get extra_name_max_metres => 'ระยะถึงสถานี';

  @override
  String extra_min_size(String value) {
    return '$value ตร.ม. ขึ้นไป';
  }

  @override
  String extra_min_bathrooms(String value) {
    return '$value ห้องน้ำขึ้นไป';
  }

  @override
  String extra_furnishing(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'furnished': 'เฟอร์นิเจอร์ครบ',
      'partly': 'เฟอร์นิเจอร์บางส่วน',
      'other': 'ไม่มีเฟอร์นิเจอร์',
    });
    return '$_temp0';
  }

  @override
  String extra_min_floor(String value) {
    return 'ชั้น $value ขึ้นไป';
  }

  @override
  String get extra_pets => 'เลี้ยงสัตว์ได้';

  @override
  String extra_max_lease(String value) {
    return 'สัญญาเริ่มที่ $value เดือน';
  }

  @override
  String extra_quota(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {'foreign': 'โควตาต่างชาติ', 'other': 'โควตาไทย'});
    return '$_temp0';
  }

  @override
  String extra_built_after(String value) {
    return 'สร้างตั้งแต่ ค.ศ. $value';
  }

  @override
  String extra_max_metres(String value) {
    return 'ห่างสถานีไม่เกิน $value ม.';
  }

  @override
  String get save => 'บันทึก';

  @override
  String get saved => 'บันทึกแล้ว';

  @override
  String line_about(String home) {
    return 'LINE: สอบถามเรื่อง $home';
  }

  @override
  String home_headline(String city) {
    return 'หาห้องใน$cityที่ยังว่างจริง';
  }

  @override
  String get home_promise => 'ทุกห้องในนี้เอเจนต์ยืนยันแล้วว่ายังว่าง ภายใน 14 วันที่ผ่านมา';

  @override
  String get next_home => 'ห้องถัดไป';

  @override
  String get latest => 'เพิ่งยืนยัน';

  @override
  String get commute_title => 'คุณเดินทางได้ไกลแค่ไหน';

  @override
  String get commute_how =>
      'เลือกสถานีที่คุณต้องไปทุกวัน แล้วดูว่ามีห้องกี่ห้องในระยะที่เดินทางไหว';

  @override
  String get commute_from => 'สถานีของคุณ';

  @override
  String get commute_ride => 'เดินทางไกลสุด';

  @override
  String commute_stops(int stops) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: '$stops สถานี',
      zero: 'เดินจากสถานี',
    );
    return '$_temp0';
  }

  @override
  String homes_to_rent(int count) {
    return 'ห้องให้เช่า';
  }

  @override
  String homes_to_buy(int count) {
    return 'ห้องขาย';
  }

  @override
  String get commute_show => 'ดูห้องเหล่านี้';

  @override
  String get busiest_buildings => 'อาคารที่มีห้องว่างมากที่สุด';

  @override
  String building_place(int floors, String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': 'ใกล้', 'other': 'ใน'});
    return 'สูง $floors ชั้น $_temp0$place';
  }

  @override
  String homes_count(int count) {
    return '$count ห้อง';
  }

  @override
  String building_from(String price) {
    return 'เช่าเริ่มต้น $price';
  }

  @override
  String see_all_homes(int count) {
    return 'ดูทั้งหมด $count ห้อง';
  }

  @override
  String get popular_stations => 'สถานียอดนิยม';

  @override
  String get popular_districts => 'ย่านยอดนิยม';

  @override
  String get browse_districts => 'เลือกตามเขต';

  @override
  String from_price(String price) {
    return 'เริ่มต้น $price';
  }

  @override
  String get popular_searches => 'การค้นหายอดนิยม';

  @override
  String get by_station => 'ตามสถานี';

  @override
  String get by_budget => 'ตามงบประมาณ';

  @override
  String get by_bedrooms => 'ตามห้องนอน';

  @override
  String get by_district => 'ตามเขต';

  @override
  String get facilities => 'สิ่งอำนวยความสะดวก';

  @override
  String projects_title(String city) {
    return 'โครงการใหม่ใน$city';
  }

  @override
  String get projects_how =>
      'คอนโดและบ้านใหม่ที่ขายโดยผู้พัฒนาโครงการ ทีมงานของเรายืนยันทุกโครงการอย่างน้อยทุก 30 วัน';

  @override
  String project_from(String price) {
    return 'เริ่มต้น $price';
  }

  @override
  String get project_ready => 'พร้อมเข้าอยู่';

  @override
  String project_ready_in(String month) {
    return 'พร้อมเข้าอยู่ $month';
  }

  @override
  String get project_still_built => 'กำลังก่อสร้าง';

  @override
  String get project_type => 'ประเภท';

  @override
  String get project_ready_name => 'พร้อมเข้าอยู่';

  @override
  String projects_empty(String city) {
    return 'ตอนนี้ยังไม่มีโครงการใหม่ใน$city';
  }

  @override
  String see_all_projects(int count) {
    return 'ดูทั้งหมด $count โครงการ';
  }

  @override
  String project_lead(String kind, String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': 'ใกล้', 'other': 'ใน'});
    return '$kind$_temp0$place';
  }

  @override
  String project_confirmed(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ยืนยันเมื่อ $days วันก่อนว่ายังขายอยู่',
      one: 'ยืนยันเมื่อวานว่ายังขายอยู่',
      zero: 'ยืนยันวันนี้ว่ายังขายอยู่',
    );
    return '$_temp0';
  }

  @override
  String get project_developer => 'ผู้พัฒนาโครงการ';

  @override
  String project_bedrooms_same(int fewest) {
    String _temp0 = intl.Intl.pluralLogic(
      fewest,
      locale: localeName,
      other: '$fewest ห้องนอน',
      zero: 'สตูดิโอ',
    );
    return '$_temp0';
  }

  @override
  String project_bedrooms_range(int fewest, int most) {
    String _temp0 = intl.Intl.pluralLogic(
      fewest,
      locale: localeName,
      other: '$fewest',
      zero: 'สตูดิโอ',
    );
    return '$_temp0 ถึง $most ห้องนอน';
  }

  @override
  String project_size_range(String from, String to) {
    return '$from ถึง $to ตร.ม.';
  }

  @override
  String get project_homes => 'จำนวนยูนิตในโครงการ';

  @override
  String get project_floors => 'จำนวนชั้น';

  @override
  String get project_district => 'เขต';

  @override
  String get project_foreigners => 'ผู้ซื้อต่างชาติ';

  @override
  String get project_foreigners_yes => 'ซื้อได้';

  @override
  String get project_about => 'เกี่ยวกับโครงการ';

  @override
  String get project_plan => 'ชำระเงินอย่างไร';

  @override
  String get project_plan_how =>
      'คำนวณจากยูนิตที่ราคาต่ำสุด เงินจองมักรวมอยู่ในราคาแล้ว เงื่อนไขสุดท้ายเป็นไปตามที่ผู้พัฒนาโครงการกำหนด';

  @override
  String get project_booking => 'เงินจอง';

  @override
  String project_down(int percent) {
    return 'เงินดาวน์ $percent%';
  }

  @override
  String project_rest(int percent) {
    return 'วันโอน $percent%';
  }

  @override
  String get project_rest_how => 'จ่ายจากเงินเก็บหรือกู้ธนาคาร';

  @override
  String project_later(int percent) {
    return 'หลังเข้าอยู่ $percent%';
  }

  @override
  String project_later_free(int months, String amount) {
    return 'ผ่อนกับผู้พัฒนาโครงการ $months เดือน เดือนละประมาณ $amount ไม่มีดอกเบี้ย';
  }

  @override
  String project_later_rate(int months, String rate) {
    return 'ผ่อนกับผู้พัฒนาโครงการ $months เดือน ดอกเบี้ย $rate% ต่อปี';
  }

  @override
  String project_later_open(int months) {
    return 'ผ่อนกับผู้พัฒนาโครงการ $months เดือน สอบถามเรื่องดอกเบี้ยกับเราได้';
  }

  @override
  String get project_ask => 'สอบถามเกี่ยวกับโครงการนี้';

  @override
  String project_others(String city) {
    return 'โครงการใหม่อื่น ๆ ใน$city';
  }

  @override
  String get nav_account => 'บัญชี';

  @override
  String get nav_compare => 'เปรียบเทียบห้อง';

  @override
  String get nav_agents => 'สำหรับเอเจนต์';

  @override
  String site_powered_by(String name) {
    return 'พัฒนาโดย $name';
  }

  @override
  String get site_policies => 'โปรดอ่าน:';

  @override
  String get site_notice => 'ประกาศ';

  @override
  String page_changed(String date) {
    return 'แก้ไขล่าสุด: $date';
  }

  @override
  String get page_draft => 'ฉบับแรก ทนายความยังไม่ได้ตรวจหน้านี้';

  @override
  String get account_title => 'บัญชีของคุณ';

  @override
  String signed_in_as(String email) {
    return 'เข้าสู่ระบบด้วย $email';
  }

  @override
  String get sign_in_title => 'เข้าสู่ระบบ';

  @override
  String get sign_in_how => 'บันทึกห้องและการค้นหา เราจะส่งรหัสให้ทางอีเมล ไม่ต้องใช้รหัสผ่าน';

  @override
  String get account_email => 'อีเมล';

  @override
  String get send_code => 'ส่งรหัสทางอีเมล';

  @override
  String get sending_code => 'กำลังส่ง…';

  @override
  String get account_privacy =>
      'เราเก็บอีเมล สิ่งที่คุณบันทึก และข้อความที่คุณส่ง คุณดาวน์โหลดหรือลบทั้งหมดได้';

  @override
  String code_sent(String email) {
    return 'ส่งรหัสไปที่ $email แล้ว ใช้ได้หนึ่งชั่วโมง';
  }

  @override
  String get sign_in_code => 'รหัส 6 หลัก';

  @override
  String get sign_in => 'เข้าสู่ระบบ';

  @override
  String get signing_in => 'กำลังเข้าสู่ระบบ…';

  @override
  String get other_email => 'ใช้อีเมลอื่น';

  @override
  String get sign_out => 'ออกจากระบบ';

  @override
  String get saved_homes_empty => 'กดรูปหัวใจที่ห้อง เพื่อเก็บไว้ที่นี่';

  @override
  String saved_homes_hidden(int count) {
    return 'มี $count ห้องที่บันทึกไว้แต่ซ่อนอยู่ จนกว่าเอเจนต์จะยืนยันอีกครั้ง';
  }

  @override
  String get find_homes => 'ค้นหาห้อง';

  @override
  String get saved_searches => 'การค้นหาที่บันทึกไว้';

  @override
  String get saved_searches_empty => 'บันทึกการค้นหาเพื่อกลับมาดู หรือรับข่าวห้องใหม่';

  @override
  String get email_new_homes => 'ส่งอีเมลเมื่อมีห้องใหม่';

  @override
  String get remove => 'ลบ';

  @override
  String remove_named(String name) {
    return 'ลบ: $name';
  }

  @override
  String get sent_enquiries => 'ข้อความที่คุณส่ง';

  @override
  String get sent_enquiries_empty => 'ข้อความที่คุณส่งถึงเอเจนต์ขณะเข้าสู่ระบบจะแสดงที่นี่';

  @override
  String get home_hidden => 'ห้องที่ไม่แสดงในขณะนี้';

  @override
  String get account_data => 'ข้อมูลของคุณ';

  @override
  String get account_data_how => 'ดาวน์โหลดทุกอย่างที่เราเก็บเกี่ยวกับคุณ หรือลบทั้งหมด';

  @override
  String get download_data => 'ดาวน์โหลดข้อมูล';

  @override
  String get delete_account => 'ลบบัญชี';

  @override
  String narrower_bedrooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '3 ห้องนอนขึ้นไป',
      two: '2 ห้องนอน',
      one: '1 ห้องนอน',
      zero: 'สตูดิโอ',
    );
    return '$_temp0';
  }

  @override
  String with_bedrooms(String heading, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '3 ห้องนอนขึ้นไป',
      two: '2 ห้องนอน',
      one: '1 ห้องนอน',
      zero: 'แบบสตูดิโอ',
    );
    return '$heading $_temp0';
  }

  @override
  String with_budget(String heading, String price) {
    return '$heading ไม่เกิน $price';
  }

  @override
  String narrower_searches(String place) {
    return 'ค้นหาเพิ่มเติมสำหรับ$place';
  }

  @override
  String widen_stops(int stops) {
    return 'ขยายเป็นไม่เกิน $stops สถานี';
  }

  @override
  String get save_search => 'บันทึกการค้นหานี้';

  @override
  String get email_me => 'ส่งอีเมลเมื่อมีห้องใหม่ที่ตรง ฉันหยุดรับได้ทุกเมื่อ';

  @override
  String get search_saved => 'บันทึกการค้นหาแล้ว';

  @override
  String get see_saved_searches => 'ดูการค้นหาที่บันทึกไว้';

  @override
  String get searches_full => 'คุณบันทึกไว้ครบ 30 รายการแล้ว ลบออกก่อนหนึ่งรายการ';

  @override
  String get save_failed => 'บันทึกไม่สำเร็จ ลองใหม่ในอีกสักครู่';

  @override
  String get compare => 'เปรียบเทียบ';

  @override
  String get compare_full => 'เปรียบเทียบได้ครั้งละสามห้อง';

  @override
  String get compare_tray => 'ห้องที่จะเปรียบเทียบ';

  @override
  String compare_homes(int count) {
    return 'เปรียบเทียบ $count ห้อง';
  }

  @override
  String get compare_clear => 'ล้าง';

  @override
  String get compare_title => 'เปรียบเทียบห้อง';

  @override
  String get compare_empty => 'เลือกเปรียบเทียบได้ไม่เกินสามห้อง แล้วดูเทียบกันที่นี่';

  @override
  String get compare_price => 'ราคา';

  @override
  String get compare_per_sqm => 'ราคาต่อ ตร.ม.';

  @override
  String get compare_station => 'สถานีใกล้ที่สุด';

  @override
  String get compare_best => 'ต่ำสุด';

  @override
  String compare_remove(String home) {
    return 'เอา $home ออก';
  }

  @override
  String get compare_advance => 'ค่าเช่าล่วงหน้า';

  @override
  String get compare_deposit => 'เงินประกัน';

  @override
  String get loan_change => 'ปรับเงื่อนไขการกู้';

  @override
  String place_away(String place, int metres) {
    return '$place $metres ม.';
  }

  @override
  String get something_wrong => 'หน้านี้มีข้อมูลผิดหรือไม่';

  @override
  String get commute_whole => 'ดูทุกสาย';

  @override
  String get commute_closer => 'ซูมเข้า';

  @override
  String get train_lines => 'สายรถไฟฟ้า';

  @override
  String building_lead(String where, int metres, String place, int floors, String year) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'station': 'ห่าง$place $metres ม.',
      'other': 'ใน$place',
    });
    return '$_temp0 สูง $floors ชั้น สร้างเสร็จ ค.ศ. $year';
  }

  @override
  String get rent_range => 'ค่าเช่า';

  @override
  String get sale_range => 'ราคาขาย';

  @override
  String price_range(String from, String to) {
    return '$from ถึง $to';
  }

  @override
  String get none_to_rent => 'ตอนนี้ไม่มีห้องให้เช่า';

  @override
  String get none_for_sale => 'ตอนนี้ไม่มีห้องขาย';

  @override
  String get lift_title => 'ขึ้นลิฟต์ไปดู';

  @override
  String get lift_how => 'ลากลิฟต์หรือใช้ปุ่มลูกศร ชั้นที่เปิดไฟคือชั้นที่มีห้องว่าง';

  @override
  String floor_homes(int floor, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีห้องว่าง $count ห้อง',
      zero: 'ไม่มีห้องว่าง',
    );
    return 'ชั้น $floor $_temp0';
  }

  @override
  String building_all_homes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ห้องว่างทั้งหมด $count ห้อง',
      zero: 'ตอนนี้ไม่มีห้องว่าง',
    );
    return '$_temp0';
  }

  @override
  String building_empty(String place) {
    return 'อาคารอื่นแถว$placeอาจมีห้องว่าง';
  }

  @override
  String homes_nearby(String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': 'ใกล้', 'other': 'ใน'});
    return 'ดูห้อง$_temp0$place';
  }

  @override
  String get to_buy => 'ขาย';

  @override
  String get floor_on_request => 'สอบถามชั้น';

  @override
  String get lit_floors => 'ชั้นที่มีห้องว่าง';

  @override
  String go_to_floor(int floor) {
    return 'ไปชั้น $floor';
  }

  @override
  String get projects_clear => 'ล้างตัวกรอง';

  @override
  String projects_empty_search(String city) {
    return 'ไม่มีโครงการใน$cityที่ตรงกับตัวกรอง';
  }

  @override
  String get projects_elsewhere => 'โครงการใหม่ในเมืองอื่น';

  @override
  String furnishing_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'furnished': 'ครบ',
      'partly': 'บางส่วน',
      'other': 'ไม่มี',
    });
    return '$_temp0';
  }

  @override
  String quota_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {'foreign': 'ต่างชาติ', 'other': 'ไทย'});
    return '$_temp0';
  }

  @override
  String facing_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'n': 'เหนือ',
      'ne': 'ตะวันออกเฉียงเหนือ',
      'e': 'ตะวันออก',
      'se': 'ตะวันออกเฉียงใต้',
      's': 'ใต้',
      'sw': 'ตะวันตกเฉียงใต้',
      'w': 'ตะวันตก',
      'other': 'ตะวันตกเฉียงเหนือ',
    });
    return '$_temp0';
  }

  @override
  String listing_gone(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'rented': 'ห้องนี้มีผู้เช่าแล้ว',
      'sold': 'ห้องนี้ขายแล้ว',
      'other': 'เอเจนต์ยังไม่ได้ยืนยันห้องนี้ในช่วง 14 วันที่ผ่านมา',
    });
    return '$_temp0';
  }

  @override
  String listing_gone_short(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'rented': 'เช่าแล้ว',
      'sold': 'ขายแล้ว',
      'other': 'ยังไม่ยืนยันล่าสุด',
    });
    return '$_temp0';
  }

  @override
  String facility(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'lift': 'ลิฟต์',
      'pool': 'สระว่ายน้ำ',
      'gym': 'ฟิตเนส',
      'parking': 'ที่จอดรถ',
      'security': 'รปภ.',
      'shuttle': 'รถรับส่งฟรี',
      'other': 'อื่น ๆ',
    });
    return '$_temp0';
  }

  @override
  String project_kind(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'condo': 'คอนโด',
      'house': 'บ้านเดี่ยว',
      'other': 'ทาวน์โฮม',
    });
    return '$_temp0';
  }

  @override
  String sign_in_problem(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'email': 'พิมพ์อีเมล เช่น name@example.com',
      'robot': 'เราตรวจไม่ได้ว่าคุณเป็นคนจริง รอสักครู่แล้วลองใหม่',
      'often': 'ลองหลายครั้งเกินไปในชั่วโมงที่ผ่านมา ลองใหม่ภายหลัง',
      'wrong': 'รหัสไม่ถูกต้องหรือหมดอายุ ดูอีเมลฉบับล่าสุด',
      'other': 'ไม่สำเร็จ เป็นความผิดพลาดของเรา ลองใหม่ในอีกสักครู่',
    });
    return '$_temp0';
  }

  @override
  String country_name(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {'mm': 'เมียนมา', 'other': 'ไทย'});
    return '$_temp0';
  }

  @override
  String language_name(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'th': 'ไทย',
      'en': 'อังกฤษ',
      'my': 'พม่า',
      'zh': 'จีน',
      'ja': 'ญี่ปุ่น',
      'other': 'อื่นๆ',
    });
    return '$_temp0';
  }

  @override
  String get zoom_in => 'ซูมเข้า';

  @override
  String get zoom_out => 'ซูมออก';
}
