.class final Lapp/avenue/drive/Glyph;
.super Landroid/graphics/drawable/Drawable;
.source "Glyph.java"


# instance fields
.field private final name:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private final size:I


# direct methods
.method constructor <init>(Ljava/lang/String;II)V
    .locals 2

    .line 15
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 13
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    .line 16
    iput-object p1, p0, Lapp/avenue/drive/Glyph;->name:Ljava/lang/String;

    .line 17
    iput p3, p0, Lapp/avenue/drive/Glyph;->size:I

    .line 18
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    const p1, 0x3fd33333    # 1.65f

    .line 19
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 20
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 21
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method private varargs line(Landroid/graphics/Canvas;[F)V
    .locals 4

    .line 121
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const/4 v1, 0x0

    .line 122
    aget v1, p2, v1

    const/4 v2, 0x1

    aget v2, p2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v1, 0x2

    .line 123
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_0

    aget v2, p2, v1

    add-int/lit8 v3, v1, 0x1

    aget v3, p2, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 124
    :cond_0
    iget-object p2, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 31
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 32
    invoke-virtual {p0}, Lapp/avenue/drive/Glyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lapp/avenue/drive/Glyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 33
    invoke-virtual {p0}, Lapp/avenue/drive/Glyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41c00000    # 24.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lapp/avenue/drive/Glyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 34
    iget-object v0, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 35
    iget-object v0, p0, Lapp/avenue/drive/Glyph;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0x8

    const/4 v5, 0x2

    const/4 v6, 0x6

    const/4 v8, 0x4

    const/4 v7, -0x1

    sparse-switch v2, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v2, "navigate"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v7, 0xe

    goto/16 :goto_0

    :sswitch_1
    const-string v2, "settings"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v7, 0xd

    goto/16 :goto_0

    :sswitch_2
    const-string v2, "radio"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v7, 0xc

    goto/16 :goto_0

    :sswitch_3
    const-string v2, "pause"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v7, 0xb

    goto/16 :goto_0

    :sswitch_4
    const-string v2, "music"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v7, 0xa

    goto/16 :goto_0

    :sswitch_5
    const-string v2, "minus"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v7, 0x9

    goto/16 :goto_0

    :sswitch_6
    const-string v2, "close"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto/16 :goto_0

    :cond_6
    move v7, v4

    goto/16 :goto_0

    :sswitch_7
    const-string v2, "plus"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v7, 0x7

    goto :goto_0

    :sswitch_8
    const-string v2, "play"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_0

    :cond_8
    move v7, v6

    goto :goto_0

    :sswitch_9
    const-string v2, "open"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_0

    :cond_9
    const/4 v7, 0x5

    goto :goto_0

    :sswitch_a
    const-string v2, "next"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_0

    :cond_a
    move v7, v8

    goto :goto_0

    :sswitch_b
    const-string v2, "maps"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_0

    :cond_b
    const/4 v7, 0x3

    goto :goto_0

    :sswitch_c
    const-string v2, "apps"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_0

    :cond_c
    move v7, v5

    goto :goto_0

    :sswitch_d
    const-string v2, "locate"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_0

    :cond_d
    const/4 v7, 0x1

    goto :goto_0

    :sswitch_e
    const-string v2, "previous"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_0

    :cond_e
    move v7, v3

    :goto_0
    const/16 v0, 0x12

    const/high16 v2, 0x41400000    # 12.0f

    packed-switch v7, :pswitch_data_0

    .line 114
    iget-object v0, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x40133333    # 2.3f

    .line 115
    iget-object v1, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_5

    :pswitch_0
    const/16 v0, 0xa

    .line 85
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_5

    :goto_1
    :pswitch_1
    if-gt v6, v0, :cond_11

    const/16 v1, 0xc

    if-ne v6, v1, :cond_f

    const/16 v1, 0xf

    goto :goto_2

    :cond_f
    const/16 v1, 0x9

    :goto_2
    int-to-float v2, v6

    add-int/lit8 v4, v1, -0x2

    int-to-float v4, v4

    .line 63
    new-array v7, v8, [F

    const/high16 v9, 0x40400000    # 3.0f

    aput v9, v7, v3

    const/4 v9, 0x1

    aput v2, v7, v9

    aput v4, v7, v5

    const/4 v4, 0x3

    aput v2, v7, v4

    invoke-direct {p0, p1, v7}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    add-int/lit8 v4, v1, 0x2

    int-to-float v4, v4

    .line 64
    new-array v7, v8, [F

    aput v4, v7, v3

    const/4 v4, 0x1

    aput v2, v7, v4

    const/high16 v4, 0x41a80000    # 21.0f

    aput v4, v7, v5

    const/4 v4, 0x3

    aput v2, v7, v4

    invoke-direct {p0, p1, v7}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    int-to-float v1, v1

    const/high16 v4, 0x40000000    # 2.0f

    .line 65
    iget-object v7, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x6

    goto :goto_1

    :pswitch_2
    const/high16 v6, 0x40200000    # 2.5f

    .line 54
    iget-object v7, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40e00000    # 7.0f

    const/high16 v3, 0x41a80000    # 21.0f

    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x40200000    # 2.5f

    move-object v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 55
    new-array v0, v8, [F

    fill-array-data v0, :array_1

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    const v0, 0x40266666    # 2.6f

    .line 56
    iget-object v1, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41080000    # 8.5f

    const v3, 0x4159999a    # 13.6f

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 57
    new-array v0, v8, [F

    fill-array-data v0, :array_2

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 58
    new-array v0, v8, [F

    fill-array-data v0, :array_3

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_5

    .line 100
    :pswitch_3
    iget-object v0, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v6, 0x3f800000    # 1.0f

    .line 101
    iget-object v7, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40d00000    # 6.5f

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41280000    # 10.5f

    const/high16 v4, 0x41980000    # 19.0f

    const/high16 v5, 0x3f800000    # 1.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 102
    iget-object v7, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41580000    # 13.5f

    const/high16 v3, 0x418c0000    # 17.5f

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto/16 :goto_5

    .line 48
    :pswitch_4
    new-array v0, v4, [F

    fill-array-data v0, :array_4

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 49
    new-array v0, v8, [F

    fill-array-data v0, :array_5

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    const/high16 v4, 0x41a00000    # 20.0f

    .line 50
    iget-object v5, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40800000    # 4.0f

    const/high16 v2, 0x41700000    # 15.0f

    const/high16 v3, 0x41200000    # 10.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    const/high16 v4, 0x41900000    # 18.0f

    .line 51
    iget-object v5, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41600000    # 14.0f

    const/high16 v2, 0x41500000    # 13.0f

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_5

    .line 82
    :pswitch_5
    new-array v0, v8, [F

    fill-array-data v0, :array_6

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_5

    .line 88
    :pswitch_6
    new-array v0, v8, [F

    fill-array-data v0, :array_7

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 89
    new-array v0, v8, [F

    fill-array-data v0, :array_8

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_5

    .line 78
    :pswitch_7
    new-array v0, v8, [F

    fill-array-data v0, :array_9

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 79
    new-array v0, v8, [F

    fill-array-data v0, :array_a

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_5

    .line 96
    :pswitch_8
    iget-object v0, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 97
    new-array v0, v4, [F

    fill-array-data v0, :array_b

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_5

    .line 92
    :pswitch_9
    new-array v0, v6, [F

    fill-array-data v0, :array_c

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 93
    new-array v0, v8, [F

    fill-array-data v0, :array_d

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_5

    .line 43
    :pswitch_a
    new-array v0, v0, [F

    fill-array-data v0, :array_e

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 44
    new-array v0, v8, [F

    fill-array-data v0, :array_f

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 45
    new-array v0, v8, [F

    fill-array-data v0, :array_10

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    goto/16 :goto_5

    .line 37
    :pswitch_b
    iget-object v1, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    move v1, v6

    :goto_3
    if-gt v1, v0, :cond_11

    move v2, v6

    :goto_4
    if-gt v2, v0, :cond_10

    int-to-float v3, v1

    int-to-float v4, v2

    const v5, 0x3fb9999a    # 1.45f

    .line 39
    iget-object v7, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x6

    goto :goto_4

    :cond_10
    add-int/lit8 v1, v1, 0x6

    goto :goto_3

    :pswitch_c
    const/high16 v0, 0x40d00000    # 6.5f

    .line 69
    iget-object v1, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 70
    new-array v0, v8, [F

    fill-array-data v0, :array_11

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 71
    new-array v0, v8, [F

    fill-array-data v0, :array_12

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 72
    new-array v0, v8, [F

    fill-array-data v0, :array_13

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 73
    new-array v0, v8, [F

    fill-array-data v0, :array_14

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 74
    iget-object v0, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x40266666    # 2.6f

    .line 75
    iget-object v1, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_5

    :pswitch_d
    const/4 v0, 0x0

    .line 105
    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v1, 0x3f800000    # 1.0f

    .line 106
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 109
    :pswitch_e
    new-array v0, v8, [F

    fill-array-data v0, :array_15

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 110
    iget-object v0, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 111
    new-array v0, v4, [F

    fill-array-data v0, :array_16

    invoke-direct {p0, p1, v0}, Lapp/avenue/drive/Glyph;->line(Landroid/graphics/Canvas;[F)V

    .line 117
    :cond_11
    :goto_5
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4bec4509 -> :sswitch_e
        -0x4169f0ae -> :sswitch_d
        0x2dca72 -> :sswitch_c
        0x330697 -> :sswitch_b
        0x338af3 -> :sswitch_a
        0x34264a -> :sswitch_9
        0x348b34 -> :sswitch_8
        0x348d9a -> :sswitch_7
        0x5a5ddf8 -> :sswitch_6
        0x6316870 -> :sswitch_5
        0x636ee25 -> :sswitch_4
        0x65825f6 -> :sswitch_3
        0x67413fb -> :sswitch_2
        0x5582bc23 -> :sswitch_1
        0x7d518571 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_e
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 4
        0x40800000    # 4.0f
        0x41200000    # 10.0f
        0x41a00000    # 20.0f
        0x40800000    # 4.0f
        0x41600000    # 14.0f
        0x41a00000    # 20.0f
        0x41366666    # 11.4f
        0x4149999a    # 12.6f
        0x40800000    # 4.0f
        0x41200000    # 10.0f
    .end array-data

    :array_1
    .array-data 4
        0x40a00000    # 5.0f
        0x40e00000    # 7.0f
        0x41900000    # 18.0f
        0x40400000    # 3.0f
    .end array-data

    :array_2
    .array-data 4
        0x41600000    # 14.0f
        0x41400000    # 12.0f
        0x41900000    # 18.0f
        0x41400000    # 12.0f
    .end array-data

    :array_3
    .array-data 4
        0x41600000    # 14.0f
        0x41800000    # 16.0f
        0x41900000    # 18.0f
        0x41800000    # 16.0f
    .end array-data

    :array_4
    .array-data 4
        0x41200000    # 10.0f
        0x41880000    # 17.0f
        0x41200000    # 10.0f
        0x40a00000    # 5.0f
        0x41a00000    # 20.0f
        0x40400000    # 3.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_5
    .array-data 4
        0x41200000    # 10.0f
        0x41000000    # 8.0f
        0x41a00000    # 20.0f
        0x40c00000    # 6.0f
    .end array-data

    :array_6
    .array-data 4
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41980000    # 19.0f
        0x41400000    # 12.0f
    .end array-data

    :array_7
    .array-data 4
        0x40c00000    # 6.0f
        0x40c00000    # 6.0f
        0x41900000    # 18.0f
        0x41900000    # 18.0f
    .end array-data

    :array_8
    .array-data 4
        0x41900000    # 18.0f
        0x40c00000    # 6.0f
        0x40c00000    # 6.0f
        0x41900000    # 18.0f
    .end array-data

    :array_9
    .array-data 4
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41980000    # 19.0f
        0x41400000    # 12.0f
    .end array-data

    :array_a
    .array-data 4
        0x41400000    # 12.0f
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
        0x41980000    # 19.0f
    .end array-data

    :array_b
    .array-data 4
        0x41000000    # 8.0f
        0x40800000    # 4.0f
        0x41a00000    # 20.0f
        0x41400000    # 12.0f
        0x41000000    # 8.0f
        0x41a00000    # 20.0f
        0x41000000    # 8.0f
        0x40800000    # 4.0f
    .end array-data

    :array_c
    .array-data 4
        0x40e00000    # 7.0f
        0x41880000    # 17.0f
        0x41880000    # 17.0f
        0x40e00000    # 7.0f
        0x41100000    # 9.0f
        0x40e00000    # 7.0f
    .end array-data

    :array_d
    .array-data 4
        0x41880000    # 17.0f
        0x40e00000    # 7.0f
        0x41880000    # 17.0f
        0x41700000    # 15.0f
    .end array-data

    :array_e
    .array-data 4
        0x40400000    # 3.0f
        0x40c00000    # 6.0f
        0x41100000    # 9.0f
        0x40400000    # 3.0f
        0x41700000    # 15.0f
        0x40c00000    # 6.0f
        0x41a80000    # 21.0f
        0x40400000    # 3.0f
        0x41a80000    # 21.0f
        0x41900000    # 18.0f
        0x41700000    # 15.0f
        0x41a80000    # 21.0f
        0x41100000    # 9.0f
        0x41900000    # 18.0f
        0x40400000    # 3.0f
        0x41a80000    # 21.0f
        0x40400000    # 3.0f
        0x40c00000    # 6.0f
    .end array-data

    :array_f
    .array-data 4
        0x41100000    # 9.0f
        0x40400000    # 3.0f
        0x41100000    # 9.0f
        0x41900000    # 18.0f
    .end array-data

    :array_10
    .array-data 4
        0x41700000    # 15.0f
        0x40c00000    # 6.0f
        0x41700000    # 15.0f
        0x41a80000    # 21.0f
    .end array-data

    :array_11
    .array-data 4
        0x41400000    # 12.0f
        0x40000000    # 2.0f
        0x41400000    # 12.0f
        0x40a00000    # 5.0f
    .end array-data

    :array_12
    .array-data 4
        0x41400000    # 12.0f
        0x41980000    # 19.0f
        0x41400000    # 12.0f
        0x41b00000    # 22.0f
    .end array-data

    :array_13
    .array-data 4
        0x40000000    # 2.0f
        0x41400000    # 12.0f
        0x40a00000    # 5.0f
        0x41400000    # 12.0f
    .end array-data

    :array_14
    .array-data 4
        0x41980000    # 19.0f
        0x41400000    # 12.0f
        0x41b00000    # 22.0f
        0x41400000    # 12.0f
    .end array-data

    :array_15
    .array-data 4
        0x41900000    # 18.0f
        0x40a00000    # 5.0f
        0x41900000    # 18.0f
        0x41980000    # 19.0f
    .end array-data

    :array_16
    .array-data 4
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x41400000    # 12.0f
        0x40a00000    # 5.0f
        0x41980000    # 19.0f
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
    .end array-data
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 25
    iget v0, p0, Lapp/avenue/drive/Glyph;->size:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 24
    iget v0, p0, Lapp/avenue/drive/Glyph;->size:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 26
    iget-object v0, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 27
    iget-object v0, p0, Lapp/avenue/drive/Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
