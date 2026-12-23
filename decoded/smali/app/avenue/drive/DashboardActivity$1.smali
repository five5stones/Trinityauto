.class Lapp/avenue/drive/DashboardActivity$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "DashboardActivity.java"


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

    .line 127
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$1;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCapabilitiesChanged$0$app-avenue-drive-DashboardActivity$1(Landroid/net/Network;Z)V
    .locals 2

    .line 131
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$1;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$100(Lapp/avenue/drive/DashboardActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 132
    :cond_0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$1;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$200(Lapp/avenue/drive/DashboardActivity;)Landroid/net/Network;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p2, :cond_1

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$1;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$300(Lapp/avenue/drive/DashboardActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 133
    :goto_1
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$1;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v1, p1}, Lapp/avenue/drive/DashboardActivity;->access$202(Lapp/avenue/drive/DashboardActivity;Landroid/net/Network;)Landroid/net/Network;

    .line 134
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$1;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {p1, p2}, Lapp/avenue/drive/DashboardActivity;->access$302(Lapp/avenue/drive/DashboardActivity;Z)Z

    if-eqz v0, :cond_3

    .line 135
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$1;->this$0:Lapp/avenue/drive/DashboardActivity;

    const-string p2, "networkAvailable()"

    invoke-static {p1, p2}, Lapp/avenue/drive/DashboardActivity;->access$400(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .locals 2

    const/16 v0, 0x10

    .line 129
    invoke-virtual {p2, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p2

    .line 130
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$1;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$000(Lapp/avenue/drive/DashboardActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lapp/avenue/drive/DashboardActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lapp/avenue/drive/DashboardActivity$1$$ExternalSyntheticLambda0;-><init>(Lapp/avenue/drive/DashboardActivity$1;Landroid/net/Network;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
