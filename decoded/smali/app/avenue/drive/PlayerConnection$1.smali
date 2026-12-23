.class Lapp/avenue/drive/PlayerConnection$1;
.super Landroid/media/session/MediaController$Callback;
.source "PlayerConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/avenue/drive/PlayerConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/avenue/drive/PlayerConnection;


# direct methods
.method constructor <init>(Lapp/avenue/drive/PlayerConnection;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lapp/avenue/drive/PlayerConnection$1;->this$0:Lapp/avenue/drive/PlayerConnection;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .locals 0

    .line 28
    iget-object p1, p0, Lapp/avenue/drive/PlayerConnection$1;->this$0:Lapp/avenue/drive/PlayerConnection;

    invoke-static {p1}, Lapp/avenue/drive/PlayerConnection;->access$000(Lapp/avenue/drive/PlayerConnection;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .locals 0

    .line 27
    iget-object p1, p0, Lapp/avenue/drive/PlayerConnection$1;->this$0:Lapp/avenue/drive/PlayerConnection;

    invoke-static {p1}, Lapp/avenue/drive/PlayerConnection;->access$000(Lapp/avenue/drive/PlayerConnection;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public onSessionDestroyed()V
    .locals 1

    .line 29
    iget-object v0, p0, Lapp/avenue/drive/PlayerConnection$1;->this$0:Lapp/avenue/drive/PlayerConnection;

    invoke-virtual {v0}, Lapp/avenue/drive/PlayerConnection;->refresh()V

    return-void
.end method
