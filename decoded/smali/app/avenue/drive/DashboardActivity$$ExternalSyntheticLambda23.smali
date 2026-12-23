.class public final synthetic Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# instance fields
.field public final synthetic f$0:Lapp/avenue/drive/DashboardActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda23;->f$0:Lapp/avenue/drive/DashboardActivity;

    iput-object p2, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda23;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda23;->f$0:Lapp/avenue/drive/DashboardActivity;

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda23;->f$1:Ljava/lang/String;

    check-cast p1, Lapp/avenue/drive/DashboardActivity$AppEntry;

    invoke-virtual {v0, v1, p1}, Lapp/avenue/drive/DashboardActivity;->lambda$choose$24$app-avenue-drive-DashboardActivity(Ljava/lang/String;Lapp/avenue/drive/DashboardActivity$AppEntry;)I

    move-result p1

    return p1
.end method
