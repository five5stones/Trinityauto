.class final Lapp/avenue/drive/ActiveRoute$Snapshot;
.super Ljava/lang/Object;
.source "ActiveRoute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/avenue/drive/ActiveRoute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Snapshot"
.end annotation


# instance fields
.field final line:Ljava/lang/String;

.field final revision:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iput-object p1, p0, Lapp/avenue/drive/ActiveRoute$Snapshot;->revision:Ljava/lang/String;

    .line 111
    iput-object p2, p0, Lapp/avenue/drive/ActiveRoute$Snapshot;->line:Ljava/lang/String;

    return-void
.end method
