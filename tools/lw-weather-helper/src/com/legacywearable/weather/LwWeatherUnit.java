package com.legacywearable.weather;

import java.util.Locale;

/** Picks the starting temperature unit for the plugin's weather database. */
public final class LwWeatherUnit {
    static final int FAHRENHEIT = 0;
    static final int CELSIUS = 1;

    // Regions where Unicode CLDR uses Fahrenheit for weather.
    private static final String FAHRENHEIT_REGIONS = " US PR BS BZ KY PW ";

    private LwWeatherUnit() {}

    public static int defaultUnit() {
        try {
            return unitFor(Locale.getDefault());
        } catch (Throwable t) {
            return CELSIUS;
        }
    }

    static int unitFor(Locale locale) {
        // Android 14+ stores the user's temperature preference in the "mu" extension.
        String pref = locale.getUnicodeLocaleType("mu");
        if ("fahrenhe".equals(pref)) return FAHRENHEIT;
        if ("celsius".equals(pref)) return CELSIUS;
        String region = locale.getCountry().toUpperCase(Locale.ROOT);
        if (!region.isEmpty() && FAHRENHEIT_REGIONS.contains(" " + region + " ")) return FAHRENHEIT;
        return CELSIUS;
    }
}
