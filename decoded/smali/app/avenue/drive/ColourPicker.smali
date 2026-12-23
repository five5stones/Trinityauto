.class final Lapp/avenue/drive/ColourPicker;
.super Ljava/lang/Object;
.source "ColourPicker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/avenue/drive/ColourPicker$ColourField;
    }
.end annotation


# static fields
.field private static final HEX:Ljava/util/regex/Pattern;

.field private static final TEXT:I = -0xc080a


# instance fields
.field private final context:Landroid/content/Context;

.field private final density:F

.field private field:Lapp/avenue/drive/ColourPicker$ColourField;

.field private hex:Landroid/widget/EditText;

.field private final hsv:[F

.field private hue:Landroid/widget/SeekBar;

.field private final onColour:Ljava/util/function/IntConsumer;

.field private preview:Landroid/widget/LinearLayout;

.field private previewAction:Landroid/widget/TextView;

.field private previewTitle:Landroid/widget/TextView;

.field private selectedColour:I

.field private updatingHex:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-string v0, "#?[0-9a-fA-F]{6}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/avenue/drive/ColourPicker;->HEX:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;ILjava/util/function/IntConsumer;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 37
    new-array v0, v0, [F

    iput-object v0, p0, Lapp/avenue/drive/ColourPicker;->hsv:[F

    .line 48
    iput-object p1, p0, Lapp/avenue/drive/ColourPicker;->context:Landroid/content/Context;

    .line 49
    iput-object p3, p0, Lapp/avenue/drive/ColourPicker;->onColour:Ljava/util/function/IntConsumer;

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lapp/avenue/drive/ColourPicker;->density:F

    .line 51
    iput p2, p0, Lapp/avenue/drive/ColourPicker;->selectedColour:I

    .line 52
    invoke-static {p2, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    return-void
.end method

.method static synthetic access$000(Lapp/avenue/drive/ColourPicker;)Z
    .locals 0

    .line 32
    iget-boolean p0, p0, Lapp/avenue/drive/ColourPicker;->updatingHex:Z

    return p0
.end method

.method static synthetic access$100()Ljava/util/regex/Pattern;
    .locals 1

    .line 32
    sget-object v0, Lapp/avenue/drive/ColourPicker;->HEX:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static synthetic access$200(Lapp/avenue/drive/ColourPicker;)I
    .locals 0

    .line 32
    iget p0, p0, Lapp/avenue/drive/ColourPicker;->selectedColour:I

    return p0
.end method

.method static synthetic access$202(Lapp/avenue/drive/ColourPicker;I)I
    .locals 0

    .line 32
    iput p1, p0, Lapp/avenue/drive/ColourPicker;->selectedColour:I

    return p1
.end method

.method static synthetic access$300(Lapp/avenue/drive/ColourPicker;)[F
    .locals 0

    .line 32
    iget-object p0, p0, Lapp/avenue/drive/ColourPicker;->hsv:[F

    return-object p0
.end method

.method static synthetic access$400(Lapp/avenue/drive/ColourPicker;)Landroid/widget/EditText;
    .locals 0

    .line 32
    iget-object p0, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$500(Lapp/avenue/drive/ColourPicker;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Lapp/avenue/drive/ColourPicker;->refreshPreview()V

    return-void
.end method

.method static synthetic access$600(Lapp/avenue/drive/ColourPicker;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Lapp/avenue/drive/ColourPicker;->updateFromControls()V

    return-void
.end method

.method static synthetic access$700(Lapp/avenue/drive/ColourPicker;F)I
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result p0

    return p0
.end method

.method private column()Landroid/widget/LinearLayout;
    .locals 2

    .line 206
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lapp/avenue/drive/ColourPicker;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 207
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private createHueSlider()Landroid/widget/SeekBar;
    .locals 8

    .line 144
    new-instance v0, Landroid/widget/SeekBar;

    iget-object v1, p0, Lapp/avenue/drive/ColourPicker;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 145
    const-string v1, "Hue"

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    const/16 v1, 0x167

    .line 146
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    const/4 v1, 0x7

    .line 147
    new-array v1, v1, [I

    fill-array-data v1, :array_0

    .line 148
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {v3, v2, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v1, 0x40e00000    # 7.0f

    .line 149
    invoke-direct {p0, v1}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 150
    new-instance v1, Landroid/graphics/drawable/InsetDrawable;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-direct {p0, v2}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    invoke-direct {p0, v2}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v7

    const/4 v4, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    .line 151
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 152
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    const/4 v1, -0x1

    const/16 v2, 0xc

    .line 153
    invoke-direct {p0, v1, v2}, Lapp/avenue/drive/ColourPicker;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/high16 v2, 0x41b00000    # 22.0f

    .line 154
    invoke-direct {p0, v2}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    const/high16 v2, 0x40000000    # 2.0f

    .line 155
    invoke-direct {p0, v2}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v2

    const v3, -0xeee7e0

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 156
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41300000    # 11.0f

    .line 157
    invoke-direct {p0, v1}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {p0, v1}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/SeekBar;->setPadding(IIII)V

    .line 158
    new-instance v1, Lapp/avenue/drive/ColourPicker$2;

    invoke-direct {v1, p0}, Lapp/avenue/drive/ColourPicker$2;-><init>(Lapp/avenue/drive/ColourPicker;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-object v0

    :array_0
    .array-data 4
        -0x10000
        -0x100
        -0xff0100
        -0xff0001
        -0xffff01
        -0xff01
        -0x10000
    .end array-data
.end method

.method private dp(F)I
    .locals 1

    .line 222
    iget v0, p0, Lapp/avenue/drive/ColourPicker;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private static hexString(I)Ljava/lang/String;
    .locals 2

    .line 192
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const v1, 0xffffff

    and-int/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "#%06X"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private label(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 2

    .line 196
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lapp/avenue/drive/ColourPicker;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 197
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    .line 198
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 199
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x10

    .line 200
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 201
    const-string p1, "sans-serif-medium"

    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method private refreshPreview()V
    .locals 4

    .line 181
    iget v0, p0, Lapp/avenue/drive/ColourPicker;->selectedColour:I

    invoke-static {v0}, Lapp/avenue/drive/Palette;->custom(I)Lapp/avenue/drive/Palette;

    move-result-object v0

    .line 182
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker;->hue:Landroid/widget/SeekBar;

    iget-object v2, p0, Lapp/avenue/drive/ColourPicker;->hsv:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 183
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker;->field:Lapp/avenue/drive/ColourPicker$ColourField;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Saturation and brightness, colour "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lapp/avenue/drive/ColourPicker;->selectedColour:I

    invoke-static {v3}, Lapp/avenue/drive/ColourPicker;->hexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lapp/avenue/drive/ColourPicker$ColourField;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 184
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker;->field:Lapp/avenue/drive/ColourPicker$ColourField;

    invoke-virtual {v1}, Lapp/avenue/drive/ColourPicker$ColourField;->invalidate()V

    .line 185
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker;->preview:Landroid/widget/LinearLayout;

    iget v2, v0, Lapp/avenue/drive/Palette;->card:I

    const/16 v3, 0xc

    invoke-direct {p0, v2, v3}, Lapp/avenue/drive/ColourPicker;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 186
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker;->previewTitle:Landroid/widget/TextView;

    iget v2, v0, Lapp/avenue/drive/Palette;->accent:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 187
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker;->previewAction:Landroid/widget/TextView;

    iget v2, v0, Lapp/avenue/drive/Palette;->accent:I

    const/16 v3, 0x9

    invoke-direct {p0, v2, v3}, Lapp/avenue/drive/ColourPicker;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 188
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker;->previewAction:Landroid/widget/TextView;

    iget v0, v0, Lapp/avenue/drive/Palette;->base:I

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private rounded(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 216
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 217
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p2

    .line 218
    invoke-direct {p0, p1}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private size(II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 212
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    invoke-direct {p0, p1}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result p1

    :goto_0
    if-gez p2, :cond_1

    goto :goto_1

    :cond_1
    int-to-float p2, p2

    invoke-direct {p0, p2}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result p2

    :goto_1
    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private updateFromControls()V
    .locals 2

    .line 172
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker;->hsv:[F

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    iput v0, p0, Lapp/avenue/drive/ColourPicker;->selectedColour:I

    const/4 v1, 0x1

    .line 173
    iput-boolean v1, p0, Lapp/avenue/drive/ColourPicker;->updatingHex:Z

    .line 174
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    invoke-static {v0}, Lapp/avenue/drive/ColourPicker;->hexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 175
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 176
    iput-boolean v0, p0, Lapp/avenue/drive/ColourPicker;->updatingHex:Z

    .line 177
    invoke-direct {p0}, Lapp/avenue/drive/ColourPicker;->refreshPreview()V

    return-void
.end method


# virtual methods
.method synthetic lambda$show$0$app-avenue-drive-ColourPicker(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 1

    .line 132
    sget-object p2, Lapp/avenue/drive/ColourPicker;->HEX:Ljava/util/regex/Pattern;

    iget-object v0, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->matches()Z

    move-result p2

    if-nez p2, :cond_0

    .line 133
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    const-string p2, "Enter six hex digits, such as #69A7D8"

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 134
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    return-void

    .line 137
    :cond_0
    iget-object p2, p0, Lapp/avenue/drive/ColourPicker;->onColour:Ljava/util/function/IntConsumer;

    iget v0, p0, Lapp/avenue/drive/ColourPicker;->selectedColour:I

    invoke-interface {p2, v0}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 138
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method synthetic lambda$show$1$app-avenue-drive-ColourPicker(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 1

    .line 0
    const/4 p2, -0x1

    .line 131
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p2

    new-instance v0, Lapp/avenue/drive/ColourPicker$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lapp/avenue/drive/ColourPicker$$ExternalSyntheticLambda0;-><init>(Lapp/avenue/drive/ColourPicker;Landroid/app/AlertDialog;)V

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method show()V
    .locals 15

    .line 56
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    const/16 v1, 0x208

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lt v0, v1, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    .line 57
    :goto_0
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v4, p0, Lapp/avenue/drive/ColourPicker;->context:Landroid/content/Context;

    invoke-direct {v1, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 58
    invoke-direct {p0}, Lapp/avenue/drive/ColourPicker;->column()Landroid/widget/LinearLayout;

    move-result-object v4

    xor-int/lit8 v5, v0, 0x1

    .line 59
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41a00000    # 20.0f

    .line 60
    invoke-direct {p0, v5}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {p0, v7}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v8

    invoke-direct {p0, v5}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v5

    invoke-direct {p0, v7}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v9

    invoke-virtual {v4, v6, v8, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 61
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 62
    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 64
    invoke-direct {p0}, Lapp/avenue/drive/ColourPicker;->column()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 65
    const-string v6, "Saturation and brightness"

    const/16 v8, 0xd

    const v9, -0xc080a

    invoke-direct {p0, v6, v8, v9}, Lapp/avenue/drive/ColourPicker;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    const/4 v10, -0x1

    const/16 v11, 0x1b

    invoke-direct {p0, v10, v11}, Lapp/avenue/drive/ColourPicker;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v5, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    new-instance v6, Lapp/avenue/drive/ColourPicker$ColourField;

    iget-object v12, p0, Lapp/avenue/drive/ColourPicker;->context:Landroid/content/Context;

    invoke-direct {v6, p0, v12}, Lapp/avenue/drive/ColourPicker$ColourField;-><init>(Lapp/avenue/drive/ColourPicker;Landroid/content/Context;)V

    iput-object v6, p0, Lapp/avenue/drive/ColourPicker;->field:Lapp/avenue/drive/ColourPicker$ColourField;

    .line 67
    iget-object v6, p0, Lapp/avenue/drive/ColourPicker;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v12, 0x163

    if-ge v6, v12, :cond_1

    const/16 v6, 0x70

    goto :goto_1

    :cond_1
    const/16 v6, 0x92

    .line 68
    :goto_1
    iget-object v12, p0, Lapp/avenue/drive/ColourPicker;->field:Lapp/avenue/drive/ColourPicker$ColourField;

    invoke-direct {p0, v10, v6}, Lapp/avenue/drive/ColourPicker;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    const-string v6, "Hue"

    invoke-direct {p0, v6, v8, v9}, Lapp/avenue/drive/ColourPicker;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    const/16 v12, 0x18

    invoke-direct {p0, v10, v12}, Lapp/avenue/drive/ColourPicker;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v5, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    invoke-direct {p0}, Lapp/avenue/drive/ColourPicker;->createHueSlider()Landroid/widget/SeekBar;

    move-result-object v6

    iput-object v6, p0, Lapp/avenue/drive/ColourPicker;->hue:Landroid/widget/SeekBar;

    const/16 v12, 0x2c

    .line 71
    invoke-direct {p0, v10, v12}, Lapp/avenue/drive/ColourPicker;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v5, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    invoke-direct {p0}, Lapp/avenue/drive/ColourPicker;->column()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 74
    const-string v12, "Hex colour"

    invoke-direct {p0, v12, v8, v9}, Lapp/avenue/drive/ColourPicker;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v13

    invoke-direct {p0, v10, v11}, Lapp/avenue/drive/ColourPicker;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v6, v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    new-instance v13, Landroid/widget/EditText;

    iget-object v14, p0, Lapp/avenue/drive/ColourPicker;->context:Landroid/content/Context;

    invoke-direct {v13, v14}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v13, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    const/high16 v14, 0x41800000    # 16.0f

    .line 76
    invoke-virtual {v13, v14}, Landroid/widget/EditText;->setTextSize(F)V

    .line 77
    iget-object v13, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 78
    iget-object v3, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    sget-object v13, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v13}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 79
    iget-object v3, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    const v13, 0x80001

    invoke-virtual {v3, v13}, Landroid/widget/EditText;->setInputType(I)V

    .line 80
    iget-object v3, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    const v13, 0x10000006

    invoke-virtual {v3, v13}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 81
    iget-object v3, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    const-string v13, "#RRGGBB"

    invoke-virtual {v3, v13}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 82
    iget-object v3, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    invoke-virtual {v3, v12}, Landroid/widget/EditText;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 83
    iget-object v3, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    const/16 v12, 0x30

    invoke-direct {p0, v10, v12}, Lapp/avenue/drive/ColourPicker;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v6, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 85
    const-string v3, "Dashboard preview"

    invoke-direct {p0, v3, v8, v9}, Lapp/avenue/drive/ColourPicker;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 86
    invoke-direct {p0, v10, v11}, Lapp/avenue/drive/ColourPicker;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    .line 87
    invoke-direct {p0, v7}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 88
    invoke-virtual {v6, v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    invoke-direct {p0}, Lapp/avenue/drive/ColourPicker;->column()Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lapp/avenue/drive/ColourPicker;->preview:Landroid/widget/LinearLayout;

    const/high16 v11, 0x41200000    # 10.0f

    .line 90
    invoke-direct {p0, v11}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v12

    const/high16 v13, 0x40800000    # 4.0f

    invoke-direct {p0, v13}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v13

    invoke-direct {p0, v11}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v11

    invoke-direct {p0, v7}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v14

    invoke-virtual {v3, v12, v13, v11, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 91
    const-string v3, "Now playing"

    invoke-direct {p0, v3, v8, v9}, Lapp/avenue/drive/ColourPicker;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lapp/avenue/drive/ColourPicker;->previewTitle:Landroid/widget/TextView;

    .line 92
    iget-object v8, p0, Lapp/avenue/drive/ColourPicker;->preview:Landroid/widget/LinearLayout;

    const/16 v11, 0x1a

    invoke-direct {p0, v10, v11}, Lapp/avenue/drive/ColourPicker;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v8, v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    const-string v3, "Play"

    const/16 v8, 0xe

    invoke-direct {p0, v3, v8, v9}, Lapp/avenue/drive/ColourPicker;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lapp/avenue/drive/ColourPicker;->previewAction:Landroid/widget/TextView;

    const/16 v8, 0x11

    .line 94
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 95
    iget-object v3, p0, Lapp/avenue/drive/ColourPicker;->preview:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lapp/avenue/drive/ColourPicker;->previewAction:Landroid/widget/TextView;

    const/16 v9, 0x24

    invoke-direct {p0, v10, v9}, Lapp/avenue/drive/ColourPicker;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    iget-object v3, p0, Lapp/avenue/drive/ColourPicker;->preview:Landroid/widget/LinearLayout;

    const/4 v8, -0x2

    invoke-direct {p0, v10, v8}, Lapp/avenue/drive/ColourPicker;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v6, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v0, :cond_2

    .line 99
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v3, 0x3fcccccd    # 1.6f

    invoke-direct {v0, v2, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 101
    invoke-direct {p0, v2}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 102
    invoke-virtual {v4, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 104
    :cond_2
    invoke-direct {p0, v10, v8}, Lapp/avenue/drive/ColourPicker;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    invoke-direct {p0, v10, v8}, Lapp/avenue/drive/ColourPicker;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 106
    invoke-direct {p0, v7}, Lapp/avenue/drive/ColourPicker;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 107
    invoke-virtual {v4, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    :goto_2
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    iget v2, p0, Lapp/avenue/drive/ColourPicker;->selectedColour:I

    invoke-static {v2}, Lapp/avenue/drive/ColourPicker;->hexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker;->hex:Landroid/widget/EditText;

    new-instance v2, Lapp/avenue/drive/ColourPicker$1;

    invoke-direct {v2, p0}, Lapp/avenue/drive/ColourPicker$1;-><init>(Lapp/avenue/drive/ColourPicker;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 124
    invoke-direct {p0}, Lapp/avenue/drive/ColourPicker;->refreshPreview()V

    .line 125
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 127
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lapp/avenue/drive/ColourPicker;->context:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Custom colour"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    .line 128
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Use colour"

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 129
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x13

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 131
    new-instance v1, Lapp/avenue/drive/ColourPicker$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lapp/avenue/drive/ColourPicker$$ExternalSyntheticLambda1;-><init>(Lapp/avenue/drive/ColourPicker;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 140
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
