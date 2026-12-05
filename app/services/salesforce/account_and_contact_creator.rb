require 'net/http'
require 'json'

module Salesforce
  SF_URL = 'https://orgfarm-45442dd762-dev-ed.develop.my.salesforce.com'
  SF_FETCH_PATH = '/services/data/v68.0/sobjects/Account/001fj00002MTyXlAAL'
  SF_ACCOUNT_PATH = '/services/data/v68.0/sobjects/Account'
  SF_COMPOSITE_PATH = '/services/data/v68.0/composite/'

  class AccountAndContactCreator
    def initialize(user, params)
      @user = user, @params = params
    end

    def call
      uri = URI("#{SF_URL}#{SF_COMPOSITE_PATH}")
      req = build_request(uri)
      res =
        Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
          http.request(req)
        end

      { success: res.is_a?(Net::HTTPSuccess),
        response: JSON.parse(res.body) }
    end

    private

      def build_request(uri)
        req = Net::HTTP::Post.new(uri)
        req['Authorization'] = "Bearer #{ENV['SALESFORCE_ACCESS_TOKEN']}"
        req['Content-Type']  = 'application/json'
        req.body = body.to_json

        req
      end

      def body
        {
          "allOrNone": true,
          "compositeRequest": [{
              "method": "POST",
              "referenceId": "NewAccount",
              "url": "/services/data/v68.0/sobjects/Account/",
              "body": {
                  "Name": @params['company']
              }
          },{
              "method": "POST",
              "referenceId": "NewContact",
              "url": "/services/data/v68.0/sobjects/Contact/",
              "body": {
                  "AccountId": "@{NewAccount.id}",
                  "FirstName": @params['first_name'],
                  "LastName": @params['last_name'],
                  "Email": @params['email']
              }
          }]
        }
      end
  end
end