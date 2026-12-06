-- Extra autostart processes.
-- o.launch_on_start("my-service")

-- Night light from sunset to sunrise
o.launch_on_start(os.getenv("HOME") .. "/.local/bin/nightlight-schedule")
