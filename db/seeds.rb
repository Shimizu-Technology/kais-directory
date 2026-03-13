DirectoryEntry.destroy_all
SiteSetting.destroy_all

DirectoryEntry.create!([
  { language_name: "English", language_code: "en", phone_number: "+16710000001", keypress: 1, display_order: 1, active: true },
  { language_name: "Chamorro", language_code: "ch", phone_number: "+16710000002", keypress: 2, display_order: 2, active: true },
  { language_name: "Tagalog", language_code: "tl", phone_number: "+16710000003", keypress: 3, display_order: 3, active: true },
])

SiteSetting.create!([
  { key: "greeting", value: "Welcome to the medical directory. Please press the number for your preferred language." },
  { key: "practice_name", value: "Kai's Medical Practice" },
  { key: "admin_token", value: "kai-admin-2026" },
])

puts "Seeded #{DirectoryEntry.count} directory entries and #{SiteSetting.count} site settings."
