.class Lapp/avenue/drive/DashboardActivity$5;
.super Ljava/lang/Object;
.source "DashboardActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/avenue/drive/DashboardActivity;->buildMedia()V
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

    .line 482
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$5;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    if-eqz p3, :cond_0

    .line 484
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$5;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {p1}, Lapp/avenue/drive/DashboardActivity;->access$1800(Lapp/avenue/drive/DashboardActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p3, p0, Lapp/avenue/drive/DashboardActivity$5;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {p3}, Lapp/avenue/drive/DashboardActivity;->access$1600(Lapp/avenue/drive/DashboardActivity;)J

    move-result-wide v0

    int-to-long p2, p2

    mul-long/2addr v0, p2

    const-wide/16 p2, 0x3e8

    div-long/2addr v0, p2

    invoke-static {v0, v1}, Lapp/avenue/drive/DashboardActivity;->access$1700(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 486
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$5;->this$0:Lapp/avenue/drive/DashboardActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lapp/avenue/drive/DashboardActivity;->access$1902(Lapp/avenue/drive/DashboardActivity;Z)Z

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 5

    .line 488
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$5;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$1000(Lapp/avenue/drive/DashboardActivity;)Lapp/avenue/drive/PlayerConnection;

    move-result-object v0

    invoke-virtual {v0}, Lapp/avenue/drive/PlayerConnection;->current()Landroid/media/session/MediaController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 489
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$5;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v1}, Lapp/avenue/drive/DashboardActivity;->access$1600(Lapp/avenue/drive/DashboardActivity;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v1

    const-wide/16 v2, 0x100

    invoke-static {v1, v2, v3}, Lapp/avenue/drive/DashboardActivity;->access$2000(Landroid/media/session/PlaybackState;J)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 490
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$5;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v1}, Lapp/avenue/drive/DashboardActivity;->access$1600(Lapp/avenue/drive/DashboardActivity;)J

    move-result-wide v1

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    int-to-long v3, p1

    mul-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Landroid/media/session/MediaController$TransportControls;->seekTo(J)V

    .line 492
    :cond_0
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$5;->this$0:Lapp/avenue/drive/DashboardActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lapp/avenue/drive/DashboardActivity;->access$1902(Lapp/avenue/drive/DashboardActivity;Z)Z

    return-void
.end method
