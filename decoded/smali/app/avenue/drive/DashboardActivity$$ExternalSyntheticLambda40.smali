.class public final synthetic Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/avenue/drive/DashboardActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lapp/avenue/drive/DashboardActivity;ILandroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda40;->f$0:Lapp/avenue/drive/DashboardActivity;

    iput p2, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda40;->f$1:I

    iput-object p3, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda40;->f$2:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda40;->f$0:Lapp/avenue/drive/DashboardActivity;

    iget v1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda40;->f$1:I

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda40;->f$2:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Lapp/avenue/drive/DashboardActivity;->lambda$updateArt$30$app-avenue-drive-DashboardActivity(ILandroid/graphics/Bitmap;)V

    return-void
.end method
