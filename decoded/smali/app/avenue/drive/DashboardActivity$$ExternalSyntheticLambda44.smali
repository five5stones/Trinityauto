.class public final synthetic Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda44;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lapp/avenue/drive/DashboardActivity;

.field public final synthetic f$1:[Lapp/avenue/drive/Palette;

.field public final synthetic f$2:Landroid/widget/RadioGroup;

.field public final synthetic f$3:Landroid/widget/RadioButton;


# direct methods
.method public synthetic constructor <init>(Lapp/avenue/drive/DashboardActivity;[Lapp/avenue/drive/Palette;Landroid/widget/RadioGroup;Landroid/widget/RadioButton;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda44;->f$0:Lapp/avenue/drive/DashboardActivity;

    iput-object p2, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda44;->f$1:[Lapp/avenue/drive/Palette;

    iput-object p3, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda44;->f$2:Landroid/widget/RadioGroup;

    iput-object p4, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda44;->f$3:Landroid/widget/RadioButton;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda44;->f$0:Lapp/avenue/drive/DashboardActivity;

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda44;->f$1:[Lapp/avenue/drive/Palette;

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda44;->f$2:Landroid/widget/RadioGroup;

    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda44;->f$3:Landroid/widget/RadioButton;

    move-object v4, p1

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Lapp/avenue/drive/DashboardActivity;->lambda$showAppearance$21$app-avenue-drive-DashboardActivity([Lapp/avenue/drive/Palette;Landroid/widget/RadioGroup;Landroid/widget/RadioButton;Landroid/content/DialogInterface;I)V

    return-void
.end method
