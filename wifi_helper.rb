require "rqrcode"
require "chunky_png"


wifi_name = "HomeWiFi"
wifi_password = "12345678"
wifi_type = "WPA"

puts "=== Wi-Fi помощник ==="
puts "1 - Показать пароль"
puts "2 - Создать QR-код для гостя"
puts "3 - Выход"

choice = gets.chomp

if choice == "1"
  puts "Название Wi-Fi: #{wifi_name}"
  puts "Пароль: #{wifi_password}"

elsif choice == "2"
  wifi_qr_text = "WIFI:T:#{wifi_type};S:#{wifi_name};P:#{wifi_password};;"

qr = RQRCode::QRCode.new(wifi_qr_text)

png = qr.as_png(
  size: 400,
  border_modules: 4
)

IO.binwrite("wifi_qr.png", png.to_s)

puts "QR-код создан."
puts "Файл: wifi_qr.png"
elsif choice == "3"
  puts "Выход"

else
  puts "Неизвестная кoманда."
end





