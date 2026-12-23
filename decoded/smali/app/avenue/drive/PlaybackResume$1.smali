.class Lapp/avenue/drive/PlaybackResume$1;
.super Landroid/media/browse/MediaBrowser$ConnectionCallback;
.source "PlaybackResume.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/avenue/drive/PlaybackResume;->start(Ljava/lang/String;Ljava/util/function/Consumer;)V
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

    .line 41
    iput-object p1, p0, Lapp/avenue/drive/PlaybackResume$1;->this$0:Lapp/avenue/drive/PlaybackResume;

    iput p2, p0, Lapp/avenue/drive/PlaybackResume$1;->val$request:I

    invoke-direct {p0}, Landroid/media/browse/MediaBrowser$ConnectionCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 2

    .line 43
    iget v0, p0, Lapp/avenue/drive/PlaybackResume$1;->val$request:I

    iget-object v1, p0, Lapp/avenue/drive/PlaybackResume$1;->this$0:Lapp/avenue/drive/PlaybackResume;

    invoke-static {v1}, Lapp/avenue/drive/PlaybackResume;->access$000(Lapp/avenue/drive/PlaybackResume;)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lapp/avenue/drive/PlaybackResume$1;->this$0:Lapp/avenue/drive/PlaybackResume;

    invoke-static {v0}, Lapp/avenue/drive/PlaybackResume;->access$100(Lapp/avenue/drive/PlaybackResume;)V

    :cond_0
    return-void
.end method

.method public onConnectionFailed()V
    .locals 2

    .line 47
    iget v0, p0, Lapp/avenue/drive/PlaybackResume$1;->val$request:I

    iget-object v1, p0, Lapp/avenue/drive/PlaybackResume$1;->this$0:Lapp/avenue/drive/PlaybackResume;

    invoke-static {v1}, Lapp/avenue/drive/PlaybackResume;->access$000(Lapp/avenue/drive/PlaybackResume;)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lapp/avenue/drive/PlaybackResume$1;->this$0:Lapp/avenue/drive/PlaybackResume;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lapp/avenue/drive/PlaybackResume;->access$200(Lapp/avenue/drive/PlaybackResume;Z)V

    :cond_0
    return-void
.end method

.method public onConnectionSuspended()V
    .locals 2

    .line 51
    iget v0, p0, Lapp/avenue/drive/PlaybackResume$1;->val$request:I

    iget-object v1, p0, Lapp/avenue/drive/PlaybackResume$1;->this$0:Lapp/avenue/drive/PlaybackResume;

    invoke-static {v1}, Lapp/avenue/drive/PlaybackResume;->access$000(Lapp/avenue/drive/PlaybackResume;)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lapp/avenue/drive/PlaybackResume$1;->this$0:Lapp/avenue/drive/PlaybackResume;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lapp/avenue/drive/PlaybackResume;->access$200(Lapp/avenue/drive/PlaybackResume;Z)V

    :cond_0
    return-void
.end method
