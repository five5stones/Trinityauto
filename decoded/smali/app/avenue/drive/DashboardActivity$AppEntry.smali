.class final Lapp/avenue/drive/DashboardActivity$AppEntry;
.super Ljava/lang/Object;
.source "DashboardActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/avenue/drive/DashboardActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AppEntry"
.end annotation


# instance fields
.field final component:Landroid/content/ComponentName;

.field geo:Z

.field final label:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/ComponentName;Ljava/lang/String;)V
    .locals 0

    .line 1129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1130
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$AppEntry;->component:Landroid/content/ComponentName;

    .line 1131
    iput-object p2, p0, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method matches(Ljava/lang/String;)Z
    .locals 2

    .line 1135
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1136
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method packageName()Ljava/lang/String;
    .locals 1

    .line 1133
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$AppEntry;->component:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
