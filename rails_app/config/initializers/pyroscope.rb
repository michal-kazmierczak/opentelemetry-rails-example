# frozen_string_literal: true

require 'pyroscope'

pyroscope_server_address = ENV.fetch("PYROSCOPE_SERVER_ADDRESS", "")

if pyroscope_server_address.present?
  Pyroscope.configure do |config|
    config.application_name = ENV.fetch("SERVICE_NAME", "my.rails.app") # replace this with some name for your application
    config.server_address = pyroscope_server_address
    # config.sample_rate = 100
    # config.detect_subprocesses = true
    # config.autoinstrument_rails = false
    # config.report_pid = true
    # config.oncpu = true

    config.tags = {
      "env" => Rails.env,
    #   # "hostname" => ENV["HOSTNAME"],
    }
    config.log_level = "info"
  end

  puts "Pyroscope started on host #{pyroscope_server_address}"
end
