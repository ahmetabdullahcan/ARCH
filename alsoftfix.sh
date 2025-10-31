mkdir -p ~/.config
nano ~/.config/alsoft.conf

[general]
drivers = pulse,alsa
frequency = 48000
period_size = 1024
periods = 4

[pulse]
allow-moves = false
fix-rate = true
