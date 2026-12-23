.class Lapp/avenue/drive/DashboardActivity$3;
.super Ljava/lang/Object;
.source "DashboardActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/avenue/drive/DashboardActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/avenue/drive/DashboardActivity;


# direct methods
.method constructor <init>(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$3;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 153
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$3;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$600(Lapp/avenue/drive/DashboardActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$3;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v1}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v1

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 154
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$3;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$700(Lapp/avenue/drive/DashboardActivity;)V

    .line 155
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$3;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$800(Lapp/avenue/drive/DashboardActivity;)Lapp/avenue/drive/ActiveRoute;

    move-result-object v0

    invoke-virtual {v0}, Lapp/avenue/drive/ActiveRoute;->poll()V

    .line 156
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$3;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$904(Lapp/avenue/drive/DashboardActivity;)I

    move-result v0

    rem-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_0

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$3;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$1000(Lapp/avenue/drive/DashboardActivity;)Lapp/avenue/drive/PlayerConnection;

    move-result-object v0

    invoke-virtual {v0}, Lapp/avenue/drive/PlayerConnection;->hasAccess()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$3;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$1000(Lapp/avenue/drive/DashboardActivity;)Lapp/avenue/drive/PlayerConnection;

    move-result-object v0

    invoke-virtual {v0}, Lapp/avenue/drive/PlayerConnection;->refresh()V

    .line 157
    :cond_0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$3;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$1100(Lapp/avenue/drive/DashboardActivity;)V

    .line 158
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$3;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$000(Lapp/avenue/drive/DashboardActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
