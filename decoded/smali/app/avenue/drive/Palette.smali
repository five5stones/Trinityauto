.class final Lapp/avenue/drive/Palette;
.super Ljava/lang/Object;
.source "Palette.java"


# static fields
.field private static final AMBER:Lapp/avenue/drive/Palette;

.field static final CUSTOM:Ljava/lang/String; = "CUSTOM"

.field private static final GLACIER:Lapp/avenue/drive/Palette;

.field private static final LAVENDER:Lapp/avenue/drive/Palette;

.field static final MINT:Lapp/avenue/drive/Palette;

.field static final PRESETS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/avenue/drive/Palette;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field final accent:I

.field final base:I

.field final button:I

.field final card:I

.field final colour:I

.field final edge:I

.field final id:Ljava/lang/String;

.field final label:Ljava/lang/String;

.field final mapButton:I


# direct methods
.method static constructor <clinit>()V
    .locals 28

    .line 10
    new-instance v9, Lapp/avenue/drive/Palette;

    const v7, -0xeaded7

    const v8, -0x6b1a2a

    const-string v1, "MINT"

    const-string v2, "Mint"

    const v3, -0xefeae7

    const v4, -0xe5dad5

    const v5, -0xcfc2bd

    const v6, -0xdbcec8

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lapp/avenue/drive/Palette;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIII)V

    sput-object v9, Lapp/avenue/drive/Palette;->MINT:Lapp/avenue/drive/Palette;

    .line 12
    new-instance v0, Lapp/avenue/drive/Palette;

    const v17, -0xdde3ea

    const/16 v18, -0x3179

    const-string v11, "AMBER"

    const-string v12, "Amber"

    const v13, -0xe6e9ed

    const v14, -0xd5dbe3

    const v15, -0xb7bfca

    const v16, -0xc8d1dc

    move-object v10, v0

    invoke-direct/range {v10 .. v18}, Lapp/avenue/drive/Palette;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIII)V

    sput-object v0, Lapp/avenue/drive/Palette;->AMBER:Lapp/avenue/drive/Palette;

    .line 14
    new-instance v1, Lapp/avenue/drive/Palette;

    const v26, -0xe8dbc9

    const v27, -0x572901

    const-string v20, "GLACIER"

    const-string v21, "Glacier"

    const v22, -0xefe9e0

    const v23, -0xe5d7c7

    const v24, -0xcbb9a3

    const v25, -0xdbc9b4

    move-object/from16 v19, v1

    invoke-direct/range {v19 .. v27}, Lapp/avenue/drive/Palette;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIII)V

    sput-object v1, Lapp/avenue/drive/Palette;->GLACIER:Lapp/avenue/drive/Palette;

    .line 16
    new-instance v2, Lapp/avenue/drive/Palette;

    const v17, -0xdde4cf

    const v18, -0x213601

    const-string v11, "LAVENDER"

    const-string v12, "Lavender"

    const v13, -0xe8ebe0

    const v14, -0xd7dec9

    const v15, -0xbbc5a8

    const v16, -0xcad4b8

    move-object v10, v2

    invoke-direct/range {v10 .. v18}, Lapp/avenue/drive/Palette;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIII)V

    sput-object v2, Lapp/avenue/drive/Palette;->LAVENDER:Lapp/avenue/drive/Palette;

    .line 18
    filled-new-array {v9, v0, v1, v2}, [Lapp/avenue/drive/Palette;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lapp/avenue/drive/Palette;->PRESETS:Ljava/util/List;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIII)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lapp/avenue/drive/Palette;->id:Ljava/lang/String;

    .line 25
    iput-object p2, p0, Lapp/avenue/drive/Palette;->label:Ljava/lang/String;

    .line 26
    iput p3, p0, Lapp/avenue/drive/Palette;->base:I

    .line 27
    iput p4, p0, Lapp/avenue/drive/Palette;->card:I

    .line 28
    iput p5, p0, Lapp/avenue/drive/Palette;->edge:I

    .line 29
    iput p6, p0, Lapp/avenue/drive/Palette;->button:I

    .line 30
    iput p7, p0, Lapp/avenue/drive/Palette;->mapButton:I

    .line 31
    iput p8, p0, Lapp/avenue/drive/Palette;->colour:I

    .line 32
    invoke-virtual {p0}, Lapp/avenue/drive/Palette;->isCustom()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p8, p6}, Lapp/avenue/drive/Palette;->readableAccent(II)I

    move-result p8

    :cond_0
    iput p8, p0, Lapp/avenue/drive/Palette;->accent:I

    return-void
.end method

.method static custom(I)Lapp/avenue/drive/Palette;
    .locals 10

    const/high16 v0, -0x1000000

    or-int v9, p0, v0

    .line 45
    new-instance p0, Lapp/avenue/drive/Palette;

    sget-object v0, Lapp/avenue/drive/Palette;->MINT:Lapp/avenue/drive/Palette;

    iget v1, v0, Lapp/avenue/drive/Palette;->base:I

    const v2, 0x3d75c28f    # 0.06f

    .line 46
    invoke-static {v1, v9, v2}, Lapp/avenue/drive/Palette;->mix(IIF)I

    move-result v4

    iget v1, v0, Lapp/avenue/drive/Palette;->card:I

    const v2, 0x3df5c28f    # 0.12f

    .line 47
    invoke-static {v1, v9, v2}, Lapp/avenue/drive/Palette;->mix(IIF)I

    move-result v5

    iget v1, v0, Lapp/avenue/drive/Palette;->edge:I

    const v3, 0x3e3851ec    # 0.18f

    .line 48
    invoke-static {v1, v9, v3}, Lapp/avenue/drive/Palette;->mix(IIF)I

    move-result v6

    iget v1, v0, Lapp/avenue/drive/Palette;->button:I

    const v3, 0x3e19999a    # 0.15f

    .line 49
    invoke-static {v1, v9, v3}, Lapp/avenue/drive/Palette;->mix(IIF)I

    move-result v7

    iget v0, v0, Lapp/avenue/drive/Palette;->mapButton:I

    .line 50
    invoke-static {v0, v9, v2}, Lapp/avenue/drive/Palette;->mix(IIF)I

    move-result v8

    const-string v2, "CUSTOM"

    const-string v3, "Custom colour"

    move-object v1, p0

    invoke-direct/range {v1 .. v9}, Lapp/avenue/drive/Palette;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIII)V

    return-object p0
.end method

.method static fromPreference(Ljava/lang/String;I)Lapp/avenue/drive/Palette;
    .locals 2

    .line 36
    const-string v0, "CUSTOM"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lapp/avenue/drive/Palette;->custom(I)Lapp/avenue/drive/Palette;

    move-result-object p0

    return-object p0

    .line 37
    :cond_0
    sget-object p1, Lapp/avenue/drive/Palette;->PRESETS:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/avenue/drive/Palette;

    .line 38
    iget-object v1, v0, Lapp/avenue/drive/Palette;->id:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 40
    :cond_2
    sget-object p0, Lapp/avenue/drive/Palette;->MINT:Lapp/avenue/drive/Palette;

    return-object p0
.end method

.method private static linear(I)D
    .locals 4

    int-to-double v0, p0

    const-wide v2, 0x406fe00000000000L    # 255.0

    div-double/2addr v0, v2

    const-wide v2, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpg-double p0, v0, v2

    if-gtz p0, :cond_0

    const-wide v2, 0x4029d70a3d70a3d7L    # 12.92

    div-double/2addr v0, v2

    goto :goto_0

    :cond_0
    const-wide v2, 0x3fac28f5c28f5c29L    # 0.055

    add-double/2addr v0, v2

    const-wide v2, 0x3ff0e147ae147ae1L    # 1.055

    div-double/2addr v0, v2

    const-wide v2, 0x4003333333333333L    # 2.4

    .line 74
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method private static luminance(I)D
    .locals 6

    .line 68
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {v0}, Lapp/avenue/drive/Palette;->linear(I)D

    move-result-wide v0

    const-wide v2, 0x3fcb367a0f9096bcL    # 0.2126

    mul-double/2addr v0, v2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {v2}, Lapp/avenue/drive/Palette;->linear(I)D

    move-result-wide v2

    const-wide v4, 0x3fe6e2eb1c432ca5L    # 0.7152

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    .line 69
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p0}, Lapp/avenue/drive/Palette;->linear(I)D

    move-result-wide v2

    const-wide v4, 0x3fb27bb2fec56d5dL    # 0.0722

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    return-wide v0
.end method

.method static mix(IIF)I
    .locals 4

    .line 79
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 80
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 81
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 78
    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static readableAccent(II)I
    .locals 6

    .line 60
    invoke-static {p1}, Lapp/avenue/drive/Palette;->luminance(I)D

    move-result-wide v0

    .line 61
    :goto_0
    invoke-static {p0}, Lapp/avenue/drive/Palette;->luminance(I)D

    move-result-wide v2

    const-wide v4, 0x3fa999999999999aL    # 0.05

    add-double/2addr v2, v4

    add-double/2addr v4, v0

    div-double/2addr v2, v4

    const-wide/high16 v4, 0x4012000000000000L    # 4.5

    cmpg-double p1, v2, v4

    if-gez p1, :cond_0

    const/4 p1, -0x1

    const v2, 0x3df5c28f    # 0.12f

    .line 62
    invoke-static {p0, p1, v2}, Lapp/avenue/drive/Palette;->mix(IIF)I

    move-result p0

    goto :goto_0

    :cond_0
    return p0
.end method


# virtual methods
.method isCustom()Z
    .locals 2

    .line 53
    const-string v0, "CUSTOM"

    iget-object v1, p0, Lapp/avenue/drive/Palette;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method matches(Lapp/avenue/drive/Palette;)Z
    .locals 2

    .line 56
    iget-object v0, p0, Lapp/avenue/drive/Palette;->id:Ljava/lang/String;

    iget-object v1, p1, Lapp/avenue/drive/Palette;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lapp/avenue/drive/Palette;->colour:I

    iget p1, p1, Lapp/avenue/drive/Palette;->colour:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
