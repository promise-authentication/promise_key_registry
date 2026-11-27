require 'test_helper'

class KeyPairsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @old = ENV['API_SECRET']
    @secret = 'world'
    ENV['API_SECRET'] = @secret
  end
  teardown do
    ENV['API_SECRET'] = @old
  end

  def auth(secret = @secret) = { 'Authorization' => "Bearer #{secret}" }

  test 'refuses a missing or wrong secret' do
    post '/key_pairs'
    assert_response :forbidden

    post '/key_pairs', headers: auth('wrong')
    assert_response :forbidden

    post '/api/foo/key_pairs'
    assert_response :forbidden
  end

  test 'refuses everything when no secret is configured' do
    ENV['API_SECRET'] = ''

    post '/key_pairs', headers: auth('')
    assert_response :forbidden

    post '/api/key_pairs'
    assert_response :not_found
  end

  test 'full circle with the secret in the Authorization header' do
    post '/key_pairs', headers: auth
    assert_response :success

    key_pair = KeyPair.last

    json = JSON.parse(response.body)
    assert_equal key_pair.public_key, json['public_key']
    assert_equal ['public_key'].sort, json.keys.sort

    ping = Time.now
    get "/key_pairs/#{CGI.escape json['public_key']}.json", headers: auth
    pong = Time.now

    assert_equal (pong-ping).round, 5
    assert_response :success
    json = JSON.parse(response.body)
    assert_equal key_pair.public_key, json['public_key']
    assert_equal key_pair.private_key, json['private_key']
    assert_equal ['public_key', 'private_key'].sort, json.keys.sort
  end

  test 'the legacy path with the secret still works during the switch' do
    post "/api/#{@secret}/key_pairs"
    assert_response :success
  end

  test 'the secret is filtered from logged parameters' do
    filter = ActiveSupport::ParameterFilter.new(Rails.application.config.filter_parameters)
    assert_equal '[FILTERED]', filter.filter('api_id' => @secret)['api_id']
  end
end
