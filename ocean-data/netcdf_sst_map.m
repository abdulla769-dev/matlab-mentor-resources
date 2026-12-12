%% netcdf_sst_map.m — NetCDF ocean data to an honest map
% THE MATLAB MENTOR · Ocean & Earth Data
% Ocean data arrives as gridded arrays with metadata, fill values, and
% units. This script reads a NetCDF file and draws a sea-surface
% temperature map that labels its units and handles missing data.
%
% You need a NetCDF file with variables like: lat, lon, sst (names vary
% by provider — ncdisp shows you yours). Free sources: NOAA OISST,
% Copernicus Marine, NASA PO.DAAC.

%% 1. Inspect before you read
clc; clear all; close all;
file = 'sst_sample.nc';        % <-- your file here
ncdisp(file);                  % variables, dimensions, units, fill values

%% 2. Read variables (adjust names to your file)
lat = ncread(file, 'lat');
lon = ncread(file, 'lon');
sst = ncread(file, 'sst');     % may be [lon x lat x time]

% Take the first time slice if there's a time dimension:
if ndims(sst) == 3
    sst = sst(:, :, 1);
end
% NetCDF is usually [lon, lat]; contourf wants [lat, lon] grid orientation:
sst = double(sst)';

%% 3. Clean: fill values and impossible temperatures
% Check ncdisp output for _FillValue / scale_factor / add_offset.
% Many products store Kelvin: convert if values look like ~290.
if median(sst(~isnan(sst)), 'all') > 200
    sst = sst - 273.15;        % Kelvin -> Celsius
end
sst(sst < -5 | sst > 45) = NaN;   % land/fill/impossible -> NaN

%% 4. Map with honest labels
figure('Color', 'w');
contourf(lon, lat, sst, 20, 'LineColor', 'none');
cb = colorbar;
cb.Label.String = 'Sea surface temperature (°C)';
xlabel('Longitude'); ylabel('Latitude');
title('Sea Surface Temperature');
axis equal tight;
% Report-ready habits: units on the colorbar, NaN over land (not fake
% zeros), data source + date in your caption, exportgraphics 300 dpi.
exportgraphics(gcf, 'sst_map.png', 'Resolution', 300);
