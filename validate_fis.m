% This script loads the cleaned weather dataset,
% extracts input values, runs them through the FIS,
% and compares predicted outputs with expected values.

% Load the cleaned dataset
cleaned_data = readtable('cleaned_weather_data.csv');

% Extract input variables (Temperature, Humidity, AtmosphericPressure, WindSpeed)
input_values = [cleaned_data.Temperature, cleaned_data.Humidity, cleaned_data.AtmosphericPressure, cleaned_data.WindSpeed];

% Load the FIS system
fis = readfis('RainfallPrediction_Sys3');

% Run FIS on the extracted inputs
predicted_outputs = evalfis(fis, input_values);

% Define linguistic mapping for Rainfall Intensity
linguistic_labels = strings(size(predicted_outputs));
for i = 1:length(predicted_outputs)
    if predicted_outputs(i) <= 7.5                                                % 5 for sys1 and sys2. 7.5 for sys3.
        linguistic_labels(i) = "No Rain";
    elseif predicted_outputs(i) > 7.5 && predicted_outputs(i) <= 22.5               % 5 && 15 for sys1. 5 && 25 for sys2. 7.5 & 22.5 for sys3
        linguistic_labels(i) = "Light Rain";
    elseif predicted_outputs(i) > 22.5 && predicted_outputs(i) <= 37.5                  % 15 && 35 for sys1 and sys2. 22.5 & 37.5 for sys3 
        linguistic_labels(i) = "Moderate Rain";
    else
        linguistic_labels(i) = "Heavy Rain";
    end
end

% Append predicted outputs and linguistic labels to the dataset
cleaned_data.PredictedRainfall = predicted_outputs;
cleaned_data.PredictedRainfallLinguistic = linguistic_labels;

% Compare predicted vs expected labels and create a new boolean column
cleaned_data.CorrectlyPredicted = strcmp(cleaned_data.RainfallLinguistic, cleaned_data.PredictedRainfallLinguistic);

% Save results to a new CSV file for comparison
writetable(cleaned_data, 'fis_validation_results_sys3_som.csv');

disp('FIS validation complete. Results saved in fis_validation_results_sys_defuzzifer.csv.');
