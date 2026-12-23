.class public final synthetic Lapp/avenue/drive/DashboardActivity$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/avenue/drive/DashboardActivity$1;

.field public final synthetic f$1:Landroid/net/Network;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lapp/avenue/drive/DashboardActivity$1;Landroid/net/Network;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$1$$ExternalSyntheticLambda0;->f$0:Lapp/avenue/drive/DashboardActivity$1;

    iput-object p2, p0, Lapp/avenue/drive/DashboardActivity$1$$ExternalSyntheticLambda0;->f$1:Landroid/net/Network;

    iput-boolean p3, p0, Lapp/avenue/drive/DashboardActivity$1$$ExternalSyntheticLambda0;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$1$$ExternalSyntheticLambda0;->f$0:Lapp/avenue/drive/DashboardActivity$1;

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$1$$ExternalSyntheticLambda0;->f$1:Landroid/net/Network;

    iget-boolean v2, p0, Lapp/avenue/drive/DashboardActivity$1$$ExternalSyntheticLambda0;->f$2:Z

    invoke-virtual {v0, v1, v2}, Lapp/avenue/drive/DashboardActivity$1;->lambda$onCapabilitiesChanged$0$app-avenue-drive-DashboardActivity$1(Landroid/net/Network;Z)V

    return-void
.end method
