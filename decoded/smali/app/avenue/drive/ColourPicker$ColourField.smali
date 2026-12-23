.class final Lapp/avenue/drive/ColourPicker$ColourField;
.super Landroid/view/View;
.source "ColourPicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/avenue/drive/ColourPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ColourField"
.end annotation


# instance fields
.field private final area:Landroid/graphics/RectF;

.field private drawnHue:F

.field private final paint:Landroid/graphics/Paint;

.field private saturationGradient:Landroid/graphics/Shader;

.field final synthetic this$0:Lapp/avenue/drive/ColourPicker;

.field private valueGradient:Landroid/graphics/Shader;


# direct methods
.method constructor <init>(Lapp/avenue/drive/ColourPicker;Landroid/content/Context;)V
    .locals 0

    .line 231
    iput-object p1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    .line 232
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 225
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    .line 226
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    const/high16 p1, -0x40800000    # -1.0f

    .line 229
    iput p1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->drawnHue:F

    .line 233
    invoke-virtual {p0, p2}, Lapp/avenue/drive/ColourPicker$ColourField;->setFocusable(Z)V

    .line 234
    invoke-virtual {p0, p2}, Lapp/avenue/drive/ColourPicker$ColourField;->setClickable(Z)V

    return-void
.end method

.method private clamp(F)F
    .locals 1

    const/4 v0, 0x0

    .line 311
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 245
    iget v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->drawnHue:F

    iget-object v1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v1}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object v1

    const/4 v2, 0x0

    aget v1, v1, v2

    cmpl-float v0, v0, v1

    const/4 v1, 0x2

    const/4 v3, 0x1

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    .line 246
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v0}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object v0

    aget v0, v0, v2

    const/4 v5, 0x3

    new-array v5, v5, [F

    aput v0, v5, v2

    aput v4, v5, v3

    aput v4, v5, v1

    invoke-static {v5}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v12

    .line 247
    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object v5, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    iget v7, v5, Landroid/graphics/RectF;->left:F

    iget-object v5, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    iget v9, v5, Landroid/graphics/RectF;->right:F

    const/4 v11, -0x1

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v8, 0x0

    const/4 v10, 0x0

    move-object v6, v0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->saturationGradient:Landroid/graphics/Shader;

    .line 249
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v0}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object v0

    aget v0, v0, v2

    iput v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->drawnHue:F

    .line 251
    :cond_0
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 252
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    iget-object v2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->saturationGradient:Landroid/graphics/Shader;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 253
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    iget-object v2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    const/high16 v5, 0x41100000    # 9.0f

    invoke-static {v2, v5}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v6, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v6, v5}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 254
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    iget-object v2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->valueGradient:Landroid/graphics/Shader;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 255
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    iget-object v2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v2, v5}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v6, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v6, v5}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 256
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 258
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v2}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object v2

    aget v2, v2, v3

    iget-object v3, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 259
    iget-object v2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v3}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object v3

    aget v1, v3, v1

    sub-float/2addr v4, v1

    iget-object v1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    mul-float/2addr v4, v1

    add-float/2addr v2, v4

    .line 260
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 261
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v3, v4}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 262
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    const v3, -0xefebe7

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 263
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-static {v1, v3}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v4, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 264
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    iget-object v4, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v4, v6}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 265
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    const/4 v4, -0x1

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 266
    iget-object v1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v1, v3}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 267
    invoke-virtual {p0}, Lapp/avenue/drive/ColourPicker$ColourField;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    iget-object v1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v1, v5}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v2, v5}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lapp/avenue/drive/ColourPicker$ColourField;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 299
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_0
    const v0, 0x3cf5c28f    # 0.03f

    const/4 v1, 0x2

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_0

    .line 305
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 302
    :pswitch_0
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p1}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object p1

    iget-object p2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p2}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object p2

    aget p2, p2, v2

    add-float/2addr p2, v0

    invoke-direct {p0, p2}, Lapp/avenue/drive/ColourPicker$ColourField;->clamp(F)F

    move-result p2

    aput p2, p1, v2

    goto :goto_0

    .line 301
    :pswitch_1
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p1}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object p1

    iget-object p2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p2}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object p2

    aget p2, p2, v2

    sub-float/2addr p2, v0

    invoke-direct {p0, p2}, Lapp/avenue/drive/ColourPicker$ColourField;->clamp(F)F

    move-result p2

    aput p2, p1, v2

    goto :goto_0

    .line 304
    :pswitch_2
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p1}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object p1

    iget-object p2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p2}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object p2

    aget p2, p2, v1

    sub-float/2addr p2, v0

    invoke-direct {p0, p2}, Lapp/avenue/drive/ColourPicker$ColourField;->clamp(F)F

    move-result p2

    aput p2, p1, v1

    goto :goto_0

    .line 303
    :pswitch_3
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p1}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object p1

    iget-object p2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p2}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object p2

    aget p2, p2, v1

    add-float/2addr p2, v0

    invoke-direct {p0, p2}, Lapp/avenue/drive/ColourPicker$ColourField;->clamp(F)F

    move-result p2

    aput p2, p1, v1

    .line 307
    :goto_0
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p1}, Lapp/avenue/drive/ColourPicker;->access$600(Lapp/avenue/drive/ColourPicker;)V

    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onSizeChanged(IIII)V
    .locals 10

    .line 238
    iget-object p3, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    iget-object p4, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    const/high16 v0, 0x41100000    # 9.0f

    invoke-static {p4, v0}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result p4

    int-to-float p4, p4

    iget-object v1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v1, v2}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v3

    iget-object v4, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v4, v0}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v0

    sub-int/2addr p1, v0

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-static {v0, v3}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v0

    iget-object v3, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v3, v2}, Lapp/avenue/drive/ColourPicker;->access$700(Lapp/avenue/drive/ColourPicker;F)I

    move-result v2

    sub-int/2addr p2, v2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p3, p4, v1, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 239
    new-instance p1, Landroid/graphics/LinearGradient;

    iget-object p2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    iget v4, p2, Landroid/graphics/RectF;->top:F

    iget-object p2, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    iget v6, p2, Landroid/graphics/RectF;->bottom:F

    const/high16 v8, -0x1000000

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object p1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->valueGradient:Landroid/graphics/Shader;

    const/high16 p1, -0x40800000    # -1.0f

    .line 241
    iput p1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->drawnHue:F

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 271
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    const/4 v3, 0x0

    if-eq v0, v2, :cond_1

    if-eq v0, v1, :cond_3

    const/4 p1, 0x3

    if-eq v0, p1, :cond_0

    return v2

    .line 282
    :cond_0
    invoke-virtual {p0}, Lapp/avenue/drive/ColourPicker$ColourField;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    return v2

    .line 278
    :cond_1
    invoke-virtual {p0}, Lapp/avenue/drive/ColourPicker$ColourField;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 279
    invoke-virtual {p0}, Lapp/avenue/drive/ColourPicker$ColourField;->performClick()Z

    goto :goto_0

    .line 273
    :cond_2
    invoke-virtual {p0}, Lapp/avenue/drive/ColourPicker$ColourField;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 287
    :cond_3
    :goto_0
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v0}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget-object v4, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v4

    iget-object v4, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v3, v4

    invoke-direct {p0, v3}, Lapp/avenue/drive/ColourPicker$ColourField;->clamp(F)F

    move-result v3

    aput v3, v0, v2

    .line 288
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {v0}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v3, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, v3

    iget-object v3, p0, Lapp/avenue/drive/ColourPicker$ColourField;->area:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr p1, v3

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, p1

    invoke-direct {p0, v3}, Lapp/avenue/drive/ColourPicker$ColourField;->clamp(F)F

    move-result p1

    aput p1, v0, v1

    .line 289
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker$ColourField;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p1}, Lapp/avenue/drive/ColourPicker;->access$600(Lapp/avenue/drive/ColourPicker;)V

    return v2
.end method

.method public performClick()Z
    .locals 1

    .line 294
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method
