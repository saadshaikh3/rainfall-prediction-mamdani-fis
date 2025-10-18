% This script reads the raw weather dataset,
% applies necessary transformations, and saves a cleaned version.

% Read the dataset
raw_data = readtable('weather_classification_data.csv');

% Convert Wind Speed from km/h to m/s (and clip to [0,20])
raw_data.WindSpeed = raw_data.WindSpeed * 0.27778;
raw_data.WindSpeed = min(max(raw_data.WindSpeed, 0), 20);

% Clip Humidity to [0,100]
raw_data.Humidity = min(max(raw_data.Humidity, 0), 100);

% Map Weather Type to Rainfall Intensity and add linguistic labels
linguistic_mapping = containers.Map({'Sunny', 'Cloudy', 'Rainy', 'Snowy'}, {'No Rain', 'Light Rain', 'Moderate Rain', 'Heavy Rain'});
raw_data.RainfallLinguistic = arrayfun(@(x) linguistic_mapping(char(x)), raw_data.WeatherType, 'UniformOutput', false);

% Keep only relevant columns
cleaned_data = raw_data(:, {'Temperature', 'Humidity', 'WindSpeed', 'AtmosphericPressure', 'RainfallLinguistic'});

% Clip Temperature (0-40)
cleaned_data.Temperature = min(max(cleaned_data.Temperature, 0), 40);

% Clip Atmospheric Pressure (950-1050 hPa)
cleaned_data.AtmosphericPressure = min(max(cleaned_data.AtmosphericPressure, 950), 1050);

% Select a random sample of 20 records for analysis
cleaned_data = cleaned_data(randperm(height(cleaned_data), 20), :);

% Save the cleaned data to CSV
writetable(cleaned_data, 'cleaned_weather_data.csv');

disp('Weather data preprocessing complete. Cleaned file saved as cleaned_weather_data.csv.');
