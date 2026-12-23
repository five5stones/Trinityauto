.class Lapp/avenue/drive/DashboardActivity$6;
.super Ljava/lang/Object;
.source "DashboardActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/avenue/drive/DashboardActivity;->watchSearch(Landroid/widget/EditText;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/avenue/drive/DashboardActivity;

.field final synthetic val$changed:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lapp/avenue/drive/DashboardActivity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 857
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$6;->this$0:Lapp/avenue/drive/DashboardActivity;

    iput-object p2, p0, Lapp/avenue/drive/DashboardActivity$6;->val$changed:Ljava/lang/Runnable;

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

    .line 859
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$6;->val$changed:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
