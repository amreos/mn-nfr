require "test_helper"

class BuildingsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @building = buildings(:one)
  end

  test "should get index" do
    get buildings_url, as: :json
    assert_response :success
  end

  test "should create building" do
    assert_difference("Building.count") do
      post buildings_url, params: { building: { building_type_id: @building.building_type_id, city_id: @building.city_id, construction_finishes_at: @building.construction_finishes_at, last_collected_at: @building.last_collected_at, level: @building.level, x_coordinate: @building.x_coordinate, y_coordinate: @building.y_coordinate } }, as: :json
    end

    assert_response :created
  end

  test "should show building" do
    get building_url(@building), as: :json
    assert_response :success
  end

  test "should update building" do
    patch building_url(@building), params: { building: { building_type_id: @building.building_type_id, city_id: @building.city_id, construction_finishes_at: @building.construction_finishes_at, last_collected_at: @building.last_collected_at, level: @building.level, x_coordinate: @building.x_coordinate, y_coordinate: @building.y_coordinate } }, as: :json
    assert_response :success
  end

  test "should destroy building" do
    assert_difference("Building.count", -1) do
      delete building_url(@building), as: :json
    end

    assert_response :no_content
  end
end
