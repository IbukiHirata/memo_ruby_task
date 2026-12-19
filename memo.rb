require "csv"

HEADER = ["作成日時", "タイトル", "本文"].freeze

# 1 か 2 が入力されるまで聞き直す
mode = nil
until [1, 2].include?(mode)
  puts "1 → 新規作成 / 2 → 既存ファイルに追記"
  mode = gets.to_i
  puts "不正な値です。1 か 2 を入力してください。" unless [1, 2].include?(mode)
end

puts "タイトルを入力してください:"
title = gets.chomp
puts "本文を入力してください:"
body = gets.chomp

# 新規は "w"（上書き）、追記は "a"
CSV.open("memo.csv", mode == 1 ? "w" : "a") do |csv|
  csv << HEADER if mode == 1
  csv << [Time.now.strftime("%Y-%m-%d %H:%M"), title, body]
end

puts "保存しました → memo.csv"
