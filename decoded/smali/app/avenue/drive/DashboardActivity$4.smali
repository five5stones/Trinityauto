.class Lapp/avenue/drive/DashboardActivity$4;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DashboardActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/avenue/drive/DashboardActivity;->buildMap()V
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

    .line 287
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$4;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 292
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$4;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$1300(Lapp/avenue/drive/DashboardActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getHeight()I

    move-result v0

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$4;->this$0:Lapp/avenue/drive/DashboardActivity;

    const/high16 v2, 0x42900000    # 72.0f

    invoke-static {v1, v2}, Lapp/avenue/drive/DashboardActivity;->access$1400(Lapp/avenue/drive/DashboardActivity;F)I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$4;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {p1}, Lapp/avenue/drive/DashboardActivity;->access$1500(Lapp/avenue/drive/DashboardActivity;)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
