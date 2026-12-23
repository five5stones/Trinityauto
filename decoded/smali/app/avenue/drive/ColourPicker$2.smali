.class Lapp/avenue/drive/ColourPicker$2;
.super Ljava/lang/Object;
.source "ColourPicker.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/avenue/drive/ColourPicker;->createHueSlider()Landroid/widget/SeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/avenue/drive/ColourPicker;


# direct methods
.method constructor <init>(Lapp/avenue/drive/ColourPicker;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lapp/avenue/drive/ColourPicker$2;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    if-eqz p3, :cond_0

    .line 161
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker$2;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p1}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object p1

    const/4 p3, 0x0

    int-to-float p2, p2

    aput p2, p1, p3

    .line 162
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker$2;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p1}, Lapp/avenue/drive/ColourPicker;->access$600(Lapp/avenue/drive/ColourPicker;)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
