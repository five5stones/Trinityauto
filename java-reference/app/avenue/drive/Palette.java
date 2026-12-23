package app.avenue.drive;

import android.graphics.Color;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* loaded from: classes.dex */
final class Palette {
    private static final Palette AMBER;
    static final String CUSTOM = "CUSTOM";
    private static final Palette GLACIER;
    private static final Palette LAVENDER;
    static final Palette MINT;
    static final List<Palette> PRESETS;
    final int accent;
    final int base;
    final int button;
    final int card;
    final int colour;
    final int edge;
    final String id;
    final String label;
    final int mapButton;

    static {
        Palette palette = new Palette("MINT", "Mint", -15723239, -15063765, -13615805, -14405320, -15392471, -7019050);
        MINT = palette;
        Palette palette2 = new Palette("AMBER", "Amber", -15133165, -14015459, -12042186, -13160924, -14541802, -12665);
        AMBER = palette2;
        Palette palette3 = new Palette("GLACIER", "Glacier", -15722976, -15062983, -13351331, -14404020, -15260617, -5712129);
        GLACIER = palette3;
        Palette palette4 = new Palette("LAVENDER", "Lavender", -15264736, -14147273, -12305832, -13292728, -14542031, -2176513);
        LAVENDER = palette4;
        PRESETS = Collections.unmodifiableList(Arrays.asList(palette, palette2, palette3, palette4));
    }

    private Palette(String str, String str2, int i, int i2, int i3, int i4, int i5, int i6) {
        this.id = str;
        this.label = str2;
        this.base = i;
        this.card = i2;
        this.edge = i3;
        this.button = i4;
        this.mapButton = i5;
        this.colour = i6;
        this.accent = isCustom() ? readableAccent(i6, i4) : i6;
    }

    static Palette fromPreference(String str, int i) {
        if (CUSTOM.equals(str)) {
            return custom(i);
        }
        for (Palette palette : PRESETS) {
            if (palette.id.equals(str)) {
                return palette;
            }
        }
        return MINT;
    }

    static Palette custom(int i) {
        int i2 = i | (-16777216);
        Palette palette = MINT;
        return new Palette(CUSTOM, "Custom colour", mix(palette.base, i2, 0.06f), mix(palette.card, i2, 0.12f), mix(palette.edge, i2, 0.18f), mix(palette.button, i2, 0.15f), mix(palette.mapButton, i2, 0.12f), i2);
    }

    boolean isCustom() {
        return CUSTOM.equals(this.id);
    }

    boolean matches(Palette palette) {
        return this.id.equals(palette.id) && this.colour == palette.colour;
    }

    private static int readableAccent(int i, int i2) {
        double dLuminance = luminance(i2);
        while ((luminance(i) + 0.05d) / (0.05d + dLuminance) < 4.5d) {
            i = mix(i, -1, 0.12f);
        }
        return i;
    }

    private static double luminance(int i) {
        return (linear(Color.red(i)) * 0.2126d) + (linear(Color.green(i)) * 0.7152d) + (linear(Color.blue(i)) * 0.0722d);
    }

    private static double linear(int i) {
        double d = i / 255.0d;
        return d <= 0.04045d ? d / 12.92d : Math.pow((d + 0.055d) / 1.055d, 2.4d);
    }

    static int mix(int i, int i2, float f) {
        return Color.rgb(Math.round(Color.red(i) + ((Color.red(i2) - Color.red(i)) * f)), Math.round(Color.green(i) + ((Color.green(i2) - Color.green(i)) * f)), Math.round(Color.blue(i) + ((Color.blue(i2) - Color.blue(i)) * f)));
    }
}
