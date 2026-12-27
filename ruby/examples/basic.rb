# frozen_string_literal: true

# Credentials come from HITECHCLOUD_SENDER_KEY.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/sender"

client = HiTechCloudSender::Client.new
begin
  puts client.messages.list_messages.inspect
rescue HiTechCloudSender::Error => e
  warn "#{e.class}: #{e.message}"
end
