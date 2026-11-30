class KeyPairsController < ApplicationController
  before_action :authenticate

  def create
    key_pair = KeyPair.generate!

    render json: {
      public_key: key_pair.public_key
    }
  end

  def show
    sleep(5)
    key_pair = KeyPair.find_by_public_key(params[:id].gsub(/\.json$/, ''))

    render json: {
      public_key: key_pair.public_key,
      private_key: key_pair.private_key
    }
  end

  private

  # Constant-time comparison, and never an empty or missing secret.
  def authenticate
    secret = ENV['API_SECRET'].to_s
    given = request.authorization.to_s[/\ABearer (.+)\z/, 1] || params[:api_id].to_s

    authorized = secret.present? && ActiveSupport::SecurityUtils.secure_compare(given, secret)
    head :forbidden unless authorized
  end
end
