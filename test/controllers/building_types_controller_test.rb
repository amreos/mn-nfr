require "test_helper"

class BuildingTypesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @building_type = building_types(:one)
  end

  test "should get index" do
    get building_types_url, as: :json
    assert_response :success
  end

  test "should create building_type" do
    assert_difference("BuildingType.count") do
      post building_types_url, params: { building_type: { category: @building_type.category, cost_gold: @building_type.cost_gold, cost_metal: @building_type.cost_metal, cost_wood: @building_type.cost_wood, happiness_effect: @building_type.happiness_effect, max_level: @building_type.max_level, name: @building_type.name, population_capacity: @building_type.population_capacity, production_metal_per_hour: @building_type.production_metal_per_hour, production_wood_per_hour: @building_type.production_wood_per_hour, revenue_gold_per_hour: @building_type.revenue_gold_per_hour } }, as: :json
    end

    assert_response :created
  end

  test "should show building_type" do
    get building_type_url(@building_type), as: :json
    assert_response :success
  end

  test "should update building_type" do
    patch building_type_url(@building_type), params: { building_type: { category: @building_type.category, cost_gold: @building_type.cost_gold, cost_metal: @building_type.cost_metal, cost_wood: @building_type.cost_wood, happiness_effect: @building_type.happiness_effect, max_level: @building_type.max_level, name: @building_type.name, population_capacity: @building_type.population_capacity, production_metal_per_hour: @building_type.production_metal_per_hour, production_wood_per_hour: @building_type.production_wood_per_hour, revenue_gold_per_hour: @building_type.revenue_gold_per_hour } }, as: :json
    assert_response :success
  end

  test "should destroy building_type" do
    assert_difference("BuildingType.count", -1) do
      delete building_type_url(@building_type), as: :json
    end

    assert_response :no_content
  end
end
