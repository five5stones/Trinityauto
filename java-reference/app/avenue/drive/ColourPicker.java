package app.avenue.drive;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import java.util.Locale;
import java.util.function.IntConsumer;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
final class ColourPicker {
    private static final Pattern HEX = Pattern.compile("#?[0-9a-fA-F]{6}");
    private static final int TEXT = -788490;
    private final Context context;
    private final float density;
    private ColourField field;
    private EditText hex;
    private final float[] hsv;
    private SeekBar hue;
    private final IntConsumer onColour;
    private LinearLayout preview;
    private TextView previewAction;
    private TextView previewTitle;
    private int selectedColour;
    private boolean updatingHex;

    ColourPicker(Context context, int i, IntConsumer intConsumer) {
        float[] fArr = new float[3];
        this.hsv = fArr;
        this.context = context;
        this.onColour = intConsumer;
        this.density = context.getResources().getDisplayMetrics().density;
        this.selectedColour = i;
        Color.colorToHSV(i, fArr);
    }

    void show() {
        int i = this.context.getResources().getConfiguration().screenWidthDp >= 520 ? 1 : 0;
        ScrollView scrollView = new ScrollView(this.context);
        LinearLayout linearLayoutColumn = column();
        linearLayoutColumn.setOrientation(i ^ 1);
        linearLayoutColumn.setPadding(dp(20.0f), dp(8.0f), dp(20.0f), dp(8.0f));
        linearLayoutColumn.setFocusableInTouchMode(true);
        scrollView.addView(linearLayoutColumn);
        LinearLayout linearLayoutColumn2 = column();
        linearLayoutColumn2.addView(label("Saturation and brightness", 13, TEXT), size(-1, 27));
        this.field = new ColourField(this.context);
        linearLayoutColumn2.addView(this.field, size(-1, this.context.getResources().getConfiguration().screenHeightDp < 355 ? 112 : 146));
        linearLayoutColumn2.addView(label("Hue", 13, TEXT), size(-1, 24));
        SeekBar seekBarCreateHueSlider = createHueSlider();
        this.hue = seekBarCreateHueSlider;
        linearLayoutColumn2.addView(seekBarCreateHueSlider, size(-1, 44));
        LinearLayout linearLayoutColumn3 = column();
        linearLayoutColumn3.addView(label("Hex colour", 13, TEXT), size(-1, 27));
        EditText editText = new EditText(this.context);
        this.hex = editText;
        editText.setTextSize(16.0f);
        this.hex.setSingleLine(true);
        this.hex.setTypeface(Typeface.MONOSPACE);
        this.hex.setInputType(524289);
        this.hex.setImeOptions(268435462);
        this.hex.setHint("#RRGGBB");
        this.hex.setContentDescription("Hex colour");
        linearLayoutColumn3.addView(this.hex, size(-1, 48));
        TextView textViewLabel = label("Dashboard preview", 13, TEXT);
        LinearLayout.LayoutParams size = size(-1, 27);
        size.topMargin = dp(8.0f);
        linearLayoutColumn3.addView(textViewLabel, size);
        LinearLayout linearLayoutColumn4 = column();
        this.preview = linearLayoutColumn4;
        linearLayoutColumn4.setPadding(dp(10.0f), dp(4.0f), dp(10.0f), dp(8.0f));
        TextView textViewLabel2 = label("Now playing", 13, TEXT);
        this.previewTitle = textViewLabel2;
        this.preview.addView(textViewLabel2, size(-1, 26));
        TextView textViewLabel3 = label("Play", 14, TEXT);
        this.previewAction = textViewLabel3;
        textViewLabel3.setGravity(17);
        this.preview.addView(this.previewAction, size(-1, 36));
        linearLayoutColumn3.addView(this.preview, size(-1, -2));
        if (i != 0) {
            linearLayoutColumn.addView(linearLayoutColumn2, new LinearLayout.LayoutParams(0, -2, 1.6f));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams.setMarginStart(dp(14.0f));
            linearLayoutColumn.addView(linearLayoutColumn3, layoutParams);
        } else {
            linearLayoutColumn.addView(linearLayoutColumn2, size(-1, -2));
            LinearLayout.LayoutParams size2 = size(-1, -2);
            size2.topMargin = dp(8.0f);
            linearLayoutColumn.addView(linearLayoutColumn3, size2);
        }
        this.hex.setText(hexString(this.selectedColour));
        this.hex.addTextChangedListener(new TextWatcher() { // from class: app.avenue.drive.ColourPicker.1
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
                if (ColourPicker.this.updatingHex) {
                    return;
                }
                String strTrim = charSequence.toString().trim();
                if (ColourPicker.HEX.matcher(strTrim).matches()) {
                    ColourPicker colourPicker = ColourPicker.this;
                    if (!strTrim.startsWith("#")) {
                        strTrim = "#" + strTrim;
                    }
                    colourPicker.selectedColour = Color.parseColor(strTrim);
                    Color.colorToHSV(ColourPicker.this.selectedColour, ColourPicker.this.hsv);
                    ColourPicker.this.hex.setError(null);
                    ColourPicker.this.refreshPreview();
                }
            }
        });
        refreshPreview();
        linearLayoutColumn.requestFocus();
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this.context).setTitle("Custom colour").setView(scrollView).setNegativeButton("Cancel", (DialogInterface.OnClickListener) null).setPositiveButton("Use colour", (DialogInterface.OnClickListener) null).create();
        alertDialogCreate.getWindow().setSoftInputMode(19);
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: app.avenue.drive.ColourPicker$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                this.f$0.m3lambda$show$1$appavenuedriveColourPicker(alertDialogCreate, dialogInterface);
            }
        });
        alertDialogCreate.show();
    }

    /* renamed from: lambda$show$1$app-avenue-drive-ColourPicker, reason: not valid java name */
    /* synthetic */ void m3lambda$show$1$appavenuedriveColourPicker(final AlertDialog alertDialog, DialogInterface dialogInterface) {
        alertDialog.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: app.avenue.drive.ColourPicker$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m2lambda$show$0$appavenuedriveColourPicker(alertDialog, view);
            }
        });
    }

    /* renamed from: lambda$show$0$app-avenue-drive-ColourPicker, reason: not valid java name */
    /* synthetic */ void m2lambda$show$0$appavenuedriveColourPicker(AlertDialog alertDialog, View view) {
        if (!HEX.matcher(this.hex.getText().toString().trim()).matches()) {
            this.hex.setError("Enter six hex digits, such as #69A7D8");
            this.hex.requestFocus();
        } else {
            this.onColour.accept(this.selectedColour);
            alertDialog.dismiss();
        }
    }

    private SeekBar createHueSlider() {
        SeekBar seekBar = new SeekBar(this.context);
        seekBar.setContentDescription("Hue");
        seekBar.setMax(359);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-65536, -256, -16711936, -16711681, -16776961, -65281, -65536});
        gradientDrawable.setCornerRadius(dp(7.0f));
        seekBar.setProgressDrawable(new InsetDrawable((Drawable) gradientDrawable, 0, dp(15.0f), 0, dp(15.0f)));
        seekBar.setProgressTintList(null);
        seekBar.setProgressBackgroundTintList(null);
        GradientDrawable gradientDrawableRounded = rounded(-1, 12);
        gradientDrawableRounded.setSize(dp(22.0f), dp(22.0f));
        gradientDrawableRounded.setStroke(dp(2.0f), -15656928);
        seekBar.setThumb(gradientDrawableRounded);
        seekBar.setPadding(dp(11.0f), 0, dp(11.0f), 0);
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: app.avenue.drive.ColourPicker.2
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i, boolean z) {
                if (z) {
                    ColourPicker.this.hsv[0] = i;
                    ColourPicker.this.updateFromControls();
                }
            }
        });
        return seekBar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateFromControls() {
        int iHSVToColor = Color.HSVToColor(this.hsv);
        this.selectedColour = iHSVToColor;
        this.updatingHex = true;
        this.hex.setText(hexString(iHSVToColor));
        this.hex.setError(null);
        this.updatingHex = false;
        refreshPreview();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshPreview() {
        Palette paletteCustom = Palette.custom(this.selectedColour);
        this.hue.setProgress(Math.round(this.hsv[0]));
        this.field.setContentDescription("Saturation and brightness, colour " + hexString(this.selectedColour));
        this.field.invalidate();
        this.preview.setBackground(rounded(paletteCustom.card, 12));
        this.previewTitle.setTextColor(paletteCustom.accent);
        this.previewAction.setBackground(rounded(paletteCustom.accent, 9));
        this.previewAction.setTextColor(paletteCustom.base);
    }

    private static String hexString(int i) {
        return String.format(Locale.ROOT, "#%06X", Integer.valueOf(i & 16777215));
    }

    private TextView label(String str, int i, int i2) {
        TextView textView = new TextView(this.context);
        textView.setText(str);
        textView.setTextSize(i);
        textView.setTextColor(i2);
        textView.setGravity(16);
        textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        return textView;
    }

    private LinearLayout column() {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(1);
        return linearLayout;
    }

    private LinearLayout.LayoutParams size(int i, int i2) {
        if (i >= 0) {
            i = dp(i);
        }
        if (i2 >= 0) {
            i2 = dp(i2);
        }
        return new LinearLayout.LayoutParams(i, i2);
    }

    private GradientDrawable rounded(int i, int i2) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(i2));
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(float f) {
        return Math.round(this.density * f);
    }

    private final class ColourField extends View {
        private final RectF area;
        private float drawnHue;
        private final Paint paint;
        private Shader saturationGradient;
        private Shader valueGradient;

        ColourField(Context context) {
            super(context);
            this.area = new RectF();
            this.paint = new Paint(1);
            this.drawnHue = -1.0f;
            setFocusable(true);
            setClickable(true);
        }

        @Override // android.view.View
        protected void onSizeChanged(int i, int i2, int i3, int i4) {
            this.area.set(ColourPicker.this.dp(9.0f), ColourPicker.this.dp(6.0f), Math.max(ColourPicker.this.dp(10.0f), i - ColourPicker.this.dp(9.0f)), Math.max(ColourPicker.this.dp(7.0f), i2 - ColourPicker.this.dp(6.0f)));
            this.valueGradient = new LinearGradient(0.0f, this.area.top, 0.0f, this.area.bottom, 0, -16777216, Shader.TileMode.CLAMP);
            this.drawnHue = -1.0f;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.drawnHue != ColourPicker.this.hsv[0]) {
                this.saturationGradient = new LinearGradient(this.area.left, 0.0f, this.area.right, 0.0f, -1, Color.HSVToColor(new float[]{ColourPicker.this.hsv[0], 1.0f, 1.0f}), Shader.TileMode.CLAMP);
                this.drawnHue = ColourPicker.this.hsv[0];
            }
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setShader(this.saturationGradient);
            canvas.drawRoundRect(this.area, ColourPicker.this.dp(9.0f), ColourPicker.this.dp(9.0f), this.paint);
            this.paint.setShader(this.valueGradient);
            canvas.drawRoundRect(this.area, ColourPicker.this.dp(9.0f), ColourPicker.this.dp(9.0f), this.paint);
            this.paint.setShader(null);
            float fWidth = this.area.left + (ColourPicker.this.hsv[1] * this.area.width());
            float fHeight = this.area.top + ((1.0f - ColourPicker.this.hsv[2]) * this.area.height());
            this.paint.setStyle(Paint.Style.STROKE);
            this.paint.setStrokeWidth(ColourPicker.this.dp(4.0f));
            this.paint.setColor(-15723495);
            canvas.drawCircle(fWidth, fHeight, ColourPicker.this.dp(7.0f), this.paint);
            this.paint.setStrokeWidth(ColourPicker.this.dp(2.0f));
            this.paint.setColor(-1);
            canvas.drawCircle(fWidth, fHeight, ColourPicker.this.dp(7.0f), this.paint);
            if (isFocused()) {
                canvas.drawRoundRect(this.area, ColourPicker.this.dp(9.0f), ColourPicker.this.dp(9.0f), this.paint);
            }
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                getParent().requestDisallowInterceptTouchEvent(true);
            } else if (actionMasked == 1) {
                getParent().requestDisallowInterceptTouchEvent(false);
                performClick();
            } else if (actionMasked != 2) {
                if (actionMasked != 3) {
                    return true;
                }
                getParent().requestDisallowInterceptTouchEvent(false);
                return true;
            }
            ColourPicker.this.hsv[1] = clamp((motionEvent.getX() - this.area.left) / this.area.width());
            ColourPicker.this.hsv[2] = clamp(1.0f - ((motionEvent.getY() - this.area.top) / this.area.height()));
            ColourPicker.this.updateFromControls();
            return true;
        }

        @Override // android.view.View
        public boolean performClick() {
            super.performClick();
            return true;
        }

        @Override // android.view.View, android.view.KeyEvent.Callback
        public boolean onKeyDown(int i, KeyEvent keyEvent) {
            if (!keyEvent.isShiftPressed()) {
                return super.onKeyDown(i, keyEvent);
            }
            switch (i) {
                case 19:
                    ColourPicker.this.hsv[2] = clamp(ColourPicker.this.hsv[2] + 0.03f);
                    break;
                case 20:
                    ColourPicker.this.hsv[2] = clamp(ColourPicker.this.hsv[2] - 0.03f);
                    break;
                case 21:
                    ColourPicker.this.hsv[1] = clamp(ColourPicker.this.hsv[1] - 0.03f);
                    break;
                case 22:
                    ColourPicker.this.hsv[1] = clamp(ColourPicker.this.hsv[1] + 0.03f);
                    break;
                default:
                    return super.onKeyDown(i, keyEvent);
            }
            ColourPicker.this.updateFromControls();
            return true;
        }

        private float clamp(float f) {
            return Math.min(1.0f, Math.max(0.0f, f));
        }
    }
}
