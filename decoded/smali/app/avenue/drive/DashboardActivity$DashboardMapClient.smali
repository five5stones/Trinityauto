.class final Lapp/avenue/drive/DashboardActivity$DashboardMapClient;
.super Landroid/webkit/WebViewClient;
.source "DashboardActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/avenue/drive/DashboardActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DashboardMapClient"
.end annotation


# instance fields
.field final synthetic this$0:Lapp/avenue/drive/DashboardActivity;


# direct methods
.method private constructor <init>(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    .line 1392
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lapp/avenue/drive/DashboardActivity;Lapp/avenue/drive/DashboardActivity$1;)V
    .locals 0

    .line 1392
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    return-void
.end method

.method private emptyResponse()Landroid/webkit/WebResourceResponse;
    .locals 8

    .line 1412
    new-instance v7, Landroid/webkit/WebResourceResponse;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v5

    new-instance v6, Ljava/io/ByteArrayInputStream;

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v1, "text/plain"

    const-string v2, "UTF-8"

    const/16 v3, 0x194

    const-string v4, "Not found"

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v7
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .line 1427
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;->this$0:Lapp/avenue/drive/DashboardActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lapp/avenue/drive/DashboardActivity;->access$2702(Lapp/avenue/drive/DashboardActivity;Z)Z

    .line 1428
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;->this$0:Lapp/avenue/drive/DashboardActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "setVisible("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$100(Lapp/avenue/drive/DashboardActivity;)Z

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lapp/avenue/drive/DashboardActivity;->access$400(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;)V

    .line 1429
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;->this$0:Lapp/avenue/drive/DashboardActivity;

    const-string p2, ""

    invoke-static {p1, p2}, Lapp/avenue/drive/DashboardActivity;->access$2802(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1430
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {p1}, Lapp/avenue/drive/DashboardActivity;->access$700(Lapp/avenue/drive/DashboardActivity;)V

    .line 1431
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {p1}, Lapp/avenue/drive/DashboardActivity;->access$2900(Lapp/avenue/drive/DashboardActivity;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lapp/avenue/drive/DashboardActivity;->access$3000(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;)V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 4

    .line 1394
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    .line 1395
    const-string p2, "avenue.local"

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1396
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 1398
    const-string p2, "/map.html"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "text/html"

    goto :goto_2

    .line 1399
    :cond_1
    const-string p2, "/maplibre-gl.css"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    const-string p2, "/leaflet.css"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_1

    .line 1400
    :cond_2
    const-string p2, "/island.js"
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-nez p2, :cond_4
    const-string p2, "/drive.js"
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-nez p2, :cond_4
    const-string p2, "/map.js"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    const-string p2, "/maplibre-gl.js"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    const-string p2, "/leaflet.js"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_0

    .line 1403
    :cond_3
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;->emptyResponse()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 1401
    :cond_4
    :goto_0
    const-string p2, "application/javascript"

    goto :goto_2

    .line 1399
    :cond_5
    :goto_1
    const-string p2, "text/css"

    .line 1405
    :goto_2
    :try_start_0
    new-instance v0, Landroid/webkit/WebResourceResponse;

    const-string v1, "UTF-8"

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-virtual {v2}, Lapp/avenue/drive/DashboardActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, p2, v1, p1}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 1407
    :catch_0
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;->emptyResponse()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 3

    .line 1417
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 1418
    :cond_0
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    .line 1419
    const-string v1, "https"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "avenue.local"

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->hasGesture()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1420
    :try_start_0
    iget-object p2, p0, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;->this$0:Lapp/avenue/drive/DashboardActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p2, v1}, Lapp/avenue/drive/DashboardActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return v0
.end method
