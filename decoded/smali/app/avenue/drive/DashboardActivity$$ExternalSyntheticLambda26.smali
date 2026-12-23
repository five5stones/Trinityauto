.class public final synthetic Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Lapp/avenue/drive/DashboardActivity;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroid/app/AlertDialog;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lapp/avenue/drive/DashboardActivity;Ljava/util/List;Landroid/app/AlertDialog;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda26;->f$0:Lapp/avenue/drive/DashboardActivity;

    iput-object p2, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda26;->f$1:Ljava/util/List;

    iput-object p3, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda26;->f$2:Landroid/app/AlertDialog;

    iput-object p4, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda26;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 9

    .line 0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda26;->f$0:Lapp/avenue/drive/DashboardActivity;

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda26;->f$1:Ljava/util/List;

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda26;->f$2:Landroid/app/AlertDialog;

    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda26;->f$3:Ljava/lang/String;

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-wide v7, p4

    invoke-virtual/range {v0 .. v8}, Lapp/avenue/drive/DashboardActivity;->lambda$choose$27$app-avenue-drive-DashboardActivity(Ljava/util/List;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
