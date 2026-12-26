// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get nav_rent => '借りる';

  @override
  String get nav_buy => '買う';

  @override
  String get nav_projects => '新築プロジェクト';

  @override
  String get nav_contact => 'お問い合わせ';

  @override
  String get nav_saved => '保存した物件';

  @override
  String get site_promise => 'ここにある物件は、まだ空いています。';

  @override
  String get site_rule => 'エージェントは少なくとも14日ごとに空室を確認します。確認がない物件は、確認されるまで検索に出ません。';

  @override
  String get site_sample => 'デザインのプレビューです。物件、建物、価格はすべて架空です。';

  @override
  String get site_station_source => '駅の位置 © OpenStreetMap contributors';

  @override
  String get site_explore => '探す';

  @override
  String site_copyright(String brand) {
    return '© 2026 $brand. All rights reserved.';
  }

  @override
  String get site_language => '言語';

  @override
  String site_change_city(String city) {
    return '$city。都市を変更';
  }

  @override
  String get failure_title => 'ページを読み込めませんでした';

  @override
  String get failure_advice => 'こちらの不具合です。もう一度試すと直ることがよくあります。';

  @override
  String get failure_retry => 'もう一度試す';

  @override
  String get not_found_title => 'このページは見つかりません';

  @override
  String get not_found_advice => 'リンクが古いか、入力に誤りがあるかもしれません。';

  @override
  String get not_found_home => 'トップページへ';

  @override
  String get a_month => '/月';

  @override
  String listing_lead(int bedrooms, String size, String deal, String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': 'の近く', 'other': ''});
    String _temp1 = intl.Intl.pluralLogic(
      bedrooms,
      locale: localeName,
      other: '寝室$bedrooms',
      zero: 'ワンルーム',
    );
    String _temp2 = intl.Intl.selectLogic(deal, {'rent': '賃貸', 'other': '売買'});
    return '$place$_temp0、$_temp1、$size㎡、$_temp2';
  }

  @override
  String price_per_sqm(String price) {
    return '1㎡あたり $price';
  }

  @override
  String deposit_months(int months) {
    return '保証金($monthsか月分)';
  }

  @override
  String advance_months(int months) {
    return '前払い家賃($monthsか月分)';
  }

  @override
  String get agent_fee => '仲介手数料';

  @override
  String get no_agent_fee => 'なし';

  @override
  String get move_in_total => '入居時の支払い';

  @override
  String get deposit_returns => '保証金は退去時に、修繕費を差し引いて返金されます。';

  @override
  String get booking_deposit => '予約金';

  @override
  String down_payment(int percent) {
    return '頭金($percent%)';
  }

  @override
  String down_payment_usual(int percent) {
    return '頭金($percent%の場合)';
  }

  @override
  String get full_price => '価格の全額';

  @override
  String get monthly_loan => '毎月の返済(目安)';

  @override
  String monthly_loan_how(int years, String rate) {
    return '期間$years年、金利$rate%のローンの場合。';
  }

  @override
  String get ask_agent_short => 'エージェントに確認';

  @override
  String terms_rent(int deposit, int advance) {
    String _temp0 = intl.Intl.pluralLogic(
      deposit,
      locale: localeName,
      other: '保証金$depositか月',
      zero: '保証金なし',
    );
    return '$_temp0、前払い$advanceか月';
  }

  @override
  String terms_loan(int percent, String monthly) {
    return '頭金$percent%、毎月約$monthly';
  }

  @override
  String get size => '広さ';

  @override
  String size_value(String size) {
    return '$size㎡';
  }

  @override
  String get bedrooms => '寝室';

  @override
  String bedrooms_value(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
      zero: 'ワンルーム',
    );
    return '$_temp0';
  }

  @override
  String get bathrooms => 'バスルーム';

  @override
  String get floor => '階';

  @override
  String floor_value(int floor, int total) {
    return '$total階建ての$floor階';
  }

  @override
  String get floor_unknown => 'エージェントに確認';

  @override
  String get furnishing => '家具';

  @override
  String get pets => 'ペット';

  @override
  String get pets_yes => '可';

  @override
  String get pets_no => '不可';

  @override
  String get built => '築年';

  @override
  String get lease => '最短契約期間';

  @override
  String lease_value(int months) {
    return '$monthsか月';
  }

  @override
  String get quota => '所有枠';

  @override
  String get facing => '主な窓の向き';

  @override
  String get nearest_stations => '最寄り駅';

  @override
  String get nearest_shopping_center => '最寄りのショッピングセンター';

  @override
  String metres_value(int metres) {
    return '$metres m';
  }

  @override
  String get straight_line => '直線距離です。実際に歩く距離はこれより長くなります。';

  @override
  String get similar_homes => '近くの似た物件';

  @override
  String get chat_on_line => 'LINEで連絡する';

  @override
  String get line_id => 'LINE ID';

  @override
  String get send_enquiry => '問い合わせる';

  @override
  String bedrooms_short(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '寝室$count',
      zero: 'ワンルーム',
    );
    return '$_temp0';
  }

  @override
  String bathrooms_short(int count) {
    return 'バス$count';
  }

  @override
  String floor_short(int floor) {
    return '$floor階';
  }

  @override
  String to_station(int metres, String station) {
    return '$stationまで$metres m';
  }

  @override
  String all_photos(int count) {
    return '写真を見る($count枚)';
  }

  @override
  String get close_photos => '写真を閉じる';

  @override
  String photo_of(int number, int total) {
    return '$total枚中$number枚目';
  }

  @override
  String get verified => '本人確認済み';

  @override
  String speaks(String languages) {
    return '対応言語: $languages';
  }

  @override
  String get in_building => '建物での位置';

  @override
  String above_floors(int below, int above) {
    return '下に$below階、上に$above階';
  }

  @override
  String see_building(String building) {
    return '$buildingの物件をすべて見る';
  }

  @override
  String get loan_title => 'ローンを組む場合';

  @override
  String get loan_down => '頭金';

  @override
  String loan_down_value(int percent, String amount) {
    return '$percent%($amount)';
  }

  @override
  String get loan_years => '返済期間';

  @override
  String loan_years_value(int count) {
    return '$count年';
  }

  @override
  String get loan_rate => '金利';

  @override
  String loan_rate_value(String rate) {
    return '年$rate%';
  }

  @override
  String get loan_borrowed => '借入額';

  @override
  String get loan_interest => '利息の合計';

  @override
  String get loan_estimate => '固定金利での概算です。実際の金利、手数料、限度額は銀行が決めます。';

  @override
  String confirmed_days(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days日前に確認済み',
      one: '昨日確認済み',
      zero: '本日確認済み',
    );
    return '$_temp0';
  }

  @override
  String get no_photo => '写真はまだありません';

  @override
  String get next_photo => '次の写真';

  @override
  String get previous_photo => '前の写真';

  @override
  String get independent_agent => '個人エージェント';

  @override
  String in_district(String district, String city) {
    return '$city $district';
  }

  @override
  String get place => '場所';

  @override
  String get no_place => '見つかりません。地区名か駅名をお試しください。';

  @override
  String get deal_rent => '借りる';

  @override
  String get deal_sale => '買う';

  @override
  String get any => '指定なし';

  @override
  String get budget => '予算';

  @override
  String up_to(String price) {
    return '$priceまで';
  }

  @override
  String get any_price => '指定なし';

  @override
  String show_results(int count) {
    return '$count件を表示';
  }

  @override
  String homes_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件、すべて空室確認済み',
      zero: '条件に合う物件はありません',
    );
    return '$_temp0';
  }

  @override
  String anywhere(String city) {
    return '$city全域';
  }

  @override
  String bedrooms_option(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '寝室3以上',
      two: '寝室2',
      one: '寝室1',
      zero: 'ワンルーム',
    );
    return '$_temp0';
  }

  @override
  String get sort_by => '並べ替え';

  @override
  String get sort_confirmed => '確認が新しい順';

  @override
  String get sort_price_low => '価格が安い順';

  @override
  String get sort_price_high => '価格が高い順';

  @override
  String get sort_size => '広い順';

  @override
  String get empty_title => 'すべての条件に合う物件はありません';

  @override
  String get empty_advice => 'いまのところ、条件に合う確認済みの物件はここにありません。';

  @override
  String get empty_action => 'ほかの条件をすべて外す';

  @override
  String empty_under(String price) {
    return '$priceまでの物件はここにありません';
  }

  @override
  String empty_lowest(String price) {
    return 'ほかの条件に合う物件の最低価格は$priceです。';
  }

  @override
  String raise_budget(String price) {
    return '予算を$priceに上げる';
  }

  @override
  String get map_label => '条件に合う物件の地図';

  @override
  String pin_label(String building, int count) {
    return '$building、$count件';
  }

  @override
  String get next_homes => '次の20件';

  @override
  String get show_list => 'リスト';

  @override
  String get show_map => '地図';

  @override
  String search_heading(String deal, String where, int stops, String place, String city) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: '$placeから$stops駅以内',
      zero: '$placeの近く',
    );
    String _temp1 = intl.Intl.selectLogic(where, {
      'station': '$_temp0',
      'line': '$place沿線',
      'mall': '$placeの近く',
      'anywhere': '$city',
      'other': '$place',
    });
    String _temp2 = intl.Intl.selectLogic(deal, {'rent': '賃貸物件', 'other': '売り物件'});
    return '$_temp1の$_temp2';
  }

  @override
  String get place_example => '地区、駅、商業施設、建物';

  @override
  String get place_example_no_trains => '地区、商業施設、建物';

  @override
  String get buildings => '建物';

  @override
  String place_with_stops(String place, int stops) {
    return '$place、$stops駅';
  }

  @override
  String get budget_rent => '毎月の家賃の上限';

  @override
  String get budget_sale => '購入価格の上限';

  @override
  String get more_filters => 'ほかの条件';

  @override
  String get filters => '条件';

  @override
  String more_used(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件使用中',
      zero: 'なし',
    );
    return '$_temp0';
  }

  @override
  String get show_nearby => '合う物件はまだありません。近い物件を見る';

  @override
  String get close => '閉じる';

  @override
  String get commute => '電車で行ける範囲';

  @override
  String stops_option(int stops) {
    String _temp0 = intl.Intl.pluralLogic(stops, locale: localeName, other: '$stops駅', zero: 'この駅');
    return '$_temp0';
  }

  @override
  String get clear_filters => '条件をすべて外す';

  @override
  String remove_filter(String name) {
    return '条件を外す: $name';
  }

  @override
  String get districts => '地区';

  @override
  String get shopping_centers => 'ショッピングセンター';

  @override
  String whole_line(String line) {
    return '$lineの全線';
  }

  @override
  String get updating => '更新中…';

  @override
  String get extra_name_min_size => '広さ';

  @override
  String get extra_name_min_bathrooms => 'バスルーム';

  @override
  String get extra_name_furnishing => '家具';

  @override
  String get extra_name_min_floor => '階';

  @override
  String get extra_name_pets => 'ペット';

  @override
  String get extra_name_max_lease => '最短契約期間';

  @override
  String get extra_name_quota => '所有枠';

  @override
  String get extra_name_built_after => '築年';

  @override
  String get extra_name_max_metres => '駅までの距離';

  @override
  String extra_min_size(String value) {
    return '$value㎡以上';
  }

  @override
  String extra_min_bathrooms(String value) {
    return 'バスルーム$value以上';
  }

  @override
  String extra_furnishing(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'furnished': '家具付き',
      'partly': '一部家具付き',
      'other': '家具なし',
    });
    return '$_temp0';
  }

  @override
  String extra_min_floor(String value) {
    return '$value階以上';
  }

  @override
  String get extra_pets => 'ペット可';

  @override
  String extra_max_lease(String value) {
    return '$valueか月から';
  }

  @override
  String extra_quota(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {'foreign': '外国人枠', 'other': 'タイ人枠'});
    return '$_temp0';
  }

  @override
  String extra_built_after(String value) {
    return '$value年以降に完成';
  }

  @override
  String extra_max_metres(String value) {
    return '駅まで$value m以内';
  }

  @override
  String get save => '保存';

  @override
  String get saved => '保存済み';

  @override
  String line_about(String home) {
    return 'LINE: $homeについて聞く';
  }

  @override
  String home_headline(String city) {
    return '$cityで、本当に空いている物件を探す';
  }

  @override
  String get home_promise => 'ここにある物件はすべて、この14日間にエージェントが空室を確認しています。';

  @override
  String get next_home => '次の物件';

  @override
  String get latest => '確認されたばかりの物件';

  @override
  String get commute_title => '何駅まで乗れますか?';

  @override
  String get commute_how => '毎日使う駅を選んでください。行ける範囲の物件を数えます。';

  @override
  String get commute_from => '通う駅';

  @override
  String get commute_ride => '乗車の長さ';

  @override
  String commute_stops(int stops) {
    String _temp0 = intl.Intl.pluralLogic(
      stops,
      locale: localeName,
      other: '$stops駅',
      zero: '駅から徒歩',
    );
    return '$_temp0';
  }

  @override
  String homes_to_rent(int count) {
    return '件の賃貸物件';
  }

  @override
  String homes_to_buy(int count) {
    return '件の売り物件';
  }

  @override
  String get commute_show => '物件を表示';

  @override
  String get busiest_buildings => '物件が多い建物';

  @override
  String building_place(int floors, String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': 'の近く', 'other': ''});
    return '$floors階建て、$place$_temp0';
  }

  @override
  String homes_count(int count) {
    return '$count件';
  }

  @override
  String building_from(String price) {
    return '家賃 $priceから';
  }

  @override
  String see_all_homes(int count) {
    return '$count件をすべて見る';
  }

  @override
  String get popular_stations => '人気の駅';

  @override
  String get popular_districts => '人気の地区';

  @override
  String get browse_districts => '地区から探す';

  @override
  String from_price(String price) {
    return '$priceから';
  }

  @override
  String get popular_searches => '人気の検索';

  @override
  String get by_station => '駅から';

  @override
  String get by_budget => '予算から';

  @override
  String get by_bedrooms => '寝室数から';

  @override
  String get by_district => '地区から';

  @override
  String get facilities => '設備';

  @override
  String projects_title(String city) {
    return '$cityの新築プロジェクト';
  }

  @override
  String get projects_how => 'デベロッパーが販売する新築のコンドミニアムと住宅です。運営チームが少なくとも30日ごとに、販売中であることを確認します。';

  @override
  String project_from(String price) {
    return '$priceから';
  }

  @override
  String get project_ready => '入居できます';

  @override
  String project_ready_in(String month) {
    return '$month完成予定';
  }

  @override
  String get project_still_built => '建設中';

  @override
  String get project_type => '種類';

  @override
  String get project_ready_name => '入居時期';

  @override
  String projects_empty(String city) {
    return '現在、$cityに新築プロジェクトはありません';
  }

  @override
  String see_all_projects(int count) {
    return '$count件をすべて見る';
  }

  @override
  String project_lead(String kind, String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': 'の近く', 'other': ''});
    return '$place$_temp0の$kind';
  }

  @override
  String project_confirmed(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '販売中であることを$days日前に確認済み',
      one: '販売中であることを昨日確認済み',
      zero: '販売中であることを本日確認済み',
    );
    return '$_temp0';
  }

  @override
  String get project_developer => 'デベロッパー';

  @override
  String project_bedrooms_same(int fewest) {
    String _temp0 = intl.Intl.pluralLogic(
      fewest,
      locale: localeName,
      other: '寝室$fewest',
      zero: 'ワンルーム',
    );
    return '$_temp0';
  }

  @override
  String project_bedrooms_range(int fewest, int most) {
    String _temp0 = intl.Intl.pluralLogic(
      fewest,
      locale: localeName,
      other: '寝室$fewest',
      zero: 'ワンルーム',
    );
    return '$_temp0〜$most';
  }

  @override
  String project_size_range(String from, String to) {
    return '$from〜$to㎡';
  }

  @override
  String get project_homes => '総戸数';

  @override
  String get project_floors => '階数';

  @override
  String get project_district => '地区';

  @override
  String get project_foreigners => '外国籍の方';

  @override
  String get project_foreigners_yes => '購入できます';

  @override
  String get project_about => 'プロジェクトについて';

  @override
  String get project_plan => '支払いの流れ';

  @override
  String get project_plan_how => '最も安い住戸の場合です。予約金は通常、価格に含まれます。最終的な条件はデベロッパーが決めます。';

  @override
  String get project_booking => '予約金';

  @override
  String project_down(int percent) {
    return '頭金($percent%)';
  }

  @override
  String project_rest(int percent) {
    return '入居時($percent%)';
  }

  @override
  String get project_rest_how => '自己資金または銀行のローンで支払います。';

  @override
  String project_later(int percent) {
    return '入居後($percent%)';
  }

  @override
  String project_later_free(int months, String amount) {
    return 'デベロッパーに$monthsか月で分割払い。無利息で、月に約$amountです。';
  }

  @override
  String project_later_rate(int months, String rate) {
    return 'デベロッパーに$monthsか月で分割払い。利息は年$rate%です。';
  }

  @override
  String project_later_open(int months) {
    return 'デベロッパーに$monthsか月で分割払い。利息はお問い合わせください。';
  }

  @override
  String get project_ask => 'このプロジェクトについて聞く';

  @override
  String project_others(String city) {
    return '$cityのほかの新築プロジェクト';
  }

  @override
  String get nav_account => 'アカウント';

  @override
  String get nav_compare => '物件を比べる';

  @override
  String get nav_agents => 'エージェントの方へ';

  @override
  String site_powered_by(String name) {
    return '開発 $name';
  }

  @override
  String get site_policies => 'ご確認ください:';

  @override
  String get site_notice => 'お知らせ';

  @override
  String page_changed(String date) {
    return '最終更新: $date';
  }

  @override
  String get page_draft => '初版です。このページは、まだ弁護士の確認を受けていません。';

  @override
  String get account_title => 'アカウント';

  @override
  String signed_in_as(String email) {
    return '$email でログイン中';
  }

  @override
  String get sign_in_title => 'ログイン';

  @override
  String get sign_in_how => '物件や検索条件を保存できます。メールでコードを送るので、パスワードは要りません。';

  @override
  String get account_email => 'メールアドレス';

  @override
  String get send_code => 'コードを送る';

  @override
  String get sending_code => '送信中…';

  @override
  String get account_privacy => 'メールアドレス、保存した内容、送ったメッセージをお預かりします。すべてダウンロードまたは削除できます。';

  @override
  String code_sent(String email) {
    return '$email にコードを送りました。1時間有効です。';
  }

  @override
  String get sign_in_code => '6桁のコード';

  @override
  String get sign_in => 'ログイン';

  @override
  String get signing_in => 'ログイン中…';

  @override
  String get other_email => '別のメールアドレスを使う';

  @override
  String get sign_out => 'ログアウト';

  @override
  String get saved_homes_empty => '物件のハートを押すと、ここに保存されます。';

  @override
  String saved_homes_hidden(int count) {
    return '保存した物件のうち$count件は、エージェントが再確認するまで表示されません。';
  }

  @override
  String get find_homes => '物件を探す';

  @override
  String get saved_searches => '保存した検索';

  @override
  String get saved_searches_empty => '検索を保存すると、あとで開いたり、新着のお知らせを受け取ったりできます。';

  @override
  String get email_new_homes => '新着をメールで受け取る';

  @override
  String get remove => '削除';

  @override
  String remove_named(String name) {
    return '削除: $name';
  }

  @override
  String get sent_enquiries => '送ったメッセージ';

  @override
  String get sent_enquiries_empty => 'ログイン中にエージェントへ送ったメッセージがここに表示されます。';

  @override
  String get home_hidden => '現在表示されていない物件';

  @override
  String get account_data => 'あなたのデータ';

  @override
  String get account_data_how => 'お預かりしている情報をすべてダウンロード、または削除できます。';

  @override
  String get download_data => 'データをダウンロード';

  @override
  String get delete_account => 'アカウントを削除';

  @override
  String narrower_bedrooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '寝室3以上',
      two: '寝室2',
      one: '寝室1',
      zero: 'ワンルーム',
    );
    return '$_temp0';
  }

  @override
  String with_bedrooms(String heading, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '寝室3以上',
      two: '寝室2',
      one: '寝室1',
      zero: 'ワンルーム',
    );
    return '$heading（$_temp0）';
  }

  @override
  String with_budget(String heading, String price) {
    return '$heading（$priceまで）';
  }

  @override
  String narrower_searches(String place) {
    return '$placeのほかの条件で探す';
  }

  @override
  String widen_stops(int stops) {
    return '$stops駅以内まで広げる';
  }

  @override
  String get save_search => 'この検索を保存';

  @override
  String get email_me => '条件に合う新着物件をメールで知らせる。いつでも停止できます。';

  @override
  String get search_saved => '検索を保存しました';

  @override
  String get see_saved_searches => '保存した検索を見る';

  @override
  String get searches_full => '保存した検索が30件あります。先に1件削除してください。';

  @override
  String get save_failed => '検索を保存できませんでした。1分ほどしてからお試しください。';

  @override
  String get compare => '比べる';

  @override
  String get compare_full => '一度に比べられるのは3件までです';

  @override
  String get compare_tray => '比べる物件';

  @override
  String compare_homes(int count) {
    return '$count件を比べる';
  }

  @override
  String get compare_clear => 'クリア';

  @override
  String get compare_title => '物件を比べる';

  @override
  String get compare_empty => '「比べる」に3件までチェックを入れると、ここに並びます。';

  @override
  String get compare_price => '価格';

  @override
  String get compare_per_sqm => '1㎡あたりの価格';

  @override
  String get compare_station => '最寄り駅';

  @override
  String get compare_best => '最安';

  @override
  String compare_remove(String home) {
    return '$homeを外す';
  }

  @override
  String get compare_advance => '前払い家賃';

  @override
  String get compare_deposit => '保証金';

  @override
  String get loan_change => 'ローンの条件を変える';

  @override
  String place_away(String place, int metres) {
    return '$place、$metres m';
  }

  @override
  String get something_wrong => 'このページに誤りがありますか?';

  @override
  String get commute_whole => 'すべての路線を表示';

  @override
  String get commute_closer => '拡大する';

  @override
  String get train_lines => '路線';

  @override
  String building_lead(String where, int metres, String place, int floors, String year) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'station': '$placeから$metres m',
      'other': '$place',
    });
    return '$_temp0、$floors階建て、$year年完成';
  }

  @override
  String get rent_range => '家賃';

  @override
  String get sale_range => '販売価格';

  @override
  String price_range(String from, String to) {
    return '$from〜$to';
  }

  @override
  String get none_to_rent => '現在、賃貸はありません';

  @override
  String get none_for_sale => '現在、売り物件はありません';

  @override
  String get lift_title => 'エレベーターで見る';

  @override
  String get lift_how => 'エレベーターをドラッグするか、矢印キーで動かします。明かりのある階に空室があります。';

  @override
  String floor_homes(int floor, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '空室$count件',
      zero: '空室なし',
    );
    return '$floor階、$_temp0';
  }

  @override
  String building_all_homes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '空室全$count件',
      zero: '現在、空室はありません',
    );
    return '$_temp0';
  }

  @override
  String building_empty(String place) {
    return '$place周辺のほかの建物にあるかもしれません。';
  }

  @override
  String homes_nearby(String where, String place) {
    String _temp0 = intl.Intl.selectLogic(where, {'station': 'の近く', 'other': ''});
    return '$place$_temp0の物件を見る';
  }

  @override
  String get to_buy => '売り物件';

  @override
  String get floor_on_request => '階はお問い合わせください';

  @override
  String get lit_floors => '空室のある階';

  @override
  String go_to_floor(int floor) {
    return '$floor階へ';
  }

  @override
  String get projects_clear => '絞り込みを解除';

  @override
  String projects_empty_search(String city) {
    return '$cityに、条件に合うプロジェクトはありません';
  }

  @override
  String get projects_elsewhere => 'ほかの都市の新築プロジェクト';

  @override
  String furnishing_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'furnished': '家具付き',
      'partly': '一部家具付き',
      'other': '家具なし',
    });
    return '$_temp0';
  }

  @override
  String quota_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {'foreign': '外国人枠', 'other': 'タイ人枠'});
    return '$_temp0';
  }

  @override
  String facing_value(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'n': '北',
      'ne': '北東',
      'e': '東',
      'se': '南東',
      's': '南',
      'sw': '南西',
      'w': '西',
      'other': '北西',
    });
    return '$_temp0';
  }

  @override
  String listing_gone(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'rented': 'この物件は成約済みです。',
      'sold': 'この物件は売却済みです。',
      'other': 'この14日間、エージェントによる空室確認がありません。',
    });
    return '$_temp0';
  }

  @override
  String listing_gone_short(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'rented': '成約済み',
      'sold': '売却済み',
      'other': '最近の確認なし',
    });
    return '$_temp0';
  }

  @override
  String facility(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'lift': 'エレベーター',
      'pool': 'プール',
      'gym': 'ジム',
      'parking': '駐車場',
      'security': '警備員',
      'shuttle': '無料シャトルバス',
      'other': 'その他',
    });
    return '$_temp0';
  }

  @override
  String project_kind(String value) {
    String _temp0 = intl.Intl.selectLogic(value, {
      'condo': 'コンドミニアム',
      'house': '一戸建て',
      'other': 'タウンハウス',
    });
    return '$_temp0';
  }

  @override
  String sign_in_problem(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'email': 'name@example.com のようにメールアドレスを入力してください。',
      'robot': '人による操作か確認できませんでした。少し待ってからもう一度お試しください。',
      'often': 'この1時間の試行回数が多すぎます。しばらくしてからお試しください。',
      'wrong': 'コードが違うか、期限が切れています。最新のメールを確認してください。',
      'other': '処理できませんでした。こちらの不具合です。1分ほどしてからお試しください。',
    });
    return '$_temp0';
  }

  @override
  String country_name(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {'mm': 'ミャンマー', 'other': 'タイ'});
    return '$_temp0';
  }

  @override
  String language_name(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'th': 'タイ語',
      'en': '英語',
      'my': 'ビルマ語',
      'zh': '中国語',
      'ja': '日本語',
      'other': 'その他',
    });
    return '$_temp0';
  }

  @override
  String get zoom_in => '拡大';

  @override
  String get zoom_out => '縮小';
}
