.class Lapp/avenue/drive/DashboardActivity$2;
.super Landroid/content/BroadcastReceiver;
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

    .line 148
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$2;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 149
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$2;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {p1}, Lapp/avenue/drive/DashboardActivity;->access$500(Lapp/avenue/drive/DashboardActivity;)V

    return-void
.end method
