require 'test_helper'

class ApplicationControllerTest < ActionDispatch::IntegrationTest
  test 'the root answers without a secret and reveals nothing' do
    get '/'

    assert_response :success
    assert_equal({ 'hello' => 'World' }, JSON.parse(response.body))
  end
end
