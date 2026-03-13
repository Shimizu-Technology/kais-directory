class TwimlController < ApplicationController
  # POST /twiml/incoming — Twilio calls this when someone dials the number
  def incoming
    entries = DirectoryEntry.where(active: true).order(:display_order)
    greeting = SiteSetting.find_by(key: 'greeting')&.value ||
               "Please press the number for your preferred language."

    response = Twilio::TwiML::VoiceResponse.new
    gather = Twilio::TwiML::Gather.new(
      num_digits: '1',
      action: "#{base_url}/twiml/route",
      method: 'POST'
    )
    gather.say(message: greeting, voice: 'alice')
    entries.each do |entry|
      gather.say(message: "Press #{entry.keypress} for #{entry.language_name}.", voice: 'alice')
    end
    response.append(gather)
    response.say(message: "We did not receive your input. Goodbye.", voice: 'alice')

    render xml: response.to_s
  end

  # POST /twiml/route — Twilio sends the pressed digit here
  def route
    digit = params[:Digits]
    entry = DirectoryEntry.find_by(keypress: digit.to_i, active: true)

    response = Twilio::TwiML::VoiceResponse.new

    if entry
      response.say(message: "Connecting you now. Please hold.", voice: 'alice')
      response.dial(number: entry.phone_number)
    else
      response.say(message: "Invalid selection. Please try again.", voice: 'alice')
      response.redirect("#{base_url}/twiml/incoming", method: 'POST')
    end

    render xml: response.to_s
  end

  private

  def base_url
    ENV.fetch('BASE_URL', request.base_url)
  end
end
