#!/usr/bin/env ruby
require 'xcodeproj'

# Open the project
project_path = 'ios/Runner.xcodeproj'
project = Xcodeproj::Project.open(project_path)

# Get the main group
main_group = project.main_group['Runner']

# Check if GoogleService-Info.plist already exists
unless main_group.files.find { |f| f.path == 'GoogleService-Info.plist' }
  # Add the file reference
  file_ref = main_group.new_reference('GoogleService-Info.plist')

  # Add to all targets
  project.targets.each do |target|
    if target.name == 'Runner'
      target.resources_build_phase.add_file_reference(file_ref)
    end
  end

  # Save the project
  project.save
  puts "✅ Successfully added GoogleService-Info.plist to Xcode project"
else
  puts "ℹ️ GoogleService-Info.plist already exists in project"
end