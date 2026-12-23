.class final Lapp/avenue/drive/PlaybackResume;
.super Ljava/lang/Object;
.source "PlaybackResume.java"


# instance fields
.field private attempt:I

.field private browser:Landroid/media/browse/MediaBrowser;

.field private completion:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private controller:Landroid/media/session/MediaController;

.field private final main:Landroid/os/Handler;

.field private playback:Landroid/media/session/MediaController$Callback;

.field private final timeout:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lapp/avenue/drive/PlaybackResume$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lapp/avenue/drive/PlaybackResume$$ExternalSyntheticLambda0;-><init>(Lapp/avenue/drive/PlaybackResume;)V

    iput-object v0, p0, Lapp/avenue/drive/PlaybackResume;->timeout:Ljava/lang/Runnable;

    .line 27
    iput-object p1, p0, Lapp/avenue/drive/PlaybackResume;->context:Landroid/content/Context;

    .line 28
    iput-object p2, p0, Lapp/avenue/drive/PlaybackResume;->main:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lapp/avenue/drive/PlaybackResume;)I
    .locals 0

    .line 16
    iget p0, p0, Lapp/avenue/drive/PlaybackResume;->attempt:I

    return p0
.end method

.method static synthetic access$100(Lapp/avenue/drive/PlaybackResume;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Lapp/avenue/drive/PlaybackResume;->play()V

    return-void
.end method

.method static synthetic access$200(Lapp/avenue/drive/PlaybackResume;Z)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lapp/avenue/drive/PlaybackResume;->finish(Z)V

    return-void
.end method

.method private finish(Z)V
    .locals 1

    .line 105
    iget-object v0, p0, Lapp/avenue/drive/PlaybackResume;->completion:Ljava/util/function/Consumer;

    .line 106
    invoke-virtual {p0}, Lapp/avenue/drive/PlaybackResume;->cancel()V

    if-eqz v0, :cond_0

    .line 107
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private play()V
    .locals 6

    .line 66
    iget v0, p0, Lapp/avenue/drive/PlaybackResume;->attempt:I

    const/4 v1, 0x0

    .line 68
    :try_start_0
    new-instance v2, Landroid/media/session/MediaController;

    iget-object v3, p0, Lapp/avenue/drive/PlaybackResume;->context:Landroid/content/Context;

    iget-object v4, p0, Lapp/avenue/drive/PlaybackResume;->browser:Landroid/media/browse/MediaBrowser;

    invoke-virtual {v4}, Landroid/media/browse/MediaBrowser;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/media/session/MediaController;-><init>(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)V

    iput-object v2, p0, Lapp/avenue/drive/PlaybackResume;->controller:Landroid/media/session/MediaController;

    .line 69
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v2

    .line 70
    invoke-static {v2}, Lapp/avenue/drive/PlayerConnection;->isPlaying(Landroid/media/session/PlaybackState;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v0, 0x1

    .line 71
    invoke-direct {p0, v0}, Lapp/avenue/drive/PlaybackResume;->finish(Z)V

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_1

    .line 72
    invoke-virtual {v2}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v2

    const-wide/16 v4, 0x204

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1

    .line 74
    new-instance v2, Lapp/avenue/drive/PlaybackResume$2;

    invoke-direct {v2, p0, v0}, Lapp/avenue/drive/PlaybackResume$2;-><init>(Lapp/avenue/drive/PlaybackResume;I)V

    iput-object v2, p0, Lapp/avenue/drive/PlaybackResume;->playback:Landroid/media/session/MediaController$Callback;

    .line 83
    iget-object v0, p0, Lapp/avenue/drive/PlaybackResume;->controller:Landroid/media/session/MediaController;

    iget-object v3, p0, Lapp/avenue/drive/PlaybackResume;->main:Landroid/os/Handler;

    invoke-virtual {v0, v2, v3}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 84
    iget-object v0, p0, Lapp/avenue/drive/PlaybackResume;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->play()V

    goto :goto_0

    .line 86
    :cond_1
    invoke-direct {p0, v1}, Lapp/avenue/drive/PlaybackResume;->finish(Z)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 89
    :catch_0
    invoke-direct {p0, v1}, Lapp/avenue/drive/PlaybackResume;->finish(Z)V

    :goto_0
    return-void
.end method


# virtual methods
.method cancel()V
    .locals 3

    .line 94
    iget v0, p0, Lapp/avenue/drive/PlaybackResume;->attempt:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lapp/avenue/drive/PlaybackResume;->attempt:I

    .line 95
    iget-object v0, p0, Lapp/avenue/drive/PlaybackResume;->main:Landroid/os/Handler;

    iget-object v1, p0, Lapp/avenue/drive/PlaybackResume;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 96
    iput-object v0, p0, Lapp/avenue/drive/PlaybackResume;->completion:Ljava/util/function/Consumer;

    .line 97
    iget-object v1, p0, Lapp/avenue/drive/PlaybackResume;->playback:Landroid/media/session/MediaController$Callback;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lapp/avenue/drive/PlaybackResume;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    .line 98
    :cond_0
    iput-object v0, p0, Lapp/avenue/drive/PlaybackResume;->playback:Landroid/media/session/MediaController$Callback;

    .line 99
    iget-object v1, p0, Lapp/avenue/drive/PlaybackResume;->browser:Landroid/media/browse/MediaBrowser;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/media/browse/MediaBrowser;->disconnect()V

    .line 100
    :cond_1
    iput-object v0, p0, Lapp/avenue/drive/PlaybackResume;->controller:Landroid/media/session/MediaController;

    .line 101
    iput-object v0, p0, Lapp/avenue/drive/PlaybackResume;->browser:Landroid/media/browse/MediaBrowser;

    return-void
.end method

.method synthetic lambda$new$0$app-avenue-drive-PlaybackResume()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 19
    invoke-direct {p0, v0}, Lapp/avenue/drive/PlaybackResume;->finish(Z)V

    return-void
.end method

.method pending()Z
    .locals 1

    .line 31
    iget-object v0, p0, Lapp/avenue/drive/PlaybackResume;->completion:Ljava/util/function/Consumer;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method start(Ljava/lang/String;Ljava/util/function/Consumer;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 34
    invoke-virtual {p0}, Lapp/avenue/drive/PlaybackResume;->cancel()V

    .line 35
    iput-object p2, p0, Lapp/avenue/drive/PlaybackResume;->completion:Ljava/util/function/Consumer;

    .line 36
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.media.browse.MediaBrowserService"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 37
    iget-object p2, p0, Lapp/avenue/drive/PlaybackResume;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/pm/ResolveInfo;

    .line 38
    iget-object v1, p2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-eqz v1, :cond_0

    iget-object v1, p2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-boolean v1, v1, Landroid/content/pm/ServiceInfo;->exported:Z

    if-nez v1, :cond_1

    goto :goto_0

    .line 39
    :cond_1
    iget p1, p0, Lapp/avenue/drive/PlaybackResume;->attempt:I

    .line 40
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object p2, p2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object p2, p2, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v1, v2, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    new-instance p2, Landroid/media/browse/MediaBrowser;

    iget-object v2, p0, Lapp/avenue/drive/PlaybackResume;->context:Landroid/content/Context;

    new-instance v3, Lapp/avenue/drive/PlaybackResume$1;

    invoke-direct {v3, p0, p1}, Lapp/avenue/drive/PlaybackResume$1;-><init>(Lapp/avenue/drive/PlaybackResume;I)V

    const/4 p1, 0x0

    invoke-direct {p2, v2, v1, v3, p1}, Landroid/media/browse/MediaBrowser;-><init>(Landroid/content/Context;Landroid/content/ComponentName;Landroid/media/browse/MediaBrowser$ConnectionCallback;Landroid/os/Bundle;)V

    iput-object p2, p0, Lapp/avenue/drive/PlaybackResume;->browser:Landroid/media/browse/MediaBrowser;

    .line 55
    :try_start_0
    invoke-virtual {p2}, Landroid/media/browse/MediaBrowser;->connect()V

    .line 56
    iget-object p1, p0, Lapp/avenue/drive/PlaybackResume;->main:Landroid/os/Handler;

    iget-object p2, p0, Lapp/avenue/drive/PlaybackResume;->timeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1770

    invoke-virtual {p1, p2, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 58
    :catch_0
    invoke-direct {p0, v0}, Lapp/avenue/drive/PlaybackResume;->finish(Z)V

    :goto_1
    return-void

    .line 62
    :cond_2
    invoke-direct {p0, v0}, Lapp/avenue/drive/PlaybackResume;->finish(Z)V

    return-void
.end method
