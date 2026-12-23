.class public final synthetic Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/avenue/drive/DashboardActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lapp/avenue/drive/DashboardActivity;Landroid/net/Uri;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda20;->f$0:Lapp/avenue/drive/DashboardActivity;

    iput-object p2, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda20;->f$1:Landroid/net/Uri;

    iput p3, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda20;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda20;->f$0:Lapp/avenue/drive/DashboardActivity;

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda20;->f$1:Landroid/net/Uri;

    iget v2, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda20;->f$2:I

    invoke-virtual {v0, v1, v2}, Lapp/avenue/drive/DashboardActivity;->lambda$updateArt$31$app-avenue-drive-DashboardActivity(Landroid/net/Uri;I)V

    return-void
.end method
