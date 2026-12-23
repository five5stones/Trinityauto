.class public final Lapp/avenue/drive/MediaAccess;
.super Landroid/service/notification/NotificationListenerService;
.source "MediaAccess.java"


# static fields
.field public static final CHANGED:Ljava/lang/String; = "app.avenue.trinityv2.MEDIA_ACCESS_CHANGED"

.field private static connected:Lapp/avenue/drive/MediaAccess;

.field private static navigationObserver:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lapp/avenue/drive/NavigationCue;",
            ">;"
        }
    .end annotation
.end field

.field private static navigationPackage:Ljava/lang/String;


# instance fields
.field private activeNavigationKey:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/service/notification/NotificationListenerService;-><init>()V

    return-void
.end method

.method private announce()V
    .locals 2

    .line 98
    new-instance v0, Landroid/content/Intent;

    const-string v1, "app.avenue.trinityv2.MEDIA_ACCESS_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lapp/avenue/drive/MediaAccess;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/avenue/drive/MediaAccess;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private disconnect()V
    .locals 2

    .line 91
    sget-object v0, Lapp/avenue/drive/MediaAccess;->connected:Lapp/avenue/drive/MediaAccess;

    if-eq v0, p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 92
    sput-object v0, Lapp/avenue/drive/MediaAccess;->connected:Lapp/avenue/drive/MediaAccess;

    .line 93
    iput-object v0, p0, Lapp/avenue/drive/MediaAccess;->activeNavigationKey:Ljava/lang/String;

    .line 94
    sget-object v1, Lapp/avenue/drive/MediaAccess;->navigationObserver:Ljava/util/function/Consumer;

    if-eqz v1, :cond_1

    invoke-interface {v1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method static isConnected()Z
    .locals 1

    .line 17
    sget-object v0, Lapp/avenue/drive/MediaAccess;->connected:Lapp/avenue/drive/MediaAccess;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private navigationChanged(Landroid/service/notification/StatusBarNotification;)V
    .locals 2

    .line 57
    sget-object v0, Lapp/avenue/drive/MediaAccess;->connected:Lapp/avenue/drive/MediaAccess;

    if-ne v0, p0, :cond_2

    sget-object v0, Lapp/avenue/drive/MediaAccess;->navigationObserver:Ljava/util/function/Consumer;

    if-nez v0, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lapp/avenue/drive/MediaAccess;->activeNavigationKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lapp/avenue/drive/MediaAccess;->navigationPackage:Ljava/lang/String;

    invoke-static {p1, v0}, Lapp/avenue/drive/NavigationCue;->matches(Landroid/service/notification/StatusBarNotification;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 59
    :cond_1
    invoke-direct {p0}, Lapp/avenue/drive/MediaAccess;->publishNavigation()V

    :cond_2
    :goto_0
    return-void
.end method

.method static observeNavigation(Ljava/lang/String;Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Lapp/avenue/drive/NavigationCue;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 21
    invoke-static {}, Lapp/avenue/drive/MediaAccess;->stopObservingNavigation()V

    .line 22
    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 25
    :cond_0
    sput-object p0, Lapp/avenue/drive/MediaAccess;->navigationPackage:Ljava/lang/String;

    .line 26
    sput-object p1, Lapp/avenue/drive/MediaAccess;->navigationObserver:Ljava/util/function/Consumer;

    .line 27
    sget-object p0, Lapp/avenue/drive/MediaAccess;->connected:Lapp/avenue/drive/MediaAccess;

    if-nez p0, :cond_1

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_0

    .line 28
    :cond_1
    invoke-direct {p0}, Lapp/avenue/drive/MediaAccess;->publishNavigation()V

    :goto_0
    return-void
.end method

.method private publishNavigation()V
    .locals 10

    .line 64
    sget-object v0, Lapp/avenue/drive/MediaAccess;->navigationObserver:Ljava/util/function/Consumer;

    const/4 v1, 0x0

    .line 65
    iput-object v1, p0, Lapp/avenue/drive/MediaAccess;->activeNavigationKey:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 73
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lapp/avenue/drive/MediaAccess;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_3

    .line 78
    array-length v3, v2

    const-wide/high16 v4, -0x8000000000000000L

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v3, :cond_3

    aget-object v7, v2, v6

    .line 79
    invoke-virtual {v7}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v8

    cmp-long v8, v8, v4

    if-gez v8, :cond_1

    goto :goto_2

    .line 80
    :cond_1
    sget-object v8, Lapp/avenue/drive/MediaAccess;->navigationPackage:Ljava/lang/String;

    invoke-static {v7, v8}, Lapp/avenue/drive/NavigationCue;->read(Landroid/service/notification/StatusBarNotification;Ljava/lang/String;)Lapp/avenue/drive/NavigationCue;

    move-result-object v8

    if-nez v8, :cond_2

    goto :goto_2

    .line 83
    :cond_2
    invoke-virtual {v7}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v4

    .line 84
    invoke-virtual {v7}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lapp/avenue/drive/MediaAccess;->activeNavigationKey:Ljava/lang/String;

    move-object v1, v8

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 87
    :cond_3
    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static stopObservingNavigation()V
    .locals 2

    const/4 v0, 0x0

    .line 32
    sput-object v0, Lapp/avenue/drive/MediaAccess;->navigationObserver:Ljava/util/function/Consumer;

    .line 33
    sput-object v0, Lapp/avenue/drive/MediaAccess;->navigationPackage:Ljava/lang/String;

    .line 34
    sget-object v1, Lapp/avenue/drive/MediaAccess;->connected:Lapp/avenue/drive/MediaAccess;

    if-eqz v1, :cond_0

    iput-object v0, v1, Lapp/avenue/drive/MediaAccess;->activeNavigationKey:Ljava/lang/String;

    :cond_0
    return-void
.end method


# virtual methods
.method public onDestroy()V
    .locals 0

    .line 49
    invoke-direct {p0}, Lapp/avenue/drive/MediaAccess;->disconnect()V

    .line 50
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onDestroy()V

    return-void
.end method

.method public onListenerConnected()V
    .locals 0

    .line 38
    sput-object p0, Lapp/avenue/drive/MediaAccess;->connected:Lapp/avenue/drive/MediaAccess;

    .line 39
    invoke-direct {p0}, Lapp/avenue/drive/MediaAccess;->publishNavigation()V

    .line 40
    invoke-direct {p0}, Lapp/avenue/drive/MediaAccess;->announce()V

    return-void
.end method

.method public onListenerDisconnected()V
    .locals 0

    .line 44
    invoke-direct {p0}, Lapp/avenue/drive/MediaAccess;->disconnect()V

    .line 45
    invoke-direct {p0}, Lapp/avenue/drive/MediaAccess;->announce()V

    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lapp/avenue/drive/MediaAccess;->navigationChanged(Landroid/service/notification/StatusBarNotification;)V

    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lapp/avenue/drive/MediaAccess;->navigationChanged(Landroid/service/notification/StatusBarNotification;)V

    return-void
.end method
