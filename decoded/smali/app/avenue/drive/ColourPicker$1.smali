.class Lapp/avenue/drive/ColourPicker$1;
.super Ljava/lang/Object;
.source "ColourPicker.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/avenue/drive/ColourPicker;->show()V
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

    .line 111
    iput-object p1, p0, Lapp/avenue/drive/ColourPicker$1;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 114
    iget-object p2, p0, Lapp/avenue/drive/ColourPicker$1;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p2}, Lapp/avenue/drive/ColourPicker;->access$000(Lapp/avenue/drive/ColourPicker;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 115
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 116
    invoke-static {}, Lapp/avenue/drive/ColourPicker;->access$100()Ljava/util/regex/Pattern;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->matches()Z

    move-result p2

    if-nez p2, :cond_1

    return-void

    .line 117
    :cond_1
    iget-object p2, p0, Lapp/avenue/drive/ColourPicker$1;->this$0:Lapp/avenue/drive/ColourPicker;

    const-string p3, "#"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_2

    goto :goto_0

    :cond_2
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-static {p2, p1}, Lapp/avenue/drive/ColourPicker;->access$202(Lapp/avenue/drive/ColourPicker;I)I

    .line 118
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker$1;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p1}, Lapp/avenue/drive/ColourPicker;->access$200(Lapp/avenue/drive/ColourPicker;)I

    move-result p1

    iget-object p2, p0, Lapp/avenue/drive/ColourPicker$1;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p2}, Lapp/avenue/drive/ColourPicker;->access$300(Lapp/avenue/drive/ColourPicker;)[F

    move-result-object p2

    invoke-static {p1, p2}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 119
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker$1;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p1}, Lapp/avenue/drive/ColourPicker;->access$400(Lapp/avenue/drive/ColourPicker;)Landroid/widget/EditText;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 120
    iget-object p1, p0, Lapp/avenue/drive/ColourPicker$1;->this$0:Lapp/avenue/drive/ColourPicker;

    invoke-static {p1}, Lapp/avenue/drive/ColourPicker;->access$500(Lapp/avenue/drive/ColourPicker;)V

    return-void
.end method
