.class final Lapp/avenue/drive/NavigationCue;
.super Ljava/lang/Object;
.source "NavigationCue.java"


# instance fields
.field final detail:Ljava/lang/String;

.field final icon:Landroid/graphics/drawable/Icon;

.field final title:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Icon;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lapp/avenue/drive/NavigationCue;->title:Ljava/lang/String;

    .line 14
    iput-object p2, p0, Lapp/avenue/drive/NavigationCue;->detail:Ljava/lang/String;

    .line 15
    iput-object p3, p0, Lapp/avenue/drive/NavigationCue;->icon:Landroid/graphics/drawable/Icon;

    return-void
.end method

.method private static line(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 44
    const-string p0, ""

    return-object p0

    .line 45
    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/16 v1, 0xf0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 46
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    add-int/lit8 v1, v0, -0x1

    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, -0x1

    :cond_1
    const/4 v1, 0x0

    .line 47
    invoke-interface {p0, v1, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xa

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static matches(Landroid/service/notification/StatusBarNotification;Ljava/lang/String;)Z
    .locals 1

    .line 19
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    .line 20
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "navigation"

    iget-object p1, v0, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 21
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static read(Landroid/service/notification/StatusBarNotification;Ljava/lang/String;)Lapp/avenue/drive/NavigationCue;
    .locals 4

    .line 25
    invoke-static {p0, p1}, Lapp/avenue/drive/NavigationCue;->matches(Landroid/service/notification/StatusBarNotification;Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->isOngoing()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 26
    :cond_0
    invoke-virtual {p0}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object p0

    .line 28
    iget p1, p0, Landroid/app/Notification;->flags:I

    and-int/lit16 p1, p1, 0x200

    if-nez p1, :cond_6

    iget p1, p0, Landroid/app/Notification;->visibility:I

    const/4 v1, -0x1

    if-ne p1, v1, :cond_1

    goto :goto_1

    .line 30
    :cond_1
    iget-object p1, p0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-nez p1, :cond_2

    return-object v0

    .line 32
    :cond_2
    const-string v1, "android.title"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Lapp/avenue/drive/NavigationCue;->line(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 33
    const-string v2, "android.text"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Lapp/avenue/drive/NavigationCue;->line(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 34
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, ""

    if-eqz v2, :cond_3

    move-object v1, p1

    move-object p1, v3

    .line 38
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    return-object v0

    .line 39
    :cond_4
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    :cond_5
    move-object v3, p1

    .line 40
    :goto_0
    new-instance p1, Lapp/avenue/drive/NavigationCue;

    invoke-virtual {p0}, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;

    move-result-object p0

    invoke-direct {p1, v1, v3, p0}, Lapp/avenue/drive/NavigationCue;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Icon;)V

    return-object p1

    :cond_6
    :goto_1
    return-object v0
.end method
