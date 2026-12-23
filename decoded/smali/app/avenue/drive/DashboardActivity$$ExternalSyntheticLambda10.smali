.class public final synthetic Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Lapp/avenue/drive/DashboardActivity;

.field public final synthetic f$1:Lapp/avenue/drive/DashboardActivity$DrawerApps;

.field public final synthetic f$2:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lapp/avenue/drive/DashboardActivity;Lapp/avenue/drive/DashboardActivity$DrawerApps;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda10;->f$0:Lapp/avenue/drive/DashboardActivity;

    iput-object p2, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda10;->f$1:Lapp/avenue/drive/DashboardActivity$DrawerApps;

    iput-object p3, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda10;->f$2:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 8

    .line 0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda10;->f$0:Lapp/avenue/drive/DashboardActivity;

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda10;->f$1:Lapp/avenue/drive/DashboardActivity$DrawerApps;

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda10;->f$2:Landroid/app/Dialog;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-wide v6, p4

    invoke-virtual/range {v0 .. v7}, Lapp/avenue/drive/DashboardActivity;->lambda$showAppDrawer$22$app-avenue-drive-DashboardActivity(Lapp/avenue/drive/DashboardActivity$DrawerApps;Landroid/app/Dialog;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
