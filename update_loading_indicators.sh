#!/bin/bash

# Update loading indicators in all Dart files
grep -l -r --include="*.dart" "CircularProgressIndicator" --exclude-dir=".dart_tool" --exclude-dir="build" /Users/trushtivekariya/StudioProjects/my_news_app/lib | while read -r file; do
    echo "Updating $file"
    
    # Add import if not exists
    if ! grep -q "import 'package:news_app/features/presentation/widgets/loading_indicator.dart';" "$file"; then
        # Add import after the first import statement
        sed -i '' -e "1s/^import.*/&\nimport 'package:news_app\/features\/presentation\/widgets\/loading_indicator.dart';/" "$file"
    fi
    
    # Replace instances of CircularProgressIndicator with AppLoadingIndicator
    # Handle different formats and parameters
    sed -i '' 's/CircularProgressIndicator([^)]*)/AppLoadingIndicator()/g' "$file"
    sed -i '' 's/CircularProgressIndicator()/AppLoadingIndicator()/g' "$file"
    
    # Handle cases where CircularProgressIndicator is wrapped in a Center widget
    sed -i '' 's/Center(child: *CircularProgressIndicator([^)]*))/AppLoadingIndicator()/g' "$file"
    sed -i '' 's/Center(child: *CircularProgressIndicator())/AppLoadingIndicator()/g' "$file"
    
done

echo "All loading indicators have been updated!"
