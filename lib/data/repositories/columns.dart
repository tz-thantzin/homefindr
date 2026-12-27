/// PostgREST select lists. `ours:theirs` renames a column or relation in the response.
abstract final class Columns {
  static const String station = 'id,name_en,name_th,lat,lon';
  static const String area = 'id,name_en,name_th';
  static const String photo = 'path,alt_en,alt_th,placeholder_colour';

  static const String building =
      'id,name_en,name_th,city_id,station_id,lat,lon,metres_to_station,floors,units_per_floor,'
      'built_in,facilities,crown,glazing,metres_to_shopping_center,'
      'area:areas($area),center:shopping_centers($area)';

  static const String buildingWithStation = '$building,station:stations($station)';

  static const String property =
      'id,slug,deal,status,confirmed_at,price,bedrooms,bathrooms,size_sqm,furnishing,pets_allowed,'
      'floor,facing,quota,advance_months,deposit_months,agent_fee,minimum_lease_months,'
      'booking_deposit,down_payment_percent,'
      'photos:listing_photos($photo),building:buildings($buildingWithStation),'
      'contact:agents(shown_line)';

  static const String propertyWithAgent =
      '$property,agent:agents(name,languages,verified_at,agency:agencies(name))';

  static const String project =
      'id,slug,name_en,name_th,kind,city_id,lat,lon,price_from,sells_to_foreigners,is_ready,'
      'confirmed_at,about,facilities,developer,bedrooms_from,bedrooms_to,size_from,size_to,homes,'
      'floors,ready_on,booking_fee,down_payment_percent,installment_percent,installment_months,'
      'installment_interest,area:areas($area),photos:project_photos($photo)';
}
