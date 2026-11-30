require 'test_helper'

class KeyPairTest < ActiveSupport::TestCase
  test 'generate! stores a matching Curve25519 key pair, Base64 encoded' do
    key_pair = KeyPair.generate!

    assert key_pair.persisted?
    private_key = RbNaCl::PrivateKey.new(Base64.strict_decode64(key_pair.private_key))
    assert_equal Base64.strict_decode64(key_pair.public_key), private_key.public_key.to_bytes
  end

  test 'generate! makes a new key pair every time' do
    assert_not_equal KeyPair.generate!.public_key, KeyPair.generate!.public_key
  end
end
