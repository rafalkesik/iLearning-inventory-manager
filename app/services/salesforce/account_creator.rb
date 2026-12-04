require 'net/http'
require 'json'

module Salesforce
  SF_URL = 'https://orgfarm-45442dd762-dev-ed.develop.my.salesforce.com'
  SF_FETCH_PATH = '/services/data/v68.0/sobjects/Account/001fj00002MTyXlAAL'
  SF_ACCOUNT_PATH = '/services/data/v68.0/sobjects/Account'

  class AccountCreator
    def initialize(user, params)
      @user = user, @params = params
    end

    def call        
      uri = URI("#{SF_URL}#{SF_ACCOUNT_PATH}")

      req = Net::HTTP::Post.new(uri)
      req['Authorization'] = "Bearer #{ENV['SALESFORCE_ACCESS_TOKEN']}"
      req['Content-Type']  = 'application/json'
      req.body = {
        "Name": @params['company'],
      }.to_json

      res = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
        http.request(req)
      end

      JSON.parse(res.body)
    end
  end
end