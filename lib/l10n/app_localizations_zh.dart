// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get nav_rent => '租房';

  @override
  String get nav_buy => '买房';

  @override
  String get nav_projects => '新楼盘';

  @override
  String get nav_contact => '联系我们';

  @override
  String get nav_saved => '收藏的房源';

  @override
  String get site_promise => '这里能看到的房源，都还能租或买到。';

  @override
  String get site_rule => '经纪人至少每 14 天确认一次房源。未确认的房源会从搜索中移除，直到再次确认。';

  @override
  String get site_sample => '设计预览。这里的房源、楼宇和价格均为虚构。';

  @override
  String get site_station_source => '车站位置 © OpenStreetMap 贡献者。';

  @override
  String get site_explore => '浏览';

  @override
  String site_copyright(String brand) {
    return '© 2026 $brand。保留所有权利。';
  }

  @override
  String get site_language => '语言';

  @override
  String site_change_city(String city) {
    return '$city。更换城市';
  }

  @override
  String get failure_title => '页面未能加载';

  @override
  String get failure_advice => '这是我们的问题，重试通常即可解决。';

  @override
  String get failure_retry => '重试';

  @override
  String get not_found_title => '该地址没有页面';

  @override
  String get not_found_advice => '链接可能已失效或输入有误。';

  @override
  String get not_found_home => '返回首页';

  @override
  String get a_month => '每月';

  @override
  String listing_lead(int bedrooms, String size, String deal, String where, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      bedrooms,
      locale: localeName,
      other: '$bedrooms 间卧室',
      zero: '开间',
    );
    String _temp1 = intl.Intl.selectLogic(where, {'station': '近 $place', 'other': '位于 $place'});
    String _temp2 = intl.Intl.selectLogic(deal, {'rent': '出租', 'other': '出售'});
    return '$_temp0，$size 平方米，$_temp1，$_temp2';
  }

  @override
  String price_per_sqm(String price) {
    return '每平方米 $price';
  }

  @override
  String deposit_months(int months) {
    String _temp0 = intl.Intl.pluralLogic(months, locale: localeName, other: '$months 个月');
    return '押金，$_temp0';
  }

  @override
  String advance_months(int months) {
    String _temp0 = intl.Intl.pluralLogic(months, locale: localeName, other: '$months 个月');
    return '预付租金，$_temp0';
  }

  @override
  String get agent_fee => '中介费';

  @override
  String get no_agent_fee => '无';

  @override
  String get move_in_total => '入住总费用';

  @override
  String get deposit_returns => '退租时退还押金，扣除损坏费用。';

  @override
  String get booking_deposit => '预订定金';

  @override
  String down_payment(int percent) {
    return '首付 $percent%';
  }

  @override
  String down_payment_usual(int percent) {
    return '首付（按 $percent% 计算）';
  }

  @override
  String get full_price => '总价';

  @override
  String get monthly_loan => '每月约';

  @override
  String monthly_loan_how(int years, String rate) {
    return '按 $years 年期、利率 $rate% 的贷款计算。';
  }

  @override
  String get ask_agent_short => '咨询经纪人';

  @override
  String terms_rent(int deposit, int advance) {
    String _temp0 = intl.Intl.pluralLogic(
      deposit,
      locale: localeName,
      other: '押金 $deposit 个月',
      zero: '免押金',
    );
    String _temp1 = intl.Intl.pluralLogic(advance, locale: localeName, other: '预付 $advance 个月');
    return '$_temp0，$_temp1';
  }

  @override
  String terms_loan(int percent, String monthly) {
    return '首付 $percent%，每月约 $monthly';
  }

  @override
  String get size => '面积';

  @override
  String size_value(String size) {
    return '$size 平方米';
  }

  @override
  String get bedrooms => '卧室';

  @override
  String bedrooms_value(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count', zero: '开间');
    return '$_temp0';
  }

  @override
  String get bathrooms => '浴室';

  @override
  String get floor => '楼层';

  @override
  String floor_value(int floor, int total) {
    return '$floor / 共 $total 层';
  }

  @override
  String get floor_unknown => '咨询经纪人';

  @override
  String get furnishing => '家具';

  @override
  String get pets => '宠物';

  @override
  String get pets_yes => '允许';

  @override
  String get pets_no => '不允许';

  @override
  String get built => '建成年份';

  @override
  String get lease => '最短租期';

  @override
  String lease_value(int months) {
    return '$months 个月';
  }

  @override
  String get quota => '产权配额';

  @override
  String get facing => '主窗朝向';

  @override
  String get nearest_stations => '最近的车站';

  @override
  String get nearest_shopping_center => '最近的购物中心';

  @override
  String metres_value(int metres) {
    return '$metres 米';
  }

  @override
  String get straight_line => '按直线距离计算，实际步行距离更长。';

  @override
  String get similar_homes => '附近的类似房源';

  @override
  String get chat_on_line => '用 LINE 聊天';

  @override
  String get line_id => 'LINE ID';

  @override
  String get send_enquiry => '发送咨询';

  @override
  String bedrooms_short(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 卧', zero: '开间');
    return '$_temp0';
  }

  @override
  String bathrooms_short(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 卫');
    return '$_temp0';
  }

  @override
  String floor_short(int floor) {
    return '$floor 楼';
  }

  @override
  String to_station(int metres, String station) {
    return '距 $station $metres 米';
  }

  @override
  String all_photos(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '查看全部 $count 张照片');
    return '$_temp0';
  }

  @override
  String get close_photos => '关闭照片';

  @override
  String photo_of(int number, int total) {
    return '第 $number 张，共 $total 张';
  }

  @override
  String get verified => '身份已核实';

  @override
  String speaks(String languages) {
    return '会说$languages';
  }

  @override
  String get in_building => '所在楼宇';

  @override
  String above_floors(int below, int above) {
    return '下方 $below 层，上方 $above 层';
  }

  @override
  String see_building(String building) {
    return '查看 $building 的全部房源';
  }

  @override
  String get loan_title => '贷款费用估算';

  @override
  String get loan_down => '首付';

  @override
  String loan_down_value(int percent, String amount) {
    return '$percent%（$amount）';
  }

  @override
  String get loan_years => '贷款年限';

  @override
  String loan_years_value(int count) {
    return '$count 年';
  }

  @override
  String get loan_rate => '利率';

  @override
  String loan_rate_value(String rate) {
    return '每年 $rate%';
  }

  @override
  String get loan_borrowed => '贷款金额';

  @override
  String get loan_interest => '利息总额';

  @override
  String get loan_estimate => '按固定利率估算。实际利率、费用和额度由银行决定。';

  @override
  String confirmed_days(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days 天前已确认',
      one: '昨天已确认',
      zero: '今天已确认',
    );
    return '$_temp0';
  }

  @override
  String get no_photo => '暂无照片';

  @override
  String get next_photo => '下一张';

  @override
  String get previous_photo => '上一张';

  @override
  String get independent_agent => '独立经纪人';

  @override
  String in_district(String district, String city) {
    return '$city$district';
  }

  @override
  String get place => '位置';

  @override
  String get no_place => '没有匹配结果，请尝试区域或车站。';

  @override
  String get deal_rent => '租房';

  @override
  String get deal_sale => '买房';

  @override
  String get any => '不限';

  @override
  String get budget => '预算';

  @override
  String up_to(String price) {
    return '不超过 $price';
  }

  @override
  String get any_price => '价格不限';

  @override
  String show_results(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '查看 $count 套房源');
    return '$_temp0';
  }

  @override
  String homes_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 套房源，均已确认可租售',
      zero: '没有匹配的房源',
    );
    return '$_temp0';
  }

  @override
  String anywhere(String city) {
    return '$city全部区域';
  }

  @override
  String bedrooms_option(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '3 间或以上',
      two: '2 间卧室',
      one: '1 间卧室',
      zero: '开间',
    );
    return '$_temp0';
  }

  @override
  String get sort_by => '排序';

  @override
  String get sort_confirmed => '最近确认';

  @override
  String get sort_price_low => '价格从低到高';

  @override
  String get sort_price_high => '价格从高到低';

  @override
  String get sort_size => '面积从大到小';

  @override
  String get empty_title => '没有符合全部条件的房源';

  @override
  String get empty_advice => '目前没有已确认且符合所有筛选条件的房源。';

  @override
  String get empty_action => '移除其他所有筛选条件';

  @override
  String empty_under(String price) {
    return '这里没有不超过 $price 的房源';
  }

  @override
  String empty_lowest(String price) {
    return '符合其余条件的最低价格为 $price。';
  }

  @override
  String raise_budget(String price) {
    return '将预算提高到 $price';
  }

  @override
  String get map_label => '匹配房源地图';

  @override
  String pin_label(String building, int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 套房源');
    return '$building，$_temp0';
  }

  @override
  String get next_homes => '再看 20 套';

  @override
  String get show_list => '列表';

  @override
  String get show_map => '地图';

  @override
  String search_heading(String deal, String where, int stops, String place, String city) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: ' $stops 站以内',
      zero: '附近',
    );
    String _temp1 = intl.Intl.selectLogic(where, {
      'station': '$place$_temp0',
      'line': '$place沿线',
      'mall': '$place附近',
      'anywhere': '$city',
      'other': '$place',
    });
    String _temp2 = intl.Intl.selectLogic(deal, {'rent': '出租房源', 'other': '出售房源'});
    return '$_temp1的$_temp2';
  }

  @override
  String get place_example => '区域、车站、商场或楼宇';

  @override
  String get place_example_no_trains => '区域、商场或楼宇';

  @override
  String get buildings => '楼宇';

  @override
  String place_with_stops(String place, int stops) {
    String _temp0 = intl.Intl.pluralLogic(stops, locale: localeName, other: '$stops 站');
    return '$place，$_temp0';
  }

  @override
  String get budget_rent => '每月最高预算';

  @override
  String get budget_sale => '最高预算';

  @override
  String get more_filters => '更多筛选';

  @override
  String get filters => '筛选';

  @override
  String more_used(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已用 $count 项',
      zero: '无',
    );
    return '$_temp0';
  }

  @override
  String get show_nearby => '暂无匹配，看看相近的房源';

  @override
  String get close => '关闭';

  @override
  String get commute => '乘车距离';

  @override
  String stops_option(int stops) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: '$stops 站',
      zero: '就在车站',
    );
    return '$_temp0';
  }

  @override
  String get clear_filters => '清除全部筛选';

  @override
  String remove_filter(String name) {
    return '移除筛选：$name';
  }

  @override
  String get districts => '区域';

  @override
  String get shopping_centers => '购物中心';

  @override
  String whole_line(String line) {
    return '$line全线';
  }

  @override
  String get updating => '正在更新…';

  @override
  String get extra_name_min_size => '面积';

  @override
  String get extra_name_min_bathrooms => '浴室';

  @override
  String get extra_name_furnishing => '家具';

  @override
  String get extra_name_min_floor => '楼层';

  @override
  String get extra_name_pets => '宠物';

  @override
  String get extra_name_max_lease => '最短租期';

  @override
  String get extra_name_quota => '产权配额';

  @override
  String get extra_name_built_after => '楼龄';

  @override
  String get extra_name_max_metres => '到车站的距离';

  @override
  String extra_min_size(String value) {
    return '$value 平方米以上';
  }

  @override
  String extra_min_bathrooms(String value) {
    return '$value 间浴室以上';
  }

  @override
  String extra_furnishing(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'furnished': '家具齐全',
      'partly': '部分家具',
      'other': '无家具',
    });
    return '$_temp0';
  }

  @override
  String extra_min_floor(String value) {
    return '$value 楼以上';
  }

  @override
  String get extra_pets => '允许宠物';

  @override
  String extra_max_lease(String value) {
    return '$value 个月起租';
  }

  @override
  String extra_quota(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {'foreign': '外国人配额', 'other': '泰国人配额'});
    return '$_temp0';
  }

  @override
  String extra_built_after(String value) {
    return '$value 年或之后建成';
  }

  @override
  String extra_max_metres(String value) {
    return '距车站 $value 米以内';
  }

  @override
  String get save => '收藏';

  @override
  String get saved => '已收藏';

  @override
  String line_about(String home) {
    return 'LINE：咨询 $home';
  }

  @override
  String home_headline(String city) {
    return '在$city找到真正可入住的家';
  }

  @override
  String get home_promise => '这里的每套房源都在过去 14 天内由经纪人确认。';

  @override
  String get next_home => '下一套';

  @override
  String get latest => '刚刚确认';

  @override
  String get commute_title => '您愿意坐多远的车？';

  @override
  String get commute_how => '选择您每天前往的车站，我们会统计可到达范围内的房源。';

  @override
  String get commute_from => '您的车站';

  @override
  String get commute_ride => '最远乘车';

  @override
  String commute_stops(int stops) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: '$stops 站',
      zero: '从车站步行',
    );
    return '$_temp0';
  }

  @override
  String homes_to_rent(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '套出租房源');
    return '$_temp0';
  }

  @override
  String homes_to_buy(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '套出售房源');
    return '$_temp0';
  }

  @override
  String get commute_show => '查看这些房源';

  @override
  String get busiest_buildings => '房源最多的楼宇';

  @override
  String building_place(int floors, String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': '近', 'other': '位于'});
    return '$floors 层，$_temp0 $place';
  }

  @override
  String homes_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count 套房源');
    return '$_temp0';
  }

  @override
  String building_from(String price) {
    return '租金 $price 起';
  }

  @override
  String see_all_homes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '查看全部 $count 套房源');
    return '$_temp0';
  }

  @override
  String get popular_stations => '热门车站';

  @override
  String get popular_districts => '热门区域';

  @override
  String get browse_districts => '按区域浏览';

  @override
  String from_price(String price) {
    return '$price 起';
  }

  @override
  String get popular_searches => '热门搜索';

  @override
  String get by_station => '按车站';

  @override
  String get by_budget => '按预算';

  @override
  String get by_bedrooms => '按卧室';

  @override
  String get by_district => '按区域';

  @override
  String get facilities => '设施';

  @override
  String projects_title(String city) {
    return '$city的新楼盘';
  }

  @override
  String get projects_how => '由开发商直接销售的新公寓和住宅。我们的团队至少每 30 天确认一次每个楼盘。';

  @override
  String project_from(String price) {
    return '$price 起';
  }

  @override
  String get project_ready => '可立即入住';

  @override
  String project_ready_in(String month) {
    return '$month交房';
  }

  @override
  String get project_still_built => '仍在建设中';

  @override
  String get project_type => '类型';

  @override
  String get project_ready_name => '交房';

  @override
  String projects_empty(String city) {
    return '$city目前没有新楼盘';
  }

  @override
  String see_all_projects(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '查看全部 $count 个楼盘');
    return '$_temp0';
  }

  @override
  String project_lead(String kind, String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': '近', 'other': '位于'});
    return '$_temp0 $place的$kind';
  }

  @override
  String project_confirmed(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days 天前确认在售',
      one: '昨天确认在售',
      zero: '今天确认在售',
    );
    return '$_temp0';
  }

  @override
  String get project_developer => '开发商';

  @override
  String project_bedrooms_same(int fewest) {
    String _temp0 = intl.Intl.pluralLogic(
      fewest,
      locale: localeName,
      other: '$fewest 间卧室',
      zero: '开间',
    );
    return '$_temp0';
  }

  @override
  String project_bedrooms_range(int fewest, int most) {
    String _temp0 = intl.Intl.pluralLogic(fewest, locale: localeName, other: '$fewest', zero: '开间');
    String _temp1 = intl.Intl.pluralLogic(most, locale: localeName, other: '$most 间卧室');
    return '$_temp0至 $_temp1';
  }

  @override
  String project_size_range(String from, String to) {
    return '$from 至 $to 平方米';
  }

  @override
  String get project_homes => '楼盘总户数';

  @override
  String get project_floors => '楼层数';

  @override
  String get project_district => '区域';

  @override
  String get project_foreigners => '外国买家';

  @override
  String get project_foreigners_yes => '可以购买';

  @override
  String get project_about => '楼盘介绍';

  @override
  String get project_plan => '付款方式';

  @override
  String get project_plan_how => '以最便宜的户型计算。预订费通常包含在房价内，最终条款由开发商决定。';

  @override
  String get project_booking => '预订费';

  @override
  String project_down(int percent) {
    return '首付 $percent%';
  }

  @override
  String project_rest(int percent) {
    return '入住时 $percent%';
  }

  @override
  String get project_rest_how => '自有资金或银行贷款。';

  @override
  String project_later(int percent) {
    return '入住后 $percent%';
  }

  @override
  String project_later_free(int months, String amount) {
    return '$months 个月内付给开发商，每月约 $amount，免息。';
  }

  @override
  String project_later_rate(int months, String rate) {
    return '$months 个月内付给开发商，年利率 $rate%。';
  }

  @override
  String project_later_open(int months) {
    return '$months 个月内付给开发商。利息请咨询我们。';
  }

  @override
  String get project_ask => '咨询此楼盘';

  @override
  String project_others(String city) {
    return '$city的更多新楼盘';
  }

  @override
  String get nav_account => '账户';

  @override
  String get nav_compare => '房源对比';

  @override
  String get nav_agents => '经纪人入口';

  @override
  String site_powered_by(String name) {
    return '由 $name 提供支持';
  }

  @override
  String get site_policies => '请阅读：';

  @override
  String get site_notice => '通知';

  @override
  String page_changed(String date) {
    return '最后更新：$date';
  }

  @override
  String get page_draft => '初版。律师尚未审核此页面。';

  @override
  String get account_title => '您的账户';

  @override
  String signed_in_as(String email) {
    return '当前登录：$email';
  }

  @override
  String get sign_in_title => '登录';

  @override
  String get sign_in_how => '收藏房源和搜索条件。我们会通过电子邮件发送验证码，无需密码。';

  @override
  String get account_email => '电子邮箱';

  @override
  String get send_code => '发送验证码到邮箱';

  @override
  String get sending_code => '正在发送…';

  @override
  String get account_privacy => '我们会保存您的邮箱地址、收藏内容和您发送的消息。您可以随时下载或全部删除。';

  @override
  String code_sent(String email) {
    return '验证码已发送至 $email，一小时内有效。';
  }

  @override
  String get sign_in_code => '六位验证码';

  @override
  String get sign_in => '登录';

  @override
  String get signing_in => '正在登录…';

  @override
  String get other_email => '使用其他邮箱';

  @override
  String get sign_out => '退出登录';

  @override
  String get saved_homes_empty => '点击房源上的心形图标即可收藏到这里。';

  @override
  String saved_homes_hidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 套收藏的房源暂时隐藏，待经纪人再次确认后显示。',
    );
    return '$_temp0';
  }

  @override
  String get find_homes => '查找房源';

  @override
  String get saved_searches => '保存的搜索';

  @override
  String get saved_searches_empty => '保存搜索，方便再次查看或接收新房源通知。';

  @override
  String get email_new_homes => '通过邮件接收新房源';

  @override
  String get remove => '移除';

  @override
  String remove_named(String name) {
    return '移除：$name';
  }

  @override
  String get sent_enquiries => '您发送的消息';

  @override
  String get sent_enquiries_empty => '登录后发送给经纪人的消息会显示在这里。';

  @override
  String get home_hidden => '目前未展示的房源';

  @override
  String get account_data => '您的数据';

  @override
  String get account_data_how => '下载我们保存的有关您的全部信息，或将其全部删除。';

  @override
  String get download_data => '下载我的数据';

  @override
  String get delete_account => '删除我的账户';

  @override
  String narrower_bedrooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '3 间或以上卧室',
      two: '2 间卧室',
      one: '1 间卧室',
      zero: '开间',
    );
    return '$_temp0';
  }

  @override
  String with_bedrooms(String heading, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '3 间或以上卧室',
      two: '2 间卧室',
      one: '1 间卧室',
      zero: '开间',
    );
    return '$heading：$_temp0';
  }

  @override
  String with_budget(String heading, String price) {
    return '$heading，不超过 $price';
  }

  @override
  String narrower_searches(String place) {
    return '$place 的更多搜索';
  }

  @override
  String widen_stops(int stops) {
    String _temp0 = intl.Intl.pluralLogic(stops, locale: localeName, other: '扩大到 $stops 站以内');
    return '$_temp0';
  }

  @override
  String get save_search => '保存此搜索';

  @override
  String get email_me => '有新的匹配房源时发邮件通知我。我可以随时取消。';

  @override
  String get search_saved => '搜索已保存';

  @override
  String get see_saved_searches => '查看保存的搜索';

  @override
  String get searches_full => '您已保存 30 个搜索。请先移除一个。';

  @override
  String get save_failed => '搜索未能保存。请稍后再试。';

  @override
  String get compare => '对比';

  @override
  String get compare_full => '一次最多可对比三套房源';

  @override
  String get compare_tray => '待对比的房源';

  @override
  String compare_homes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '对比 $count 套房源');
    return '$_temp0';
  }

  @override
  String get compare_clear => '清除';

  @override
  String get compare_title => '房源对比';

  @override
  String get compare_empty => '勾选最多三套房源的“对比”，它们会并排显示在这里。';

  @override
  String get compare_price => '价格';

  @override
  String get compare_per_sqm => '每平方米价格';

  @override
  String get compare_station => '最近的车站';

  @override
  String get compare_best => '最低';

  @override
  String compare_remove(String home) {
    return '移除 $home';
  }

  @override
  String get compare_advance => '预付租金';

  @override
  String get compare_deposit => '押金';

  @override
  String get loan_change => '调整贷款';

  @override
  String place_away(String place, int metres) {
    return '$place，$metres 米';
  }

  @override
  String get something_wrong => '此页面信息有误？';

  @override
  String get commute_whole => '显示全部线路';

  @override
  String get commute_closer => '放大查看';

  @override
  String get train_lines => '轨道线路';

  @override
  String building_lead(String where, int metres, String place, int floors, String year) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'station': '距 $place $metres 米',
      'other': '位于 $place',
    });
    return '$_temp0，共 $floors 层，建于 $year 年';
  }

  @override
  String get rent_range => '租金';

  @override
  String get sale_range => '售价';

  @override
  String price_range(String from, String to) {
    return '$from 至 $to';
  }

  @override
  String get none_to_rent => '目前没有出租房源';

  @override
  String get none_for_sale => '目前没有出售房源';

  @override
  String get lift_title => '乘电梯看房';

  @override
  String get lift_how => '拖动电梯或使用方向键。亮灯的楼层有可选房源。';

  @override
  String floor_homes(int floor, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 套可选房源',
      zero: '暂无可选房源',
    );
    return '$floor 层，$_temp0';
  }

  @override
  String building_all_homes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '全部 $count 套可选房源',
      one: '$count 套可选房源',
      zero: '目前没有可选房源',
    );
    return '$_temp0';
  }

  @override
  String building_empty(String place) {
    return '$place 附近的其他楼宇可能有房源。';
  }

  @override
  String homes_nearby(String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': '$place 附近', 'other': '$place 内'});
    return '查看$_temp0的房源';
  }

  @override
  String get to_buy => '出售';

  @override
  String get floor_on_request => '楼层请咨询';

  @override
  String get lit_floors => '有房源的楼层';

  @override
  String go_to_floor(int floor) {
    return '前往 $floor 层';
  }

  @override
  String get projects_clear => '清除筛选';

  @override
  String projects_empty_search(String city) {
    return '$city 没有符合这些条件的楼盘';
  }

  @override
  String get projects_elsewhere => '其他城市的新楼盘';

  @override
  String furnishing_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'furnished': '家具齐全',
      'partly': '部分家具',
      'other': '无家具',
    });
    return '$_temp0';
  }

  @override
  String quota_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {'foreign': '外国人', 'other': '泰国人'});
    return '$_temp0';
  }

  @override
  String facing_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'n': '北',
      'ne': '东北',
      'e': '东',
      'se': '东南',
      's': '南',
      'sw': '西南',
      'w': '西',
      'other': '西北',
    });
    return '$_temp0';
  }

  @override
  String listing_gone(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'rented': '该房源已出租。',
      'sold': '该房源已售出。',
      'other': '经纪人在过去 14 天内未确认该房源。',
    });
    return '$_temp0';
  }

  @override
  String listing_gone_short(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'rented': '已出租',
      'sold': '已售出',
      'other': '近期未确认',
    });
    return '$_temp0';
  }

  @override
  String facility(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'lift': '电梯',
      'pool': '泳池',
      'gym': '健身房',
      'parking': '停车场',
      'security': '保安',
      'shuttle': '免费接驳车',
      'other': '其他',
    });
    return '$_temp0';
  }

  @override
  String project_kind(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {'condo': '公寓', 'house': '独栋住宅', 'other': '联排别墅'});
    return '$_temp0';
  }

  @override
  String sign_in_problem(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'email': '请输入电子邮箱地址，例如 name@example.com。',
      'robot': '我们无法确认您是真人。请稍后再试。',
      'often': '过去一小时内尝试次数过多。请稍后再试。',
      'wrong': '验证码错误或已过期。请查看最新的邮件。',
      'other': '操作未成功。这是我们的问题，请稍后再试。',
    });
    return '$_temp0';
  }

  @override
  String country_name(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {'mm': '缅甸', 'other': '泰国'});
    return '$_temp0';
  }

  @override
  String language_name(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'th': '泰语',
      'en': '英语',
      'my': '缅甸语',
      'zh': '中文',
      'ja': '日语',
      'other': '其他',
    });
    return '$_temp0';
  }

  @override
  String get zoom_in => '放大';

  @override
  String get zoom_out => '缩小';
}
