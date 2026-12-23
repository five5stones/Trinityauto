.class public final synthetic Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/avenue/drive/DashboardActivity$DrawerApps;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lapp/avenue/drive/DashboardActivity$DrawerApps;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda11;->f$0:Lapp/avenue/drive/DashboardActivity$DrawerApps;

    iput-object p2, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda11;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda11;->f$0:Lapp/avenue/drive/DashboardActivity$DrawerApps;

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda11;->f$1:Landroid/widget/EditText;

    invoke-static {v0, v1}, Lapp/avenue/drive/DashboardActivity;->lambda$showAppDrawer$23(Lapp/avenue/drive/DashboardActivity$DrawerApps;Landroid/widget/EditText;)V

    return-void
.end method
