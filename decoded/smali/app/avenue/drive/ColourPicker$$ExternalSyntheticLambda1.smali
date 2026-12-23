.class public final synthetic Lapp/avenue/drive/ColourPicker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Lapp/avenue/drive/ColourPicker;

.field public final synthetic f$1:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lapp/avenue/drive/ColourPicker;Landroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/avenue/drive/ColourPicker$$ExternalSyntheticLambda1;->f$0:Lapp/avenue/drive/ColourPicker;

    iput-object p2, p0, Lapp/avenue/drive/ColourPicker$$ExternalSyntheticLambda1;->f$1:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/avenue/drive/ColourPicker$$ExternalSyntheticLambda1;->f$0:Lapp/avenue/drive/ColourPicker;

    iget-object v1, p0, Lapp/avenue/drive/ColourPicker$$ExternalSyntheticLambda1;->f$1:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, p1}, Lapp/avenue/drive/ColourPicker;->lambda$show$1$app-avenue-drive-ColourPicker(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V

    return-void
.end method
