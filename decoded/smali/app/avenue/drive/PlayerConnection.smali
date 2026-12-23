.class final Lapp/avenue/drive/PlayerConnection;
.super Ljava/lang/Object;
.source "PlayerConnection.java"


# static fields
.field static final PLEXAMP:Ljava/lang/String; = "tv.plex.labs.plexamp"

.field static final YOUTUBE_MUSIC:Ljava/lang/String; = "com.google.android.apps.youtube.music"


# instance fields
.field private controller:Landroid/media/session/MediaController;

.field private final listener:Landroid/content/ComponentName;

.field private observing:Z

.field private final onChange:Ljava/lang/Runnable;

.field private final playbackChanged:Landroid/media/session/MediaController$Callback;

.field private preferRadio:Z

.field private preferred:Ljava/lang/String;

.field private radio:Ljava/lang/String;

.field private final sessions:Landroid/media/session/MediaSessionManager;

.field private final sessionsChanged:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;


# direct methods
.method public static synthetic $r8$lambda$VPNETsVdm7LM3w3MKWvabQY3tEw(Lapp/avenue/drive/PlayerConnection;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lapp/avenue/drive/PlayerConnection;->update(Ljava/util/List;)V

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lapp/avenue/drive/PlayerConnection$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lapp/avenue/drive/PlayerConnection$$ExternalSyntheticLambda0;-><init>(Lapp/avenue/drive/PlayerConnection;)V

    iput-object v0, p0, Lapp/avenue/drive/PlayerConnection;->sessionsChanged:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 26
    new-instance v0, Lapp/avenue/drive/PlayerConnection$1;

    invoke-direct {v0, p0}, Lapp/avenue/drive/PlayerConnection$1;-><init>(Lapp/avenue/drive/PlayerConnection;)V

    iput-object v0, p0, Lapp/avenue/drive/PlayerConnection;->playbackChanged:Landroid/media/session/MediaController$Callback;

    .line 33
    const-class v0, Landroid/media/session/MediaSessionManager;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    iput-object v0, p0, Lapp/avenue/drive/PlayerConnection;->sessions:Landroid/media/session/MediaSessionManager;

    .line 34
    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Lapp/avenue/drive/MediaAccess;

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v0, p0, Lapp/avenue/drive/PlayerConnection;->listener:Landroid/content/ComponentName;

    .line 35
    iput-object p2, p0, Lapp/avenue/drive/PlayerConnection;->onChange:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lapp/avenue/drive/PlayerConnection;)Ljava/lang/Runnable;
    .locals 0

    .line 12
    iget-object p0, p0, Lapp/avenue/drive/PlayerConnection;->onChange:Ljava/lang/Runnable;

    return-object p0
.end method

.method static isPlaying(Landroid/media/session/PlaybackState;)Z
    .locals 2

    if-eqz p0, :cond_1

    .line 95
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 96
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    .line 97
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    .line 98
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 99
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result p0

    const/4 v0, 0x5

    if-ne p0, v0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private update(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 72
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaController;

    .line 73
    invoke-virtual {v3}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 74
    iget-object v5, p0, Lapp/avenue/drive/PlayerConnection;->radio:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 75
    iget-object v6, p0, Lapp/avenue/drive/PlayerConnection;->preferred:Ljava/lang/String;

    if-eqz v6, :cond_2

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    .line 76
    :cond_2
    invoke-virtual {v3}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v6

    .line 77
    invoke-static {v6}, Lapp/avenue/drive/PlayerConnection;->isPlaying(Landroid/media/session/PlaybackState;)Z

    move-result v6

    .line 78
    iget-boolean v7, p0, Lapp/avenue/drive/PlayerConnection;->preferRadio:Z

    if-eqz v7, :cond_3

    if-nez v5, :cond_3

    if-nez v6, :cond_3

    goto :goto_0

    :cond_3
    if-eqz v6, :cond_4

    const/16 v6, 0x8

    goto :goto_1

    :cond_4
    move v6, v1

    :goto_1
    if-eqz v5, :cond_5

    if-eqz v7, :cond_5

    const/4 v5, 0x4

    goto :goto_2

    :cond_5
    move v5, v1

    :goto_2
    add-int/2addr v6, v5

    .line 80
    iget-object v5, p0, Lapp/avenue/drive/PlayerConnection;->preferred:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, "com.google.android.apps.youtube.music"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, "tv.plex.labs.plexamp"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_3

    :cond_6
    const/4 v4, 0x1

    goto :goto_4

    :cond_7
    :goto_3
    const/4 v4, 0x2

    :goto_4
    add-int/2addr v6, v4

    if-le v6, v2, :cond_1

    move-object v0, v3

    move v2, v6

    goto :goto_0

    .line 86
    :cond_8
    iget-object p1, p0, Lapp/avenue/drive/PlayerConnection;->controller:Landroid/media/session/MediaController;

    if-eqz p1, :cond_9

    if-eqz v0, :cond_9

    .line 87
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    iget-object v1, p0, Lapp/avenue/drive/PlayerConnection;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 88
    :cond_9
    iget-object p1, p0, Lapp/avenue/drive/PlayerConnection;->controller:Landroid/media/session/MediaController;

    if-eqz p1, :cond_a

    iget-object v1, p0, Lapp/avenue/drive/PlayerConnection;->playbackChanged:Landroid/media/session/MediaController$Callback;

    invoke-virtual {p1, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    .line 89
    :cond_a
    iput-object v0, p0, Lapp/avenue/drive/PlayerConnection;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_b

    .line 90
    iget-object p1, p0, Lapp/avenue/drive/PlayerConnection;->playbackChanged:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, p1}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;)V

    .line 91
    :cond_b
    iget-object p1, p0, Lapp/avenue/drive/PlayerConnection;->onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method current()Landroid/media/session/MediaController;
    .locals 1

    .line 67
    iget-object v0, p0, Lapp/avenue/drive/PlayerConnection;->controller:Landroid/media/session/MediaController;

    return-object v0
.end method

.method hasAccess()Z
    .locals 1

    .line 66
    iget-boolean v0, p0, Lapp/avenue/drive/PlayerConnection;->observing:Z

    return v0
.end method

.method refresh()V
    .locals 4

    .line 47
    :try_start_0
    iget-object v0, p0, Lapp/avenue/drive/PlayerConnection;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v1, p0, Lapp/avenue/drive/PlayerConnection;->listener:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 48
    iget-boolean v1, p0, Lapp/avenue/drive/PlayerConnection;->observing:Z

    if-nez v1, :cond_0

    .line 49
    iget-object v1, p0, Lapp/avenue/drive/PlayerConnection;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v2, p0, Lapp/avenue/drive/PlayerConnection;->sessionsChanged:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v3, p0, Lapp/avenue/drive/PlayerConnection;->listener:Landroid/content/ComponentName;

    invoke-virtual {v1, v2, v3}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;)V

    const/4 v1, 0x1

    .line 50
    iput-boolean v1, p0, Lapp/avenue/drive/PlayerConnection;->observing:Z

    .line 52
    :cond_0
    invoke-direct {p0, v0}, Lapp/avenue/drive/PlayerConnection;->update(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 54
    :catch_0
    invoke-virtual {p0}, Lapp/avenue/drive/PlayerConnection;->stop()V

    .line 55
    iget-object v0, p0, Lapp/avenue/drive/PlayerConnection;->onChange:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method start(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 39
    iput-object p1, p0, Lapp/avenue/drive/PlayerConnection;->preferred:Ljava/lang/String;

    .line 40
    iput-object p2, p0, Lapp/avenue/drive/PlayerConnection;->radio:Ljava/lang/String;

    .line 41
    iput-boolean p3, p0, Lapp/avenue/drive/PlayerConnection;->preferRadio:Z

    .line 42
    invoke-virtual {p0}, Lapp/avenue/drive/PlayerConnection;->refresh()V

    return-void
.end method

.method stop()V
    .locals 2

    .line 60
    iget-boolean v0, p0, Lapp/avenue/drive/PlayerConnection;->observing:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/avenue/drive/PlayerConnection;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v1, p0, Lapp/avenue/drive/PlayerConnection;->sessionsChanged:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V

    :cond_0
    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lapp/avenue/drive/PlayerConnection;->observing:Z

    .line 62
    iget-object v0, p0, Lapp/avenue/drive/PlayerConnection;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lapp/avenue/drive/PlayerConnection;->playbackChanged:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    :cond_1
    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lapp/avenue/drive/PlayerConnection;->controller:Landroid/media/session/MediaController;

    return-void
.end method
