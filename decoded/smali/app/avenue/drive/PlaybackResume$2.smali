.class Lapp/avenue/drive/PlaybackResume$2;
.super Landroid/media/session/MediaController$Callback;
.source "PlaybackResume.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/avenue/drive/PlaybackResume;->play()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/avenue/drive/PlaybackResume;

.field final synthetic val$request:I


# direct methods
.method constructor <init>(Lapp/avenue/drive/PlaybackResume;I)V
    .locals 0

    .line 74
    iput-object p1, p0, Lapp/avenue/drive/PlaybackResume$2;->this$0:Lapp/avenue/drive/PlaybackResume;

    iput p2, p0, Lapp/avenue/drive/PlaybackResume$2;->val$request:I

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .locals 2

    .line 76
    iget v0, p0, Lapp/avenue/drive/PlaybackResume$2;->val$request:I

    iget-object v1, p0, Lapp/avenue/drive/PlaybackResume$2;->this$0:Lapp/avenue/drive/PlaybackResume;

    invoke-static {v1}, Lapp/avenue/drive/PlaybackResume;->access$000(Lapp/avenue/drive/PlaybackResume;)I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Lapp/avenue/drive/PlayerConnection;->isPlaying(Landroid/media/session/PlaybackState;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lapp/avenue/drive/PlaybackResume$2;->this$0:Lapp/avenue/drive/PlaybackResume;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lapp/avenue/drive/PlaybackResume;->access$200(Lapp/avenue/drive/PlaybackResume;Z)V

    :cond_0
    return-void
.end method

.method public onSessionDestroyed()V
    .locals 2

    .line 80
    iget v0, p0, Lapp/avenue/drive/PlaybackResume$2;->val$request:I

    iget-object v1, p0, Lapp/avenue/drive/PlaybackResume$2;->this$0:Lapp/avenue/drive/PlaybackResume;

    invoke-static {v1}, Lapp/avenue/drive/PlaybackResume;->access$000(Lapp/avenue/drive/PlaybackResume;)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lapp/avenue/drive/PlaybackResume$2;->this$0:Lapp/avenue/drive/PlaybackResume;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lapp/avenue/drive/PlaybackResume;->access$200(Lapp/avenue/drive/PlaybackResume;Z)V

    :cond_0
    return-void
.end method
