.class final Lapp/avenue/drive/ActiveRoute;
.super Ljava/lang/Object;
.source "ActiveRoute.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/avenue/drive/ActiveRoute$Snapshot;
    }
.end annotation


# static fields
.field private static final MAX_POINTS:I = 0x493e0

.field private static final PROVIDER:Landroid/net/Uri;

.field static final VELA_TEST:Ljava/lang/String; = "app.vela.trinitytest"


# instance fields
.field private generation:I

.field private final main:Landroid/os/Handler;

.field private pending:Z

.field private final render:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final resolver:Landroid/content/ContentResolver;

.field private revision:Ljava/lang/String;

.field private watching:Z

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    const-string v0, "content://app.vela.trinitytest.active-route"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lapp/avenue/drive/ActiveRoute;->PROVIDER:Landroid/net/Uri;

    return-void
.end method

.method constructor <init>(Landroid/content/ContentResolver;Landroid/os/Handler;Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentResolver;",
            "Landroid/os/Handler;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lapp/avenue/drive/ActiveRoute;->worker:Ljava/util/concurrent/ExecutorService;

    .line 33
    iput-object p1, p0, Lapp/avenue/drive/ActiveRoute;->resolver:Landroid/content/ContentResolver;

    .line 34
    iput-object p2, p0, Lapp/avenue/drive/ActiveRoute;->main:Landroid/os/Handler;

    .line 35
    iput-object p3, p0, Lapp/avenue/drive/ActiveRoute;->render:Ljava/util/function/Consumer;

    return-void
.end method

.method private read(Ljava/lang/String;)Lapp/avenue/drive/ActiveRoute$Snapshot;
    .locals 5

    .line 70
    const-string v0, "[]"

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lapp/avenue/drive/ActiveRoute;->resolver:Landroid/content/ContentResolver;

    sget-object v3, Lapp/avenue/drive/ActiveRoute;->PROVIDER:Landroid/net/Uri;

    const-string v4, "activeRouteV1"

    invoke-virtual {v2, v3, v4, p1, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 72
    const-string v3, "revision"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 73
    const-string v4, "line"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    if-eqz v2, :cond_0

    .line 74
    new-instance v4, Lapp/avenue/drive/ActiveRoute$Snapshot;

    invoke-static {v2}, Lapp/avenue/drive/ActiveRoute;->readLine(Landroid/os/ParcelFileDescriptor;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v3, v2}, Lapp/avenue/drive/ActiveRoute$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v4

    :cond_0
    if-eqz v3, :cond_2

    .line 75
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    new-instance v2, Lapp/avenue/drive/ActiveRoute$Snapshot;

    invoke-direct {v2, v3, v0}, Lapp/avenue/drive/ActiveRoute$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    :goto_0
    return-object v1

    :catch_0
    :cond_2
    if-nez p1, :cond_3

    goto :goto_1

    .line 80
    :cond_3
    new-instance p1, Lapp/avenue/drive/ActiveRoute$Snapshot;

    invoke-direct {p1, v1, v0}, Lapp/avenue/drive/ActiveRoute$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, p1

    :goto_1
    return-object v1
.end method

.method private static readLine(Landroid/os/ParcelFileDescriptor;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 85
    :try_start_0
    new-instance v1, Landroid/util/JsonReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    invoke-direct {v3, p0}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 87
    :try_start_1
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginArray()V

    .line 88
    :goto_0
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 89
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p0

    const v2, 0x493e0

    if-eq p0, v2, :cond_1

    .line 90
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginArray()V

    .line 91
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextDouble()D

    move-result-wide v2

    .line 92
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextDouble()D

    move-result-wide v4

    .line 93
    invoke-virtual {v1}, Landroid/util/JsonReader;->endArray()V

    const-wide v6, -0x3f99800000000000L    # -180.0

    cmpl-double p0, v2, v6

    if-ltz p0, :cond_0

    const-wide v6, 0x4066800000000000L    # 180.0

    cmpg-double p0, v2, v6

    if-gtz p0, :cond_0

    const-wide v6, -0x3fa9800000000000L    # -90.0

    cmpl-double p0, v4, v6

    if-ltz p0, :cond_0

    const-wide v6, 0x4056800000000000L    # 90.0

    cmpg-double p0, v4, v6

    if-gtz p0, :cond_0

    .line 97
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;

    move-result-object p0

    invoke-virtual {p0, v4, v5}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 95
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid route coordinate"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 89
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Route is too large"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 99
    :cond_2
    invoke-virtual {v1}, Landroid/util/JsonReader;->endArray()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 100
    :try_start_2
    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    .line 103
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    .line 85
    :try_start_3
    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    .line 101
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method close()V
    .locals 1

    const/4 v0, 0x0

    .line 64
    invoke-virtual {p0, v0}, Lapp/avenue/drive/ActiveRoute;->watch(Z)V

    .line 65
    iget-object v0, p0, Lapp/avenue/drive/ActiveRoute;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method synthetic lambda$poll$0$app-avenue-drive-ActiveRoute(ILapp/avenue/drive/ActiveRoute$Snapshot;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lapp/avenue/drive/ActiveRoute;->pending:Z

    .line 56
    iget-boolean v0, p0, Lapp/avenue/drive/ActiveRoute;->watching:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lapp/avenue/drive/ActiveRoute;->generation:I

    if-ne p1, v0, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 57
    :cond_0
    iget-object p1, p2, Lapp/avenue/drive/ActiveRoute$Snapshot;->revision:Ljava/lang/String;

    iput-object p1, p0, Lapp/avenue/drive/ActiveRoute;->revision:Ljava/lang/String;

    .line 58
    iget-object p1, p0, Lapp/avenue/drive/ActiveRoute;->render:Ljava/util/function/Consumer;

    iget-object p2, p2, Lapp/avenue/drive/ActiveRoute$Snapshot;->line:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$poll$1$app-avenue-drive-ActiveRoute(Ljava/lang/String;I)V
    .locals 2

    .line 53
    invoke-direct {p0, p1}, Lapp/avenue/drive/ActiveRoute;->read(Ljava/lang/String;)Lapp/avenue/drive/ActiveRoute$Snapshot;

    move-result-object p1

    .line 54
    iget-object v0, p0, Lapp/avenue/drive/ActiveRoute;->main:Landroid/os/Handler;

    new-instance v1, Lapp/avenue/drive/ActiveRoute$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1}, Lapp/avenue/drive/ActiveRoute$$ExternalSyntheticLambda0;-><init>(Lapp/avenue/drive/ActiveRoute;ILapp/avenue/drive/ActiveRoute$Snapshot;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method poll()V
    .locals 4

    .line 48
    iget-boolean v0, p0, Lapp/avenue/drive/ActiveRoute;->watching:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lapp/avenue/drive/ActiveRoute;->pending:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 49
    iput-boolean v0, p0, Lapp/avenue/drive/ActiveRoute;->pending:Z

    .line 50
    iget v0, p0, Lapp/avenue/drive/ActiveRoute;->generation:I

    .line 51
    iget-object v1, p0, Lapp/avenue/drive/ActiveRoute;->revision:Ljava/lang/String;

    .line 52
    iget-object v2, p0, Lapp/avenue/drive/ActiveRoute;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lapp/avenue/drive/ActiveRoute$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v1, v0}, Lapp/avenue/drive/ActiveRoute$$ExternalSyntheticLambda1;-><init>(Lapp/avenue/drive/ActiveRoute;Ljava/lang/String;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method watch(Z)V
    .locals 1

    .line 39
    iget-boolean v0, p0, Lapp/avenue/drive/ActiveRoute;->watching:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 40
    :cond_0
    iput-boolean p1, p0, Lapp/avenue/drive/ActiveRoute;->watching:Z

    .line 41
    iget v0, p0, Lapp/avenue/drive/ActiveRoute;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lapp/avenue/drive/ActiveRoute;->generation:I

    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, Lapp/avenue/drive/ActiveRoute;->revision:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 43
    invoke-virtual {p0}, Lapp/avenue/drive/ActiveRoute;->poll()V

    goto :goto_0

    .line 44
    :cond_1
    iget-object p1, p0, Lapp/avenue/drive/ActiveRoute;->render:Ljava/util/function/Consumer;

    const-string v0, "[]"

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
