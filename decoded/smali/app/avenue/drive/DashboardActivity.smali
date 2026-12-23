.class public final Lapp/avenue/drive/DashboardActivity;
.super Landroid/app/Activity;
.source "DashboardActivity.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/avenue/drive/DashboardActivity$DashboardMapClient;,
        Lapp/avenue/drive/DashboardActivity$AppEntry;,
        Lapp/avenue/drive/DashboardActivity$DrawerApps;
    }
.end annotation


# static fields
.field private static final AMBER:I = -0x255a

.field private static final CUSTOM_COLOUR:Ljava/lang/String; = "custom_colour"

.field private static final DIM:I = -0x554441

.field private static final GEO:Landroid/net/Uri;

.field private static final INK:I = -0xc080a

.field private static final LAST_MUSIC_APP:Ljava/lang/String; = "last_music_app"

.field private static final LAST_MUSIC_ARTIST:Ljava/lang/String; = "last_music_artist"

.field private static final LAST_MUSIC_TITLE:Ljava/lang/String; = "last_music_title"

.field private static final LOCATION_PERMISSION:I = 0x18

.field private static final MAP_DIRECTIONS:Ljava/lang/String; = "map_directions"

.field private static final MAP_HOST:Ljava/lang/String; = "avenue.local"

.field private static final MUSIC:Ljava/lang/String; = "music"

.field private static final NAV:Ljava/lang/String; = "navigation"

.field private static final QUICK:Ljava/lang/String; = "shortcut"

.field private static final RADIO:Ljava/lang/String; = "radio"


# instance fields
.field private final accessChanged:Landroid/content/BroadcastReceiver;

.field private appGeneration:I

.field private final apps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/avenue/drive/DashboardActivity$AppEntry;",
            ">;"
        }
    .end annotation
.end field

.field private artist:Landroid/widget/TextView;

.field private artwork:Landroid/widget/ImageView;

.field private artworkKey:Ljava/lang/String;

.field private artworkRequest:I

.field private final artworkWorker:Ljava/util/concurrent/ExecutorService;

.field private audioOnLeft:Z

.field private clock:Landroid/widget/TextView;

.field private compact:Z

.field private connectivity:Landroid/net/ConnectivityManager;

.field private directionsBanner:Landroid/widget/LinearLayout;

.field private directionsIcon:Landroid/widget/ImageView;

.field private draggingSeek:Z

.field private duration:J

.field private elapsed:Landroid/widget/TextView;

.field private expand:Landroid/widget/ImageButton;

.field private expanded:Z

.field private fix:Landroid/location/Location;

.field private final handler:Landroid/os/Handler;

.field private lastMapUpdate:Ljava/lang/String;

.field private locationChip:Landroid/widget/TextView;

.field private locations:Landroid/location/LocationManager;

.field private maneuverDetail:Landroid/widget/TextView;

.field private maneuverText:Landroid/widget/TextView;

.field private final mapConnectivity:Landroid/net/ConnectivityManager$NetworkCallback;

.field private mapNetwork:Landroid/net/Network;

.field private mapNetworkValidated:Z

.field private mapPanel:Landroid/widget/FrameLayout;

.field private mapReady:Z

.field private media:Landroid/widget/LinearLayout;

.field private mediaPoll:I

.field private mediaSource:Landroid/widget/TextView;

.field private navigation:Landroid/widget/ImageButton;

.field private next:Landroid/widget/ImageButton;

.field private palette:Lapp/avenue/drive/Palette;

.field private panels:Landroid/widget/LinearLayout;

.field private placeholder:Landroid/widget/ImageView;

.field private play:Landroid/widget/ImageButton;

.field private playbackResume:Lapp/avenue/drive/PlaybackResume;

.field private player:Lapp/avenue/drive/PlayerConnection;

.field private playerAction:Landroid/widget/TextView;

.field private preferences:Landroid/content/SharedPreferences;

.field private previous:Landroid/widget/ImageButton;

.field private radioOpened:Z

.field private route:Lapp/avenue/drive/ActiveRoute;

.field private routeLine:Ljava/lang/String;

.field private seek:Landroid/widget/SeekBar;

.field private shortcuts:Landroid/widget/LinearLayout;

.field private final tick:Ljava/lang/Runnable;

.field private total:Landroid/widget/TextView;

.field private track:Landroid/widget/TextView;

.field private tracking:Z

.field private visible:Z

.field private webMap:Landroid/webkit/WebView;

.field private wide:Z


# direct methods
.method public static synthetic $r8$lambda$-5nwcAOICo-sEPnh4hLVnZL3rL0(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->openRadio()V

    return-void
.end method

.method public static synthetic $r8$lambda$0YmDT_6VQ5eV8PzYuhxnJVYhxEQ(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->openNavigation()V

    return-void
.end method

.method public static synthetic $r8$lambda$3WGBdk6fdnLgx7_91q5psnWpK18(Lapp/avenue/drive/DashboardActivity;Lapp/avenue/drive/NavigationCue;)V
    .locals 0

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->renderDirections(Lapp/avenue/drive/NavigationCue;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JIhUXGASuJWGd9thsq_ysElFzjg(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->toggleMap()V

    return-void
.end method

.method public static synthetic $r8$lambda$JZzfkmyQc8BhN-gIlEXO5SZ8HKk(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->showSettings()V

    return-void
.end method

.method public static synthetic $r8$lambda$RAirmKniESajwg3sZaOOK_GvNCs(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->showAppDrawer()V

    return-void
.end method

.method public static synthetic $r8$lambda$h-OGvxXSSLQwmaz4ZGUikfmoFwA(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->renderPlayer()V

    return-void
.end method

.method public static synthetic $r8$lambda$mf9n3kbBNfAms9sgn3rf0Y82hYU(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->openCurrentAudio()V

    return-void
.end method

.method public static synthetic $r8$lambda$pDGjRQ6ueouTgWqwp8nkI_2XlqE(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->renderRoute(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tP5MUQNOrQqNPfSImKsG9D1_Bf4(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->locate()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 99
    const-string v0, "geo:0,0"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lapp/avenue/drive/DashboardActivity;->GEO:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 88
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 102
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->handler:Landroid/os/Handler;

    .line 103
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->artworkWorker:Ljava/util/concurrent/ExecutorService;

    .line 111
    const-string v0, "[]"

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->routeLine:Ljava/lang/String;

    .line 118
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->apps:Ljava/util/List;

    .line 127
    new-instance v0, Lapp/avenue/drive/DashboardActivity$1;

    invoke-direct {v0, p0}, Lapp/avenue/drive/DashboardActivity$1;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->mapConnectivity:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 148
    new-instance v0, Lapp/avenue/drive/DashboardActivity$2;

    invoke-direct {v0, p0}, Lapp/avenue/drive/DashboardActivity$2;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->accessChanged:Landroid/content/BroadcastReceiver;

    .line 151
    new-instance v0, Lapp/avenue/drive/DashboardActivity$3;

    invoke-direct {v0, p0}, Lapp/avenue/drive/DashboardActivity$3;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->tick:Ljava/lang/Runnable;

    .line 1366
    const-string v0, ""

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->lastMapUpdate:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lapp/avenue/drive/DashboardActivity;)Landroid/os/Handler;
    .locals 0

    .line 88
    iget-object p0, p0, Lapp/avenue/drive/DashboardActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$100(Lapp/avenue/drive/DashboardActivity;)Z
    .locals 0

    .line 88
    iget-boolean p0, p0, Lapp/avenue/drive/DashboardActivity;->visible:Z

    return p0
.end method

.method static synthetic access$1000(Lapp/avenue/drive/DashboardActivity;)Lapp/avenue/drive/PlayerConnection;
    .locals 0

    .line 88
    iget-object p0, p0, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    return-object p0
.end method

.method static synthetic access$1100(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    .line 88
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->updateProgress()V

    return-void
.end method

.method static synthetic access$1300(Lapp/avenue/drive/DashboardActivity;)Landroid/webkit/WebView;
    .locals 0

    .line 88
    iget-object p0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$1400(Lapp/avenue/drive/DashboardActivity;F)I
    .locals 0

    .line 88
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    .line 88
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->toggleMap()V

    return-void
.end method

.method static synthetic access$1600(Lapp/avenue/drive/DashboardActivity;)J
    .locals 2

    .line 88
    iget-wide v0, p0, Lapp/avenue/drive/DashboardActivity;->duration:J

    return-wide v0
.end method

.method static synthetic access$1700(J)Ljava/lang/String;
    .locals 0

    .line 88
    invoke-static {p0, p1}, Lapp/avenue/drive/DashboardActivity;->formatDuration(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1800(Lapp/avenue/drive/DashboardActivity;)Landroid/widget/TextView;
    .locals 0

    .line 88
    iget-object p0, p0, Lapp/avenue/drive/DashboardActivity;->elapsed:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1902(Lapp/avenue/drive/DashboardActivity;Z)Z
    .locals 0

    .line 88
    iput-boolean p1, p0, Lapp/avenue/drive/DashboardActivity;->draggingSeek:Z

    return p1
.end method

.method static synthetic access$200(Lapp/avenue/drive/DashboardActivity;)Landroid/net/Network;
    .locals 0

    .line 88
    iget-object p0, p0, Lapp/avenue/drive/DashboardActivity;->mapNetwork:Landroid/net/Network;

    return-object p0
.end method

.method static synthetic access$2000(Landroid/media/session/PlaybackState;J)Z
    .locals 0

    .line 88
    invoke-static {p0, p1, p2}, Lapp/avenue/drive/DashboardActivity;->supports(Landroid/media/session/PlaybackState;J)Z

    move-result p0

    return p0
.end method

.method static synthetic access$202(Lapp/avenue/drive/DashboardActivity;Landroid/net/Network;)Landroid/net/Network;
    .locals 0

    .line 88
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity;->mapNetwork:Landroid/net/Network;

    return-object p1
.end method

.method static synthetic access$2200(Lapp/avenue/drive/DashboardActivity;)Ljava/util/List;
    .locals 0

    .line 88
    iget-object p0, p0, Lapp/avenue/drive/DashboardActivity;->apps:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2300(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 0

    .line 88
    invoke-direct {p0, p1, p2, p3, p4}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2400(Lapp/avenue/drive/DashboardActivity;)Z
    .locals 0

    .line 88
    iget-boolean p0, p0, Lapp/avenue/drive/DashboardActivity;->compact:Z

    return p0
.end method

.method static synthetic access$2500(Lapp/avenue/drive/DashboardActivity;)Lapp/avenue/drive/Palette;
    .locals 0

    .line 88
    iget-object p0, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    return-object p0
.end method

.method static synthetic access$2600(Lapp/avenue/drive/DashboardActivity;III)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 88
    invoke-direct {p0, p1, p2, p3}, Lapp/avenue/drive/DashboardActivity;->ripple(III)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2702(Lapp/avenue/drive/DashboardActivity;Z)Z
    .locals 0

    .line 88
    iput-boolean p1, p0, Lapp/avenue/drive/DashboardActivity;->mapReady:Z

    return p1
.end method

.method static synthetic access$2802(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 88
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity;->lastMapUpdate:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2900(Lapp/avenue/drive/DashboardActivity;)Ljava/lang/String;
    .locals 0

    .line 88
    iget-object p0, p0, Lapp/avenue/drive/DashboardActivity;->routeLine:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lapp/avenue/drive/DashboardActivity;)Z
    .locals 0

    .line 88
    iget-boolean p0, p0, Lapp/avenue/drive/DashboardActivity;->mapNetworkValidated:Z

    return p0
.end method

.method static synthetic access$3000(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;)V
    .locals 0

    .line 88
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->renderRoute(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$302(Lapp/avenue/drive/DashboardActivity;Z)Z
    .locals 0

    .line 88
    iput-boolean p1, p0, Lapp/avenue/drive/DashboardActivity;->mapNetworkValidated:Z

    return p1
.end method

.method static synthetic access$400(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;)V
    .locals 0

    .line 88
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->mapCommand(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    .line 88
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->connectPlayer()V

    return-void
.end method

.method static synthetic access$600(Lapp/avenue/drive/DashboardActivity;)Landroid/widget/TextView;
    .locals 0

    .line 88
    iget-object p0, p0, Lapp/avenue/drive/DashboardActivity;->clock:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lapp/avenue/drive/DashboardActivity;)V
    .locals 0

    .line 88
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->updateLocation()V

    return-void
.end method

.method static synthetic access$800(Lapp/avenue/drive/DashboardActivity;)Lapp/avenue/drive/ActiveRoute;
    .locals 0

    .line 88
    iget-object p0, p0, Lapp/avenue/drive/DashboardActivity;->route:Lapp/avenue/drive/ActiveRoute;

    return-object p0
.end method

.method static synthetic access$904(Lapp/avenue/drive/DashboardActivity;)I
    .locals 1

    .line 88
    iget v0, p0, Lapp/avenue/drive/DashboardActivity;->mediaPoll:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lapp/avenue/drive/DashboardActivity;->mediaPoll:I

    return v0
.end method

.method private static appLabel(Lapp/avenue/drive/DashboardActivity$AppEntry;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    goto :goto_0

    .line 876
    :cond_0
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    :goto_0
    return-object p1
.end method

.method private applyAppearance(Lapp/avenue/drive/Palette;Z)V
    .locals 3

    .line 726
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "palette"

    iget-object v2, p1, Lapp/avenue/drive/Palette;->id:Ljava/lang/String;

    .line 727
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "audio_on_left"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 728
    invoke-virtual {p1}, Lapp/avenue/drive/Palette;->isCustom()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "custom_colour"

    iget v2, p1, Lapp/avenue/drive/Palette;->colour:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 729
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 730
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    invoke-virtual {p1, v0}, Lapp/avenue/drive/Palette;->matches(Lapp/avenue/drive/Palette;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 731
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->recreate()V

    goto :goto_0

    .line 732
    :cond_1
    iget-boolean p1, p0, Lapp/avenue/drive/DashboardActivity;->audioOnLeft:Z

    if-eq p1, p2, :cond_2

    .line 733
    iput-boolean p2, p0, Lapp/avenue/drive/DashboardActivity;->audioOnLeft:Z

    .line 734
    iget-boolean p1, p0, Lapp/avenue/drive/DashboardActivity;->wide:Z

    if-eqz p1, :cond_2

    .line 735
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->panels:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 736
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->panels:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 737
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->resizePanels()V

    .line 738
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->resizeWebMap()V

    :cond_2
    :goto_0
    return-void
.end method

.method private buildDashboard()V
    .locals 14

    .line 238
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 239
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v0, v0, Lapp/avenue/drive/Palette;->base:I

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 240
    iget-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->wide:Z

    const/high16 v1, 0x41600000    # 14.0f

    const/high16 v2, 0x41200000    # 10.0f

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v0

    iget-boolean v3, p0, Lapp/avenue/drive/DashboardActivity;->wide:Z

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41600000    # 5.0f

    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    const/4 v7, 0x0

    invoke-virtual {v6, v0, v7, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 241
    invoke-virtual {p0, v6}, Lapp/avenue/drive/DashboardActivity;->setContentView(Landroid/view/View;)V

    .line 243
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v8

    const/16 v0, 0x10

    .line 244
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 245
    iget-boolean v1, p0, Lapp/avenue/drive/DashboardActivity;->compact:Z

    if-eqz v1, :cond_2

    const/16 v1, 0x32

    goto :goto_2

    :cond_2
    const/16 v1, 0x32

    :goto_2
    const/4 v9, -0x1

    invoke-direct {p0, v9, v1}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x7f010000

    .line 247
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 248
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v2, v2, Lapp/avenue/drive/Palette;->card:I

    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v3, v3, Lapp/avenue/drive/Palette;->edge:I

    const/16 v4, 0xa

    invoke-direct {p0, v2, v4, v3}, Lapp/avenue/drive/DashboardActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v10, 0x1

    .line 249
    invoke-virtual {v1, v10}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    const/16 v2, 0x20

    .line 250
    invoke-direct {p0, v2, v2}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    const-string v1, "Trinity Auto"

    const/16 v2, 0x13

    const v3, -0xc080a

    invoke-direct {p0, v1, v2, v3, v10}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x41100000    # 9.0f

    .line 252
    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 253
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v2, v7, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lapp/avenue/drive/DashboardActivity;->shortcuts:Landroid/widget/LinearLayout;

    .line 255
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 256
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->shortcuts:Landroid/widget/LinearLayout;

    const/16 v12, 0x30

    invoke-direct {p0, v5, v12}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    const-string v0, ""

    const/16 v1, 0x12

    invoke-direct {p0, v0, v1, v3, v10}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->clock:Landroid/widget/TextView;

    const/16 v1, 0x11

    .line 258
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 259
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->clock:Landroid/widget/TextView;

    invoke-direct {p0, v5, v9, v4, v7}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    const/16 v1, 0x19a

    const/16 v13, 0x8

    if-ge v0, v1, :cond_3

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->clock:Landroid/widget/TextView;

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 261
    :cond_3
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v4, v0, Lapp/avenue/drive/Palette;->base:I

    new-instance v5, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda22;

    invoke-direct {v5, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda22;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v1, "settings"

    const-string v2, "Dashboard settings"

    const v3, -0x554441

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lapp/avenue/drive/DashboardActivity;->iconButton(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageButton;

    move-result-object v0

    .line 262
    invoke-direct {p0, v12, v12, v13, v7}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 264
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->panels:Landroid/widget/LinearLayout;

    .line 265
    iget-boolean v1, p0, Lapp/avenue/drive/DashboardActivity;->wide:Z

    xor-int/2addr v1, v10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 266
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->panels:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 267
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->panels:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->buildMap()V

    .line 269
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->buildMedia()V

    .line 270
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->resizePanels()V

    .line 271
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->renderShortcuts()V

    return-void
.end method

.method private buildDirectionsBanner()V
    .locals 7

    .line 329
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->directionsBanner:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    .line 330
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 331
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->directionsBanner:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 332
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->directionsBanner:Landroid/widget/LinearLayout;

    const/high16 v2, 0x425c0000    # 55.0f

    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 333
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->directionsBanner:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v2, v2, Lapp/avenue/drive/Palette;->mapButton:I

    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v3, v3, Lapp/avenue/drive/Palette;->edge:I

    const/16 v4, 0xf

    invoke-direct {p0, v2, v4, v3}, Lapp/avenue/drive/DashboardActivity;->ripple(III)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 334
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->directionsBanner:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 335
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->directionsBanner:Landroid/widget/LinearLayout;

    new-instance v3, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda21;

    invoke-direct {v3, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda21;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 336
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->directionsIcon:Landroid/widget/ImageView;

    .line 337
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 338
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->directionsBanner:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity;->directionsIcon:Landroid/widget/ImageView;

    const/16 v4, 0x22

    invoke-direct {p0, v4, v4}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 341
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, -0x2

    invoke-direct {v3, v5, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x41100000    # 9.0f

    .line 342
    invoke-direct {p0, v4}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 343
    iget-object v4, p0, Lapp/avenue/drive/DashboardActivity;->directionsBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 344
    iget-boolean v3, p0, Lapp/avenue/drive/DashboardActivity;->compact:Z

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x13

    :goto_0
    const v3, -0xc080a

    const-string v4, ""

    invoke-direct {p0, v4, v1, v3, v2}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lapp/avenue/drive/DashboardActivity;->maneuverText:Landroid/widget/TextView;

    .line 345
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 346
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->maneuverText:Landroid/widget/TextView;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 347
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->maneuverText:Landroid/widget/TextView;

    const/4 v2, -0x1

    invoke-direct {p0, v2, v6}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0xc

    const v3, -0x554441

    .line 348
    invoke-direct {p0, v4, v1, v3, v5}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lapp/avenue/drive/DashboardActivity;->maneuverDetail:Landroid/widget/TextView;

    .line 349
    invoke-direct {p0, v2, v6}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x800033

    .line 351
    invoke-direct {p0, v0, v2, v6}, Lapp/avenue/drive/DashboardActivity;->corner(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    const/high16 v1, 0x42800000    # 64.0f

    .line 352
    invoke-direct {p0, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 353
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->mapPanel:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->directionsBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->directionsBanner:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private buildMap()V
    .locals 11

    .line 275
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->mapPanel:Landroid/widget/FrameLayout;

    .line 276
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v1, v1, Lapp/avenue/drive/Palette;->card:I

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v2, v2, Lapp/avenue/drive/Palette;->edge:I

    const/16 v3, 0x19

    invoke-direct {p0, v1, v3, v2}, Lapp/avenue/drive/DashboardActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 277
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->mapPanel:Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 278
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->panels:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->mapPanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 280
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    .line 281
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v2, v2, Lapp/avenue/drive/Palette;->card:I

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 282
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;
    invoke-static {p0, v0}, Lapp/avenue/drive/Drive;->attach(Landroid/app/Activity;Landroid/webkit/WebView;)V

    .line 283
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    invoke-virtual {v2}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " TrinityAuto/2.0 (app.avenue.trinityv2)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 284
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 285
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 286
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    new-instance v2, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lapp/avenue/drive/DashboardActivity$DashboardMapClient;-><init>(Lapp/avenue/drive/DashboardActivity;Lapp/avenue/drive/DashboardActivity$1;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 287
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v2, Lapp/avenue/drive/DashboardActivity$4;

    invoke-direct {v2, p0}, Lapp/avenue/drive/DashboardActivity$4;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    invoke-direct {v0, p0, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 296
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    new-instance v3, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda30;

    invoke-direct {v3, v0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda30;-><init>(Landroid/view/GestureDetector;)V


    .line 300
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->mapPanel:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 301
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    const-string v2, "https://avenue.local/map.html"

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 303
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v0, v0, Lapp/avenue/drive/Palette;->accent:I

    new-instance v2, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda31;

    invoke-direct {v2, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda31;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v3, "Enable location"

    const-string v4, "locate"

    invoke-direct {p0, v3, v4, v0, v2}, Lapp/avenue/drive/DashboardActivity;->chip(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->locationChip:Landroid/widget/TextView;

    const v0, 0x800033

    .line 304
    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->corner(I)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    const/high16 v2, 0x42e00000    # 112.0f

    .line 305
    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 306
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->mapPanel:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity;->locationChip:Landroid/widget/TextView;

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 307
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v6, v0, Lapp/avenue/drive/Palette;->mapButton:I

    new-instance v7, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda32;

    invoke-direct {v7, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda32;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v3, "open"

    const-string v4, "Enlarge map"

    const v5, -0xc080a

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lapp/avenue/drive/DashboardActivity;->iconButton(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageButton;

    move-result-object v0

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->expand:Landroid/widget/ImageButton;

    .line 308
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->mapPanel:Landroid/widget/FrameLayout;

    const v3, 0x800035

    const/16 v4, 0x30

    invoke-direct {p0, v3, v4, v4}, Lapp/avenue/drive/DashboardActivity;->corner(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v0, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 309
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v8, v0, Lapp/avenue/drive/Palette;->accent:I

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v9, v0, Lapp/avenue/drive/Palette;->mapButton:I

    new-instance v10, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda33;

    invoke-direct {v10, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda33;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v6, "navigate"

    const-string v7, "Open navigation app"

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lapp/avenue/drive/DashboardActivity;->iconButton(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageButton;

    move-result-object v0

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->navigation:Landroid/widget/ImageButton;

    .line 310
    new-instance v2, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda34;

    invoke-direct {v2, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda34;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 311
    invoke-direct {p0, v3, v4, v4}, Lapp/avenue/drive/DashboardActivity;->corner(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    const/high16 v2, 0x42800000    # 64.0f

    .line 312
    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 313
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->mapPanel:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity;->navigation:Landroid/widget/ImageButton;

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 314
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->buildDirectionsBanner()V

    .line 316
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 317
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v9, v2, Lapp/avenue/drive/Palette;->mapButton:I

    new-instance v10, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda35;

    invoke-direct {v10, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda35;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v6, "plus"

    const-string v7, "Zoom in"

    const v8, -0xc080a

    invoke-direct/range {v5 .. v10}, Lapp/avenue/drive/DashboardActivity;->iconButton(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageButton;

    move-result-object v2

    .line 318
    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v9, v3, Lapp/avenue/drive/Palette;->mapButton:I

    new-instance v10, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda36;

    invoke-direct {v10, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda36;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v6, "minus"

    const-string v7, "Zoom out"

    invoke-direct/range {v5 .. v10}, Lapp/avenue/drive/DashboardActivity;->iconButton(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageButton;

    move-result-object v3

    .line 319
    invoke-direct {p0, v4, v4}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x5

    .line 320
    invoke-direct {p0, v4, v4, v1, v2}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    iget-boolean v3, p0, Lapp/avenue/drive/DashboardActivity;->compact:Z

    if-nez v3, :cond_0

    .line 322
    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v8, v3, Lapp/avenue/drive/Palette;->accent:I

    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v9, v3, Lapp/avenue/drive/Palette;->mapButton:I

    new-instance v10, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda31;

    invoke-direct {v10, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda31;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v6, "locate"

    const-string v7, "Recenter map"

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lapp/avenue/drive/DashboardActivity;->iconButton(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageButton;

    move-result-object v3

    .line 323
    invoke-direct {p0, v4, v4, v1, v2}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 322
    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    :cond_0
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->mapPanel:Landroid/widget/FrameLayout;

    const v2, 0x800055

    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->corner(I)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildMedia()V
    .locals 16

    move-object/from16 v6, p0

    .line 419
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v6, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41600000    # 14.0f

    .line 420
    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v6, v3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v3

    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-direct {v6, v4}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 421
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v1, v1, Lapp/avenue/drive/Palette;->card:I

    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v2, v2, Lapp/avenue/drive/Palette;->edge:I

    const/16 v3, 0x19

    invoke-direct {v6, v1, v3, v2}, Lapp/avenue/drive/DashboardActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 422
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->panels:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    iget-boolean v2, v6, Lapp/avenue/drive/DashboardActivity;->wide:Z

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v2, :cond_0

    iget-boolean v2, v6, Lapp/avenue/drive/DashboardActivity;->audioOnLeft:Z

    if-eqz v2, :cond_0

    move v2, v8

    goto :goto_0

    :cond_0
    move v2, v7

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 424
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v9

    const/16 v10, 0x10

    .line 425
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 426
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v0, v0, Lapp/avenue/drive/Palette;->accent:I

    const-string v1, "Now playing"

    const/16 v11, 0xe

    invoke-direct {v6, v1, v11, v0, v7}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lapp/avenue/drive/DashboardActivity;->mediaSource:Landroid/widget/TextView;

    .line 427
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v1, v8, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 428
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v4, v0, Lapp/avenue/drive/Palette;->card:I

    new-instance v5, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda1;

    invoke-direct {v5, v6}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda1;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v1, "open"

    const-string v2, "Open current audio app"

    const v3, -0x554441

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lapp/avenue/drive/DashboardActivity;->iconButton(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageButton;

    move-result-object v0

    const/16 v14, 0x30

    .line 429
    invoke-direct {v6, v14, v14}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 428
    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    const/4 v15, -0x1

    invoke-direct {v6, v15, v14}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 433
    iget-boolean v1, v6, Lapp/avenue/drive/DashboardActivity;->wide:Z

    if-eqz v1, :cond_2

    invoke-virtual/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v2, 0x172

    if-ge v1, v2, :cond_1

    goto :goto_1

    :cond_1
    move v1, v8

    goto :goto_2

    :cond_2
    :goto_1
    move v1, v7

    :goto_2
    xor-int/lit8 v2, v1, 0x1

    .line 434
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 435
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 436
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 437
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 438
    new-instance v2, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, v6}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda2;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 439
    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v15, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 440
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 441
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget-object v5, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v5, v5, Lapp/avenue/drive/Palette;->button:I

    iget-object v9, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v9, v9, Lapp/avenue/drive/Palette;->accent:I

    const/high16 v14, 0x3e800000    # 0.25f

    .line 442
    invoke-static {v5, v9, v14}, Lapp/avenue/drive/Palette;->mix(IIF)I

    move-result v5

    iget-object v9, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v9, v9, Lapp/avenue/drive/Palette;->button:I

    iget-object v14, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v14, v14, Lapp/avenue/drive/Palette;->card:I

    filled-new-array {v5, v9, v14}, [I

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v4, 0x41800000    # 16.0f

    .line 443
    invoke-direct {v6, v4}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 444
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 445
    invoke-virtual {v2, v7}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 447
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, v6, Lapp/avenue/drive/DashboardActivity;->placeholder:Landroid/widget/ImageView;

    .line 448
    new-instance v4, Lapp/avenue/drive/Glyph;

    iget-object v5, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v5, v5, Lapp/avenue/drive/Palette;->accent:I

    if-eqz v1, :cond_3

    const/high16 v9, 0x420c0000    # 35.0f

    goto :goto_3

    :cond_3
    const/high16 v9, 0x42380000    # 46.0f

    :goto_3
    invoke-direct {v6, v9}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v9

    const-string v14, "music"

    invoke-direct {v4, v14, v5, v9}, Lapp/avenue/drive/Glyph;-><init>(Ljava/lang/String;II)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 449
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v1, :cond_4

    const/high16 v4, 0x420c0000    # 35.0f

    goto :goto_4

    :cond_4
    const/high16 v4, 0x42380000    # 46.0f

    :goto_4
    invoke-direct {v6, v4}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v4

    if-eqz v1, :cond_5

    const/high16 v9, 0x420c0000    # 35.0f

    goto :goto_5

    :cond_5
    const/high16 v9, 0x42380000    # 46.0f

    .line 450
    :goto_5
    invoke-direct {v6, v9}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v5

    const/16 v9, 0x11

    invoke-direct {v3, v4, v5, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 451
    iget-object v4, v6, Lapp/avenue/drive/DashboardActivity;->placeholder:Landroid/widget/ImageView;

    invoke-virtual {v2, v4, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 452
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, v6, Lapp/avenue/drive/DashboardActivity;->artwork:Landroid/widget/ImageView;

    .line 453
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 454
    iget-object v3, v6, Lapp/avenue/drive/DashboardActivity;->artwork:Landroid/widget/ImageView;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v1, :cond_7

    .line 457
    invoke-virtual/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v4, 0x186

    if-ge v3, v4, :cond_6

    const/16 v3, 0x39

    goto :goto_6

    :cond_6
    const/16 v3, 0x50

    .line 458
    :goto_6
    invoke-direct {v6, v3, v3}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_7

    .line 460
    :cond_7
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v15, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 462
    :goto_7
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 463
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0x18

    if-eqz v1, :cond_8

    const/16 v4, 0x12

    goto :goto_8

    :cond_8
    move v4, v3

    :goto_8
    const v5, -0xc080a

    .line 464
    const-string v10, "Nothing playing"

    invoke-direct {v6, v10, v4, v5, v7}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v6, Lapp/avenue/drive/DashboardActivity;->track:Landroid/widget/TextView;

    .line 465
    const-string v4, "Open an audio app"

    const v5, -0x554441

    invoke-direct {v6, v4, v11, v5, v8}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v6, Lapp/avenue/drive/DashboardActivity;->artist:Landroid/widget/TextView;

    .line 466
    iget-object v4, v6, Lapp/avenue/drive/DashboardActivity;->track:Landroid/widget/TextView;

    invoke-direct {v6, v15, v12}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 467
    iget-object v4, v6, Lapp/avenue/drive/DashboardActivity;->artist:Landroid/widget/TextView;

    const/4 v7, 0x4

    invoke-direct {v6, v15, v12, v8, v7}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v7, 0x9

    if-eqz v1, :cond_9

    .line 468
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_9

    .line 469
    :cond_9
    invoke-direct {v6, v15, v12, v8, v7}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_9
    if-eqz v1, :cond_a

    const/high16 v0, 0x41300000    # 11.0f

    .line 470
    invoke-direct {v6, v0}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v0

    invoke-virtual {v2, v0, v8, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 472
    :cond_a
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v0, v0, Lapp/avenue/drive/Palette;->accent:I

    new-instance v1, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, v6}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda3;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v2, "Enable media controls"

    const-string v4, "settings"

    invoke-direct {v6, v2, v4, v0, v1}, Lapp/avenue/drive/DashboardActivity;->chip(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lapp/avenue/drive/DashboardActivity;->playerAction:Landroid/widget/TextView;

    .line 474
    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    const/16 v2, 0x30

    invoke-direct {v6, v15, v2}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 476
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, v6}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lapp/avenue/drive/DashboardActivity;->seek:Landroid/widget/SeekBar;

    const/16 v1, 0x3e8

    .line 477
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 478
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->seek:Landroid/widget/SeekBar;

    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v1, v1, Lapp/avenue/drive/Palette;->accent:I

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 479
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->seek:Landroid/widget/SeekBar;

    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v1, v1, Lapp/avenue/drive/Palette;->accent:I

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 480
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->seek:Landroid/widget/SeekBar;

    const/high16 v1, 0x41800000    # 2.0f

    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v8, v1, v8}, Landroid/widget/SeekBar;->setPadding(IIII)V

    .line 481
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->seek:Landroid/widget/SeekBar;

    const-string v1, "Playback position"

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 482
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->seek:Landroid/widget/SeekBar;

    new-instance v1, Lapp/avenue/drive/DashboardActivity$5;

    invoke-direct {v1, v6}, Lapp/avenue/drive/DashboardActivity$5;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 495
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->seek:Landroid/widget/SeekBar;

    invoke-direct {v6, v15, v3}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 498
    const-string v1, ""

    const/16 v2, 0xb

    invoke-direct {v6, v1, v2, v5, v8}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v6, Lapp/avenue/drive/DashboardActivity;->elapsed:Landroid/widget/TextView;

    .line 499
    invoke-direct {v6, v1, v2, v5, v8}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lapp/avenue/drive/DashboardActivity;->total:Landroid/widget/TextView;

    .line 500
    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->elapsed:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 501
    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->total:Landroid/widget/TextView;

    invoke-direct {v6, v12, v12}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 502
    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    invoke-direct {v6, v15, v12}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 503
    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->elapsed:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 505
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    .line 506
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 507
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v4, v0, Lapp/avenue/drive/Palette;->button:I

    new-instance v5, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda4;

    invoke-direct {v5, v6}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda4;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v1, "previous"

    const-string v2, "Previous"

    const v3, -0xc080a

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lapp/avenue/drive/DashboardActivity;->iconButton(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageButton;

    move-result-object v0

    iput-object v0, v6, Lapp/avenue/drive/DashboardActivity;->previous:Landroid/widget/ImageButton;

    .line 508
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v3, v0, Lapp/avenue/drive/Palette;->base:I

    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v4, v0, Lapp/avenue/drive/Palette;->accent:I

    new-instance v5, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda5;

    invoke-direct {v5, v6}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda5;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v1, "play"

    const-string v2, "Play"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lapp/avenue/drive/DashboardActivity;->iconButton(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageButton;

    move-result-object v0

    iput-object v0, v6, Lapp/avenue/drive/DashboardActivity;->play:Landroid/widget/ImageButton;

    .line 509
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v4, v0, Lapp/avenue/drive/Palette;->button:I

    new-instance v5, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda6;

    invoke-direct {v5, v6}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda6;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v1, "next"

    const-string v2, "Next"

    const v3, -0xc080a

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lapp/avenue/drive/DashboardActivity;->iconButton(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageButton;

    move-result-object v0

    iput-object v0, v6, Lapp/avenue/drive/DashboardActivity;->next:Landroid/widget/ImageButton;

    .line 510
    iget-boolean v0, v6, Lapp/avenue/drive/DashboardActivity;->wide:Z

    if-eqz v0, :cond_b

    invoke-virtual/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    const/16 v1, 0x21c

    if-ge v0, v1, :cond_b

    .line 511
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->previous:Landroid/widget/ImageButton;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42400000    # 48.0f

    invoke-direct {v6, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v3

    invoke-direct {v1, v8, v3, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 512
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    const v3, 0x3f933333    # 1.15f

    invoke-direct {v0, v8, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 513
    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v3

    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v3, v8, v1, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 514
    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->play:Landroid/widget/ImageButton;

    invoke-virtual {v10, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 515
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->next:Landroid/widget/ImageButton;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    invoke-direct {v1, v8, v2, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, 0x30

    goto :goto_a

    .line 517
    :cond_b
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->previous:Landroid/widget/ImageButton;

    const/16 v1, 0x34

    const/16 v2, 0x30

    invoke-direct {v6, v1, v2}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v10, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 518
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->play:Landroid/widget/ImageButton;

    const/16 v3, 0x42

    invoke-direct {v6, v3, v2, v7, v8}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v10, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 519
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->next:Landroid/widget/ImageButton;

    invoke-direct {v6, v1, v2, v7, v8}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 521
    :goto_a
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    const/4 v1, 0x5

    invoke-direct {v6, v15, v2, v8, v1}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private byPackage(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;
    .locals 3

    .line 996
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->apps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/avenue/drive/DashboardActivity$AppEntry;

    invoke-virtual {v1}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private chip(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 4

    const/16 v0, 0xd

    const/4 v1, 0x1

    .line 1494
    invoke-direct {p0, p1, v0, p3, v1}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x10

    .line 1495
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x42400000    # 48.0f

    .line 1496
    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 1497
    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v0

    invoke-virtual {p1, v2, v3, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v0, 0x40c00000    # 6.0f

    .line 1498
    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 1499
    new-instance v0, Lapp/avenue/drive/Glyph;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    invoke-direct {v0, p2, p3, v2}, Lapp/avenue/drive/Glyph;-><init>(Ljava/lang/String;II)V

    const/4 p2, 0x0

    invoke-virtual {p1, v0, p2, p2, p2}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1500
    iget-object p2, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget p2, p2, Lapp/avenue/drive/Palette;->button:I

    iget-object p3, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget p3, p3, Lapp/avenue/drive/Palette;->edge:I

    const/16 v0, 0xe

    invoke-direct {p0, p2, v0, p3}, Lapp/avenue/drive/DashboardActivity;->ripple(III)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1501
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 1502
    new-instance p2, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda12;

    invoke-direct {p2, p4}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda12;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method private choose(Ljava/lang/String;)V
    .locals 12

    .line 880
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->loadApps()V

    .line 882
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const-string v2, "navigation"

    const/4 v3, 0x1

    const-string v4, "music"

    const/4 v5, -0x1

    sparse-switch v0, :sswitch_data_0

    :goto_0
    move v0, v5

    goto :goto_1

    :sswitch_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :sswitch_1
    const-string v0, "radio"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    goto :goto_1

    :sswitch_2
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v3

    goto :goto_1

    :sswitch_3
    const-string v0, "shortcut"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 887
    const-string v0, "Apps"

    goto :goto_2

    .line 883
    :pswitch_0
    const-string v0, "Choose navigation app"

    goto :goto_2

    .line 885
    :pswitch_1
    const-string v0, "Choose radio app"

    goto :goto_2

    .line 884
    :pswitch_2
    const-string v0, "Choose music app"

    goto :goto_2

    .line 886
    :pswitch_3
    const-string v0, "Choose shortcut app"

    .line 889
    :goto_2
    new-instance v6, Ljava/util/ArrayList;

    iget-object v7, p0, Lapp/avenue/drive/DashboardActivity;->apps:Ljava/util/List;

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 890
    new-instance v7, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda23;

    invoke-direct {v7, p0, p1}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda23;-><init>(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;)V

    invoke-static {v7}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 891
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v7

    const/high16 v8, 0x41800000    # 16.0f

    .line 892
    invoke-direct {p0, v8}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {p0, v10}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v10

    invoke-direct {p0, v8}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v8

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {p0, v11}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v11

    invoke-virtual {v7, v9, v10, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 893
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 894
    invoke-virtual {v8, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 895
    const-string v3, "Find installed app"

    invoke-virtual {v8, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/16 v3, 0x30

    .line 896
    invoke-direct {p0, v5, v3}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 897
    new-instance v3, Landroid/widget/ListView;

    invoke-direct {v3, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 899
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v9

    iget v9, v9, Landroid/content/res/Configuration;->screenHeightDp:I

    add-int/lit16 v9, v9, -0xc3

    const/16 v10, 0x82

    .line 898
    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    const/16 v10, 0x140

    invoke-static {v10, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-direct {p0, v5, v9}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v7, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 900
    new-instance v5, Landroid/widget/ArrayAdapter;

    const v9, 0x1090003

    invoke-direct {v5, p0, v9}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 901
    invoke-virtual {v3, v5}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 902
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 903
    new-instance v10, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda24;

    invoke-direct {v10, v8, v9, v6, v5}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda24;-><init>(Landroid/widget/EditText;Ljava/util/List;Ljava/util/List;Landroid/widget/ArrayAdapter;)V

    .line 920
    invoke-direct {p0, v8, v10}, Lapp/avenue/drive/DashboardActivity;->watchSearch(Landroid/widget/EditText;Ljava/lang/Runnable;)V

    .line 921
    invoke-interface {v10}, Ljava/lang/Runnable;->run()V

    .line 922
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v5, "Cancel"

    const/4 v6, 0x0

    .line 923
    invoke-virtual {v0, v5, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 924
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_3

    :cond_4
    const-string v2, "Clear"

    goto :goto_4

    :cond_5
    :goto_3
    const-string v2, "Automatic"

    :goto_4
    new-instance v4, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda25;

    invoke-direct {v4, p0, p1}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda25;-><init>(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v4}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 926
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 927
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 928
    new-instance v1, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, v9, v0, p1}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda26;-><init>(Lapp/avenue/drive/DashboardActivity;Ljava/util/List;Landroid/app/AlertDialog;Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 934
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x146a23ba -> :sswitch_3
        0x636ee25 -> :sswitch_2
        0x67413fb -> :sswitch_1
        0x6f060a14 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private column()Landroid/widget/LinearLayout;
    .locals 2

    .line 1439
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1440
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private connectPlayer()V
    .locals 4

    .line 1141
    iget-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->visible:Z

    if-nez v0, :cond_0

    return-void

    .line 1142
    :cond_0
    const-string v0, "music"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    .line 1143
    const-string v1, "radio"

    invoke-direct {p0, v1}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    .line 1144
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    const/4 v3, 0x0

    if-nez v0, :cond_1

    move-object v0, v3

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-nez v1, :cond_2

    goto :goto_1

    .line 1145
    :cond_2
    invoke-virtual {v1}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v3

    :goto_1
    iget-boolean v1, p0, Lapp/avenue/drive/DashboardActivity;->radioOpened:Z

    .line 1144
    invoke-virtual {v2, v0, v3, v1}, Lapp/avenue/drive/PlayerConnection;->start(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1146
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->renderPlayer()V

    return-void
.end method

.method private corner(I)Landroid/widget/FrameLayout$LayoutParams;
    .locals 1

    const/4 v0, -0x2

    .line 1461
    invoke-direct {p0, p1, v0, v0}, Lapp/avenue/drive/DashboardActivity;->corner(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method private corner(III)Landroid/widget/FrameLayout$LayoutParams;
    .locals 2

    .line 1464
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, p2}, Lapp/avenue/drive/DashboardActivity;->dim(I)I

    move-result p2

    invoke-direct {p0, p3}, Lapp/avenue/drive/DashboardActivity;->dim(I)I

    move-result p3

    invoke-direct {v0, p2, p3, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 p1, 0x41200000    # 10.0f

    .line 1465
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result p2

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result p3

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, p2, p3, v1, p1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method private dim(I)I
    .locals 0

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    .line 1436
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result p1

    :goto_0
    return p1
.end method

.method private dp(F)I
    .locals 1

    .line 1435
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private static formatDuration(J)Ljava/lang/String;
    .locals 5

    const-wide/16 v0, 0x3e8

    .line 1260
    div-long/2addr p0, v0

    .line 1261
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/16 v1, 0x3c

    div-long v3, p0, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    rem-long/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private hasLocation()Z
    .locals 1

    .line 1297
    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {p0, v0}, Lapp/avenue/drive/DashboardActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    .line 1298
    invoke-virtual {p0, v0}, Lapp/avenue/drive/DashboardActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private highlightPalette(Ljava/util/Map;Lapp/avenue/drive/Palette;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lapp/avenue/drive/Palette;",
            "Landroid/widget/TextView;",
            ">;",
            "Lapp/avenue/drive/Palette;",
            ")V"
        }
    .end annotation

    .line 711
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 712
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/avenue/drive/Palette;

    .line 713
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 714
    invoke-virtual {v1, p2}, Lapp/avenue/drive/Palette;->matches(Lapp/avenue/drive/Palette;)Z

    move-result v2

    .line 715
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSelected(Z)V

    .line 716
    iget v3, v1, Lapp/avenue/drive/Palette;->card:I

    if-eqz v2, :cond_0

    iget v2, v1, Lapp/avenue/drive/Palette;->accent:I

    goto :goto_1

    :cond_0
    iget v2, v1, Lapp/avenue/drive/Palette;->edge:I

    :goto_1
    const/16 v4, 0xc

    invoke-direct {p0, v3, v4, v2}, Lapp/avenue/drive/DashboardActivity;->ripple(III)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 717
    iget v2, v1, Lapp/avenue/drive/Palette;->colour:I

    const/16 v3, 0x9

    const/4 v4, 0x0

    invoke-direct {p0, v2, v3, v4}, Lapp/avenue/drive/DashboardActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const/high16 v3, 0x41800000    # 16.0f

    .line 718
    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v3

    invoke-virtual {v2, v4, v4, v5, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 719
    invoke-virtual {v1}, Lapp/avenue/drive/Palette;->isCustom()Z

    move-result v1

    const/high16 v3, 0x41900000    # 18.0f

    const/4 v5, 0x0

    if-eqz v1, :cond_1

    new-instance v1, Lapp/avenue/drive/Glyph;

    const v6, -0x554441

    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v7

    const-string v8, "open"

    invoke-direct {v1, v8, v6, v7}, Lapp/avenue/drive/Glyph;-><init>(Ljava/lang/String;II)V

    goto :goto_2

    :cond_1
    move-object v1, v5

    :goto_2
    if-eqz v1, :cond_2

    .line 720
    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v3

    invoke-virtual {v1, v4, v4, v6, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 721
    :cond_2
    invoke-virtual {v0, v2, v5, v1, v5}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private iconButton(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageButton;
    .locals 4

    .line 1507
    new-instance v0, Landroid/widget/ImageButton;

    invoke-direct {v0, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1508
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 1509
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1510
    new-instance v2, Lapp/avenue/drive/Glyph;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v3

    invoke-direct {v2, p1, p3, v3}, Lapp/avenue/drive/Glyph;-><init>(Ljava/lang/String;II)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1511
    invoke-virtual {v0, p2}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1512
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget p1, p1, Lapp/avenue/drive/Palette;->base:I

    if-eq p4, p1, :cond_1

    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget p1, p1, Lapp/avenue/drive/Palette;->accent:I

    if-eq p4, p1, :cond_1

    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget p1, p1, Lapp/avenue/drive/Palette;->card:I

    if-ne p4, p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v1, p1, Lapp/avenue/drive/Palette;->edge:I

    :cond_1
    :goto_0
    const/16 p1, 0xe

    invoke-direct {p0, p4, p1, v1}, Lapp/avenue/drive/DashboardActivity;->ripple(III)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1513
    new-instance p1, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda29;

    invoke-direct {p1, p5}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda29;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private isRadio(Ljava/lang/String;)Z
    .locals 1

    .line 1150
    const-string v0, "radio"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1151
    invoke-virtual {v0}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private label(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 1483
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1484
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    .line 1485
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1486
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1487
    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    .line 1488
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    if-eqz p4, :cond_0

    .line 1489
    const-string p1, "sans-serif-medium"

    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-object v0
.end method

.method static synthetic lambda$buildMap$0(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 297
    invoke-virtual {p0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$chip$32(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1502
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$choose$25(Landroid/widget/EditText;Ljava/util/List;Ljava/util/List;Landroid/widget/ArrayAdapter;)V
    .locals 3

    .line 904
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 905
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 906
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 907
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/avenue/drive/DashboardActivity$AppEntry;

    .line 908
    invoke-virtual {v1, p0}, Lapp/avenue/drive/DashboardActivity$AppEntry;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 909
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 910
    iget-object v1, v1, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 913
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    const/4 p1, 0x0

    .line 914
    invoke-virtual {p3, p1}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    .line 915
    invoke-virtual {p3}, Landroid/widget/ArrayAdapter;->clear()V

    if-eqz p0, :cond_2

    .line 916
    const-string p0, "No matching apps"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 917
    :cond_2
    invoke-virtual {p3, v0}, Landroid/widget/ArrayAdapter;->addAll(Ljava/util/Collection;)V

    .line 918
    invoke-virtual {p3}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method static synthetic lambda$iconButton$33(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1513
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$loadApps$28(Lapp/avenue/drive/DashboardActivity$AppEntry;)Ljava/lang/String;
    .locals 1

    .line 967
    iget-object p0, p0, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$shortcutButton$16(Ljava/lang/Runnable;Landroid/view/View;)Z
    .locals 0

    .line 592
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$showAppDrawer$23(Lapp/avenue/drive/DashboardActivity$DrawerApps;Landroid/widget/EditText;)V
    .locals 0

    .line 794
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/avenue/drive/DashboardActivity$DrawerApps;->filter(Ljava/lang/String;)V

    return-void
.end method

.method private launch(Lapp/avenue/drive/DashboardActivity$AppEntry;)Z
    .locals 2

    .line 1107
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p1, Lapp/avenue/drive/DashboardActivity$AppEntry;->component:Landroid/content/ComponentName;

    .line 1108
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10200000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 1107
    invoke-virtual {p0, v0}, Lapp/avenue/drive/DashboardActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    .line 1112
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unable to open "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return v0
.end method

.method private loadApps()V
    .locals 9

    .line 949
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 950
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 951
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v3, 0x0

    .line 952
    invoke-virtual {v0, v1, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 953
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 954
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_0

    .line 955
    :cond_0
    invoke-virtual {v4, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v6

    .line 956
    new-instance v7, Lapp/avenue/drive/DashboardActivity$AppEntry;

    new-instance v8, Landroid/content/ComponentName;

    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v8, v5, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v6, :cond_1

    goto :goto_1

    .line 957
    :cond_1
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_1
    invoke-direct {v7, v8, v5}, Lapp/avenue/drive/DashboardActivity$AppEntry;-><init>(Landroid/content/ComponentName;Ljava/lang/String;)V

    .line 958
    iget-object v4, v7, Lapp/avenue/drive/DashboardActivity$AppEntry;->component:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 960
    :cond_2
    new-instance v1, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    sget-object v5, Lapp/avenue/drive/DashboardActivity;->GEO:Landroid/net/Uri;

    invoke-direct {v1, v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    .line 961
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/avenue/drive/DashboardActivity$AppEntry;

    .line 962
    invoke-virtual {v5}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    iput-boolean v3, v5, Lapp/avenue/drive/DashboardActivity$AppEntry;->geo:Z

    goto :goto_2

    .line 965
    :cond_5
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->apps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 966
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->apps:Ljava/util/List;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 967
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->apps:Ljava/util/List;

    new-instance v1, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda28;

    invoke-direct {v1}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda28;-><init>()V

    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 968
    iget v0, p0, Lapp/avenue/drive/DashboardActivity;->appGeneration:I

    add-int/2addr v0, v3

    iput v0, p0, Lapp/avenue/drive/DashboardActivity;->appGeneration:I

    return-void
.end method

.method private locate()V
    .locals 2

    .line 1302
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->hasLocation()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1303
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x18

    invoke-virtual {p0, v0, v1}, Lapp/avenue/drive/DashboardActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    .line 1307
    :cond_0
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->locationOn()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1308
    const-string v0, "android.settings.LOCATION_SOURCE_SETTINGS"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->openSystem(Ljava/lang/String;)V

    return-void

    .line 1311
    :cond_1
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->startLocation()V

    .line 1312
    const-string v0, "locate()"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->mapCommand(Ljava/lang/String;)V

    return-void
.end method

.method private locationOn()Z
    .locals 2

    .line 1316
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->locations:Landroid/location/LocationManager;

    invoke-virtual {v0}, Landroid/location/LocationManager;->isLocationEnabled()Z

    move-result v0

    return v0

    .line 1317
    :cond_0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->locations:Landroid/location/LocationManager;

    const-string v1, "gps"

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->locations:Landroid/location/LocationManager;

    const-string v1, "network"

    .line 1318
    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private maneuverIcon(Landroid/graphics/drawable/Icon;)Landroid/graphics/drawable/Drawable;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 408
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 409
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/drawable/Icon;->getType()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    return-object v0

    .line 412
    :cond_1
    :try_start_0
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_2
    :goto_0
    return-object v0
.end method

.method private mapCommand(Ljava/lang/String;)V
    .locals 3

    .line 1389
    iget-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->mapReady:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "if(window.avenueMap)window.avenueMap."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method

.method private musicToResume()Lapp/avenue/drive/DashboardActivity$AppEntry;
    .locals 4

    .line 1040
    const-string v0, "music"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    .line 1042
    :cond_0
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    const-string v2, "last_music_app"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lapp/avenue/drive/DashboardActivity;->byPackage(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1043
    invoke-virtual {v1}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->isRadio(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    const/4 v1, 0x0

    .line 1044
    invoke-direct {p0, v0, v1}, Lapp/avenue/drive/DashboardActivity;->suggested(Ljava/lang/String;I)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    return-object v0
.end method

.method private navigationApp()Lapp/avenue/drive/DashboardActivity$AppEntry;
    .locals 2

    .line 1001
    const-string v0, "navigation"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    const/4 v1, 0x1

    .line 1003
    invoke-direct {p0, v0, v1}, Lapp/avenue/drive/DashboardActivity;->suggested(Ljava/lang/String;I)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    return-object v0
.end method

.method private openCurrentAudio()V
    .locals 2

    .line 1087
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    invoke-virtual {v0}, Lapp/avenue/drive/PlayerConnection;->current()Landroid/media/session/MediaController;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1089
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1092
    :try_start_0
    invoke-virtual {v1}, Landroid/app/PendingIntent;->send()V
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1098
    :catch_0
    :cond_0
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->byPackage(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1099
    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->launch(Lapp/avenue/drive/DashboardActivity$AppEntry;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 1101
    :cond_1
    iget-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->radioOpened:Z

    if-eqz v0, :cond_2

    const-string v0, "radio"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->openRadio()V

    goto :goto_0

    .line 1102
    :cond_2
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->openMusic()V

    :goto_0
    return-void
.end method

.method private openMusic()V
    .locals 4

    .line 1026
    const-string v0, "music"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    .line 1027
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    invoke-virtual {v2}, Lapp/avenue/drive/PlayerConnection;->current()Landroid/media/session/MediaController;

    move-result-object v2

    if-nez v1, :cond_0

    if-eqz v2, :cond_0

    .line 1028
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->isRadio(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1029
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lapp/avenue/drive/DashboardActivity;->byPackage(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    :cond_0
    if-nez v1, :cond_1

    .line 1031
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->musicToResume()Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    :cond_1
    if-nez v1, :cond_2

    .line 1032
    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->choose(Ljava/lang/String;)V

    goto :goto_0

    .line 1033
    :cond_2
    invoke-direct {p0, v1}, Lapp/avenue/drive/DashboardActivity;->launch(Lapp/avenue/drive/DashboardActivity$AppEntry;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 1034
    iput-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->radioOpened:Z

    .line 1035
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->connectPlayer()V

    :cond_3
    :goto_0
    return-void
.end method

.method private openNavigation()V
    .locals 1

    .line 1020
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->navigationApp()Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1021
    const-string v0, "navigation"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->choose(Ljava/lang/String;)V

    goto :goto_0

    .line 1022
    :cond_0
    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->launch(Lapp/avenue/drive/DashboardActivity$AppEntry;)Z

    :goto_0
    return-void
.end method

.method private openRadio()V
    .locals 2

    .line 1071
    const-string v0, "radio"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1073
    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->choose(Ljava/lang/String;)V

    goto :goto_0

    .line 1074
    :cond_0
    invoke-direct {p0, v1}, Lapp/avenue/drive/DashboardActivity;->launch(Lapp/avenue/drive/DashboardActivity$AppEntry;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 1075
    iput-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->radioOpened:Z

    .line 1076
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->connectPlayer()V

    :cond_1
    :goto_0
    return-void
.end method

.method private openSlot(Ljava/lang/String;)V
    .locals 1

    .line 1081
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1082
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->choose(Ljava/lang/String;)V

    goto :goto_0

    .line 1083
    :cond_0
    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->launch(Lapp/avenue/drive/DashboardActivity$AppEntry;)Z

    :goto_0
    return-void
.end method

.method private openSystem(Ljava/lang/String;)V
    .locals 1

    .line 1119
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lapp/avenue/drive/DashboardActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1121
    :catch_0
    const-string p1, "This device does not offer that setting"

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private rememberMusic(Lapp/avenue/drive/DashboardActivity$AppEntry;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .locals 5

    if-eqz p1, :cond_3

    .line 1059
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1060
    :cond_0
    invoke-virtual {p1}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object p1

    .line 1061
    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1062
    const-string v0, ""

    if-nez p3, :cond_1

    move-object p3, v0

    goto :goto_0

    :cond_1
    invoke-interface {p3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1063
    :goto_0
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    const-string v2, "last_music_app"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, "last_music_artist"

    const-string v4, "last_music_title"

    if-eqz v1, :cond_2

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    .line 1064
    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    .line 1065
    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 1066
    :cond_2
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v4, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1067
    invoke-interface {p1, v3, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_3
    :goto_1
    return-void
.end method

.method private renderDirections(Lapp/avenue/drive/NavigationCue;)V
    .locals 5

    const/16 v0, 0x8

    if-nez p1, :cond_0

    .line 393
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->directionsBanner:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 394
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->maneuverText:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 395
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->maneuverDetail:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 396
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->directionsIcon:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 399
    :cond_0
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->maneuverText:Landroid/widget/TextView;

    iget-object v2, p1, Lapp/avenue/drive/NavigationCue;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 400
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->maneuverDetail:Landroid/widget/TextView;

    iget-object v2, p1, Lapp/avenue/drive/NavigationCue;->detail:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 401
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->maneuverDetail:Landroid/widget/TextView;

    iget-object v2, p1, Lapp/avenue/drive/NavigationCue;->detail:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 402
    iget-object p1, p1, Lapp/avenue/drive/NavigationCue;->icon:Landroid/graphics/drawable/Icon;

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->maneuverIcon(Landroid/graphics/drawable/Icon;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 403
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->directionsIcon:Landroid/widget/ImageView;

    if-nez p1, :cond_2

    new-instance p1, Lapp/avenue/drive/Glyph;

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v1, v1, Lapp/avenue/drive/Palette;->accent:I

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    const-string v4, "navigate"

    invoke-direct {p1, v4, v1, v2}, Lapp/avenue/drive/Glyph;-><init>(Ljava/lang/String;II)V

    :cond_2
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 404
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->directionsBanner:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private renderPlayer()V
    .locals 19

    move-object/from16 v6, p0

    .line 1155
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    invoke-virtual {v0}, Lapp/avenue/drive/PlayerConnection;->current()Landroid/media/session/MediaController;

    move-result-object v0

    .line 1156
    const-string v1, "radio"

    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    if-eqz v0, :cond_0

    .line 1157
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v4}, Lapp/avenue/drive/DashboardActivity;->isRadio(Ljava/lang/String;)Z

    move-result v4

    move v5, v4

    goto :goto_0

    :cond_0
    iget-boolean v4, v6, Lapp/avenue/drive/DashboardActivity;->radioOpened:Z

    if-eqz v4, :cond_1

    if-eqz v1, :cond_1

    const/4 v5, 0x1

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :goto_0
    if-nez v0, :cond_3

    if-eqz v5, :cond_2

    goto :goto_1

    .line 1158
    :cond_2
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->musicToResume()Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->byPackage(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    :goto_1
    move-object v4, v1

    .line 1159
    const-string v1, ""

    if-nez v0, :cond_4

    if-nez v5, :cond_4

    if-eqz v4, :cond_4

    .line 1160
    invoke-virtual {v4}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v6, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    const-string v9, "last_music_app"

    invoke-interface {v8, v9, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/4 v7, 0x1

    goto :goto_2

    :cond_4
    const/4 v7, 0x0

    :goto_2
    const/4 v8, 0x0

    if-nez v0, :cond_5

    move-object v9, v8

    goto :goto_3

    .line 1161
    :cond_5
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v9

    :goto_3
    if-nez v9, :cond_6

    move-object v10, v8

    goto :goto_4

    .line 1162
    :cond_6
    invoke-virtual {v9}, Landroid/media/MediaMetadata;->getDescription()Landroid/media/MediaDescription;

    move-result-object v10

    :goto_4
    if-nez v0, :cond_7

    move-object v11, v8

    goto :goto_5

    .line 1163
    :cond_7
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v11

    .line 1164
    :goto_5
    invoke-static {v11}, Lapp/avenue/drive/PlayerConnection;->isPlaying(Landroid/media/session/PlaybackState;)Z

    move-result v12

    .line 1165
    iget-object v13, v6, Lapp/avenue/drive/DashboardActivity;->mediaSource:Landroid/widget/TextView;

    if-eqz v5, :cond_8

    const-string v14, "Radio"

    goto :goto_6

    :cond_8
    if-eqz v7, :cond_9

    const-string v14, "Last played"

    goto :goto_6

    :cond_9
    const-string v14, "Now playing"

    :goto_6
    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez v9, :cond_a

    const-wide/16 v2, 0x0

    goto :goto_7

    .line 1166
    :cond_a
    const-string v15, "android.media.metadata.DURATION"

    invoke-virtual {v9, v15}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v15

    move-wide v2, v15

    :goto_7
    iput-wide v2, v6, Lapp/avenue/drive/DashboardActivity;->duration:J

    if-nez v10, :cond_b

    move-object v2, v8

    goto :goto_8

    .line 1168
    :cond_b
    invoke-virtual {v10}, Landroid/media/MediaDescription;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    :goto_8
    if-nez v9, :cond_c

    goto :goto_9

    .line 1169
    :cond_c
    const-string v3, "android.media.metadata.ARTIST"

    invoke-virtual {v9, v3}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v8

    .line 1170
    :goto_9
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_d

    if-eqz v10, :cond_d

    invoke-virtual {v10}, Landroid/media/MediaDescription;->getSubtitle()Ljava/lang/CharSequence;

    move-result-object v8

    :cond_d
    if-eqz v12, :cond_e

    if-nez v5, :cond_e

    .line 1171
    invoke-direct {v6, v4, v2, v8}, Lapp/avenue/drive/DashboardActivity;->rememberMusic(Lapp/avenue/drive/DashboardActivity$AppEntry;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    :cond_e
    if-eqz v7, :cond_f

    .line 1173
    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    const-string v3, "last_music_title"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1174
    iget-object v3, v6, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    const-string v7, "last_music_artist"

    invoke-interface {v3, v7, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :cond_f
    if-nez v4, :cond_10

    move-object v3, v1

    goto :goto_a

    .line 1176
    :cond_10
    iget-object v3, v4, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    .line 1177
    :goto_a
    iget-object v7, v6, Lapp/avenue/drive/DashboardActivity;->track:Landroid/widget/TextView;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_11

    const-string v2, "Nothing playing"

    invoke-static {v4, v2}, Lapp/avenue/drive/DashboardActivity;->appLabel(Lapp/avenue/drive/DashboardActivity$AppEntry;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_11
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1178
    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->playbackResume:Lapp/avenue/drive/PlaybackResume;

    invoke-virtual {v2}, Lapp/avenue/drive/PlaybackResume;->pending()Z

    move-result v2

    if-eqz v2, :cond_12

    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->artist:Landroid/widget/TextView;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Connecting to "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\u2026"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_c

    .line 1179
    :cond_12
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_13

    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->artist:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_c

    :cond_13
    if-eqz v0, :cond_15

    .line 1180
    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->artist:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_14

    const-string v7, "Audio"

    goto :goto_b

    :cond_14
    move-object v7, v3

    :goto_b
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_c

    :cond_15
    if-eqz v5, :cond_16

    .line 1181
    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    invoke-virtual {v2}, Lapp/avenue/drive/PlayerConnection;->hasAccess()Z

    move-result v2

    if-eqz v2, :cond_16

    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->artist:Landroid/widget/TextView;

    const-string v7, "Open radio for station controls"

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_c

    :cond_16
    if-eqz v4, :cond_17

    .line 1182
    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->artist:Landroid/widget/TextView;

    const-string v7, "Tap to open"

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_c

    .line 1183
    :cond_17
    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->artist:Landroid/widget/TextView;

    const-string v7, "Tap to open an audio app"

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1185
    :goto_c
    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->playerAction:Landroid/widget/TextView;

    iget-object v7, v6, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    invoke-virtual {v7}, Lapp/avenue/drive/PlayerConnection;->hasAccess()Z

    move-result v7

    if-eqz v7, :cond_18

    const/16 v7, 0x8

    goto :goto_d

    :cond_18
    const/4 v7, 0x0

    :goto_d
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v12, :cond_19

    const-wide/16 v15, 0x2

    goto :goto_e

    :cond_19
    const-wide/16 v15, 0x4

    .line 1187
    :goto_e
    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->previous:Landroid/widget/ImageButton;

    move-object v7, v9

    const-wide/16 v8, 0x10

    invoke-static {v11, v8, v9}, Lapp/avenue/drive/DashboardActivity;->supports(Landroid/media/session/PlaybackState;J)Z

    move-result v8

    invoke-direct {v6, v2, v8}, Lapp/avenue/drive/DashboardActivity;->updateTransport(Landroid/widget/ImageButton;Z)V

    .line 1188
    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->next:Landroid/widget/ImageButton;

    const-wide/16 v8, 0x20

    invoke-static {v11, v8, v9}, Lapp/avenue/drive/DashboardActivity;->supports(Landroid/media/session/PlaybackState;J)Z

    move-result v8

    invoke-direct {v6, v2, v8}, Lapp/avenue/drive/DashboardActivity;->updateTransport(Landroid/widget/ImageButton;Z)V

    if-nez v0, :cond_1a

    if-nez v5, :cond_1a

    if-eqz v4, :cond_1a

    .line 1189
    iget-object v2, v6, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    invoke-virtual {v2}, Lapp/avenue/drive/PlayerConnection;->hasAccess()Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 v2, 0x1

    goto :goto_f

    :cond_1a
    const/4 v2, 0x0

    .line 1190
    :goto_f
    iget-object v8, v6, Lapp/avenue/drive/DashboardActivity;->play:Landroid/widget/ImageButton;

    iget-object v9, v6, Lapp/avenue/drive/DashboardActivity;->playbackResume:Lapp/avenue/drive/PlaybackResume;

    invoke-virtual {v9}, Lapp/avenue/drive/PlaybackResume;->pending()Z

    move-result v9

    if-nez v9, :cond_1c

    if-nez v2, :cond_1b

    const-wide/16 v17, 0x200

    or-long v13, v15, v17

    .line 1191
    invoke-static {v11, v13, v14}, Lapp/avenue/drive/DashboardActivity;->supports(Landroid/media/session/PlaybackState;J)Z

    move-result v9

    if-eqz v9, :cond_1c

    :cond_1b
    const/4 v9, 0x1

    goto :goto_10

    :cond_1c
    const/4 v9, 0x0

    .line 1190
    :goto_10
    invoke-direct {v6, v8, v9}, Lapp/avenue/drive/DashboardActivity;->updateTransport(Landroid/widget/ImageButton;Z)V

    .line 1192
    iget-object v8, v6, Lapp/avenue/drive/DashboardActivity;->play:Landroid/widget/ImageButton;

    new-instance v9, Lapp/avenue/drive/Glyph;

    if-eqz v12, :cond_1d

    const-string v13, "pause"

    goto :goto_11

    :cond_1d
    const-string v13, "play"

    :goto_11
    iget-object v14, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v14, v14, Lapp/avenue/drive/Palette;->base:I

    const/high16 v15, 0x41c00000    # 24.0f

    invoke-direct {v6, v15}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v15

    invoke-direct {v9, v13, v14, v15}, Lapp/avenue/drive/Glyph;-><init>(Ljava/lang/String;II)V

    invoke-virtual {v8, v9}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1193
    iget-object v8, v6, Lapp/avenue/drive/DashboardActivity;->play:Landroid/widget/ImageButton;

    if-eqz v12, :cond_1e

    const-string v2, "Pause"

    goto :goto_12

    :cond_1e
    if-eqz v2, :cond_1f

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v9, "Resume "

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_12

    :cond_1f
    const-string v2, "Play"

    :goto_12
    invoke-virtual {v8, v2}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1194
    iget-wide v2, v6, Lapp/avenue/drive/DashboardActivity;->duration:J

    const-wide/16 v8, 0x0

    cmp-long v2, v2, v8

    if-lez v2, :cond_20

    if-eqz v11, :cond_20

    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v2

    cmp-long v2, v2, v8

    if-ltz v2, :cond_20

    const/4 v2, 0x1

    goto :goto_13

    :cond_20
    const/4 v2, 0x0

    .line 1195
    :goto_13
    iget-object v3, v6, Lapp/avenue/drive/DashboardActivity;->seek:Landroid/widget/SeekBar;

    if-eqz v2, :cond_21

    const/4 v8, 0x0

    goto :goto_14

    :cond_21
    const/16 v8, 0x8

    :goto_14
    invoke-virtual {v3, v8}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 1196
    iget-object v3, v6, Lapp/avenue/drive/DashboardActivity;->elapsed:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-eqz v2, :cond_22

    iget-boolean v8, v6, Lapp/avenue/drive/DashboardActivity;->compact:Z

    if-nez v8, :cond_22

    const/4 v8, 0x0

    goto :goto_15

    :cond_22
    const/16 v8, 0x8

    :goto_15
    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    .line 1197
    iget-object v3, v6, Lapp/avenue/drive/DashboardActivity;->seek:Landroid/widget/SeekBar;

    const-wide/16 v8, 0x100

    invoke-static {v11, v8, v9}, Lapp/avenue/drive/DashboardActivity;->supports(Landroid/media/session/PlaybackState;J)Z

    move-result v8

    if-eqz v8, :cond_23

    if-eqz v2, :cond_23

    const/4 v2, 0x1

    goto :goto_16

    :cond_23
    const/4 v2, 0x0

    :goto_16
    invoke-virtual {v3, v2}, Landroid/widget/SeekBar;->setEnabled(Z)V

    if-nez v0, :cond_24

    goto :goto_17

    .line 1198
    :cond_24
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    :goto_17
    move-object/from16 v0, p0

    move-object v2, v7

    move-object v3, v10

    .line 1199
    invoke-direct/range {v0 .. v5}, Lapp/avenue/drive/DashboardActivity;->updateArt(Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/media/MediaDescription;Lapp/avenue/drive/DashboardActivity$AppEntry;Z)V

    .line 1200
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->updateProgress()V

    return-void
.end method

.method private renderRoute(Ljava/lang/String;)V
    .locals 2

    .line 387
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity;->routeLine:Ljava/lang/String;

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "route("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->mapCommand(Ljava/lang/String;)V

    return-void
.end method

.method private renderShortcuts()V
    .locals 11

    .line 555
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->shortcuts:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 556
    const-string v0, "radio"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    .line 557
    const-string v1, "shortcut"

    invoke-direct {p0, v1}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    .line 558
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->shortcuts:Landroid/widget/LinearLayout;

    new-instance v7, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda13;

    invoke-direct {v7, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda13;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const/4 v8, 0x0

    const-string v4, "Apps"

    const-string v5, "apps"

    const v6, -0x554441

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lapp/avenue/drive/DashboardActivity;->shortcutButton(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {p0, v4}, Lapp/avenue/drive/DashboardActivity;->shortcutParams(Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 559
    new-instance v9, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda14;

    invoke-direct {v9, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda14;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    new-instance v10, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda15;

    invoke-direct {v10, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda15;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v6, "Radio"

    const-string v7, "radio"

    const/16 v8, -0x255a

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lapp/avenue/drive/DashboardActivity;->shortcutButton(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v0, :cond_0

    .line 560
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Open Radio: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 561
    :cond_0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->shortcuts:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->shortcutParams(Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v1, :cond_1

    .line 562
    const-string v0, "Shortcut"

    goto :goto_0

    :cond_1
    iget-object v0, v1, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    :goto_0
    move-object v5, v0

    if-nez v1, :cond_2

    const-string v0, "plus"

    goto :goto_1

    :cond_2
    const-string v0, "open"

    :goto_1
    move-object v6, v0

    new-instance v8, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda16;

    invoke-direct {v8, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda16;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    new-instance v9, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda17;

    invoke-direct {v9, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda17;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const v7, -0x554441

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lapp/avenue/drive/DashboardActivity;->shortcutButton(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    .line 564
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->shortcuts:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->shortcutParams(Z)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private resizePanels()V
    .locals 6

    .line 525
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    iget-boolean v1, p0, Lapp/avenue/drive/DashboardActivity;->expanded:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 526
    iget-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->wide:Z

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v3, -0x1

    if-eqz v0, :cond_2

    .line 527
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->mapPanel:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 528
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    mul-int/lit8 v1, v0, 0x2b

    .line 529
    div-int/lit8 v1, v1, 0x64

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0xa

    const/16 v2, 0xe6

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v1, 0x154

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 530
    invoke-direct {p0, v0, v3}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 531
    iget-boolean v1, p0, Lapp/avenue/drive/DashboardActivity;->audioOnLeft:Z

    const/high16 v2, 0x41100000    # 9.0f

    if-eqz v1, :cond_1

    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    goto :goto_1

    .line 532
    :cond_1
    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 533
    :goto_1
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 535
    :cond_2
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->mapPanel:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3f933333    # 1.15f

    invoke-direct {v4, v3, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 536
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 537
    invoke-direct {p0, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 538
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->media:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 540
    :goto_2
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->expand:Landroid/widget/ImageButton;

    iget-boolean v1, p0, Lapp/avenue/drive/DashboardActivity;->expanded:Z

    if-eqz v1, :cond_3

    const-string v1, "Restore split view"

    goto :goto_3

    :cond_3
    const-string v1, "Enlarge map"

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 541
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->expand:Landroid/widget/ImageButton;

    new-instance v1, Lapp/avenue/drive/Glyph;

    iget-boolean v2, p0, Lapp/avenue/drive/DashboardActivity;->expanded:Z

    if-eqz v2, :cond_4

    const-string v2, "maps"

    goto :goto_4

    :cond_4
    const-string v2, "open"

    :goto_4
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v3

    const v4, -0xc080a

    invoke-direct {v1, v2, v4, v3}, Lapp/avenue/drive/Glyph;-><init>(Ljava/lang/String;II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private resizeWebMap()V
    .locals 4

    .line 551
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    new-instance v1, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda41;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-wide/16 v2, 0x78

    invoke-virtual {v0, v1, v2, v3}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private resumeMusic()V
    .locals 4

    .line 1048
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->musicToResume()Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1049
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->playbackResume:Lapp/avenue/drive/PlaybackResume;

    invoke-virtual {v1}, Lapp/avenue/drive/PlaybackResume;->pending()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1050
    :cond_0
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->playbackResume:Lapp/avenue/drive/PlaybackResume;

    invoke-virtual {v0}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda37;

    invoke-direct {v3, p0, v0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda37;-><init>(Lapp/avenue/drive/DashboardActivity;Lapp/avenue/drive/DashboardActivity$AppEntry;)V

    invoke-virtual {v1, v2, v3}, Lapp/avenue/drive/PlaybackResume;->start(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 1055
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->renderPlayer()V

    :cond_1
    :goto_0
    return-void
.end method

.method private ripple(III)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 1478
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x28ffffff

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-direct {p0, p1, p2, p3}, Lapp/avenue/drive/DashboardActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    const/4 p3, -0x1

    const/4 v2, 0x0

    .line 1479
    invoke-direct {p0, p3, p2, v2}, Lapp/avenue/drive/DashboardActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-direct {v0, v1, p1, p2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private row()Landroid/widget/LinearLayout;
    .locals 2

    .line 1445
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1446
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private saveSlot(Ljava/lang/String;Lapp/avenue/drive/DashboardActivity$AppEntry;)V
    .locals 1

    if-nez p2, :cond_0

    .line 938
    iget-object p2, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 939
    :cond_0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object p2, p2, Lapp/avenue/drive/DashboardActivity$AppEntry;->component:Landroid/content/ComponentName;

    invoke-virtual {p2}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 940
    :goto_0
    const-string p2, "radio"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "music"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->playbackResume:Lapp/avenue/drive/PlaybackResume;

    invoke-virtual {v0}, Lapp/avenue/drive/PlaybackResume;->cancel()V

    .line 941
    :cond_2
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/4 p2, 0x0

    iput-boolean p2, p0, Lapp/avenue/drive/DashboardActivity;->radioOpened:Z

    .line 942
    :cond_3
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->renderShortcuts()V

    .line 943
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->updateNavigationButton()V

    .line 944
    const-string p2, "navigation"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->watchDirections()V

    .line 945
    :cond_4
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->connectPlayer()V

    return-void
.end method

.method private selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;
    .locals 3

    .line 990
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    const-string v1, ""

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 991
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->apps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/avenue/drive/DashboardActivity$AppEntry;

    iget-object v2, v1, Lapp/avenue/drive/DashboardActivity$AppEntry;->component:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private setAsHome()V
    .locals 3

    .line 865
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    .line 866
    const-class v0, Landroid/app/role/RoleManager;

    invoke-virtual {p0, v0}, Lapp/avenue/drive/DashboardActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/role/RoleManager;

    if-eqz v0, :cond_0

    .line 867
    const-string v1, "android.app.role.HOME"

    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->isRoleAvailable(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->isRoleHeld(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 868
    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->createRequestRoleIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0x19

    invoke-virtual {p0, v0, v1}, Lapp/avenue/drive/DashboardActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 872
    :cond_0
    const-string v0, "android.settings.HOME_SETTINGS"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->openSystem(Ljava/lang/String;)V

    return-void
.end method

.method private shape(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 1470
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1471
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p2

    .line 1472
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p3, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 1473
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private shortcutButton(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 10

    .line 573
    invoke-direct {p0, p1, p2, p3, p4}, Lapp/avenue/drive/DashboardActivity;->chip(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p4

    const/16 v0, 0x11

    .line 574
    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 575
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->showShortcutLabels()Z

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    .line 576
    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 577
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 579
    new-instance v0, Lapp/avenue/drive/Glyph;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, p2, p3, v3}, Lapp/avenue/drive/Glyph;-><init>(Ljava/lang/String;II)V

    invoke-virtual {p4, v0, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 p2, 0x40800000    # 4.0f

    .line 580
    invoke-direct {p0, p2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result p2

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    goto :goto_0

    .line 582
    :cond_0
    const-string v3, ""

    invoke-virtual {p4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 583
    invoke-virtual {p4, v2, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 584
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    const v3, 0x28ffffff

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    iget-object v4, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v4, v4, Lapp/avenue/drive/Palette;->button:I

    iget-object v5, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v5, v5, Lapp/avenue/drive/Palette;->edge:I

    const/16 v6, 0xc

    .line 585
    invoke-direct {p0, v4, v6, v5}, Lapp/avenue/drive/DashboardActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const/4 v5, -0x1

    invoke-direct {p0, v5, v6, p1}, Lapp/avenue/drive/DashboardActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 584
    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 586
    new-instance v2, Lapp/avenue/drive/Glyph;

    const/high16 v3, 0x41e80000    # 29.0f

    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v3

    invoke-direct {v2, p2, p3, v3}, Lapp/avenue/drive/Glyph;-><init>(Ljava/lang/String;II)V

    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 587
    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setForegroundGravity(I)V

    .line 589
    :goto_0
    new-instance p2, Landroid/graphics/drawable/InsetDrawable;

    invoke-virtual {p4}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    const/high16 p3, 0x40e00000    # 7.0f

    invoke-direct {p0, p3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-direct {p0, p3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v9

    const/4 v6, 0x0

    move-object v4, p2

    invoke-direct/range {v4 .. v9}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v1, :cond_1

    const/high16 p2, 0x40a00000    # 5.0f

    .line 590
    invoke-direct {p0, p2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result p2

    goto :goto_1

    :cond_1
    move p2, p1

    .line 591
    :goto_1
    invoke-virtual {p4, p2, p1, p2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz p5, :cond_2

    .line 592
    new-instance p1, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda27;

    invoke-direct {p1, p5}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda27;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_2
    return-object p4
.end method

.method private shortcutParams(Z)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 601
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->showShortcutLabels()Z

    move-result v0

    const/16 v1, 0x30

    if-eqz v0, :cond_0

    const/16 v0, 0x4e

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-direct {p0, v0, v1}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    if-eqz p1, :cond_1

    const/high16 p1, 0x40800000    # 4.0f

    .line 602
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result p1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    return-object v0
.end method

.method private showAppDrawer()V
    .locals 22

    move-object/from16 v6, p0

    .line 744
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->loadApps()V

    .line 745
    new-instance v7, Landroid/app/Dialog;

    const/high16 v0, 0x7f020000

    invoke-direct {v7, v6, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 746
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v8

    .line 747
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v0, v0, Lapp/avenue/drive/Palette;->base:I

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v0, 0x41600000    # 14.0f

    .line 748
    invoke-direct {v6, v0}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {v6, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    invoke-direct {v6, v0}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v0

    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {v6, v9}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v3

    invoke-virtual {v8, v1, v2, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 749
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    const/16 v11, 0x10

    .line 750
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v12, 0x1

    .line 751
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    const/16 v0, 0x38

    const/4 v13, -0x1

    .line 752
    invoke-direct {v6, v13, v0}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 753
    const-string v0, "Apps"

    const/16 v1, 0x16

    const v2, -0xc080a

    invoke-direct {v6, v0, v1, v2, v12}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 754
    new-instance v1, Lapp/avenue/drive/Glyph;

    iget-object v3, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v3, v3, Lapp/avenue/drive/Palette;->accent:I

    const/high16 v4, 0x41b80000    # 23.0f

    invoke-direct {v6, v4}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v4

    const-string v5, "apps"

    invoke-direct {v1, v5, v3, v4}, Lapp/avenue/drive/Glyph;-><init>(Ljava/lang/String;II)V

    const/4 v14, 0x0

    invoke-virtual {v0, v1, v14, v14, v14}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41100000    # 9.0f

    .line 756
    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 757
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v3, v6, Lapp/avenue/drive/DashboardActivity;->wide:Z

    const/high16 v15, 0x3f800000    # 1.0f

    if-eqz v3, :cond_0

    move v3, v15

    goto :goto_0

    :cond_0
    const v3, 0x3f19999a    # 0.6f

    :goto_0
    const/4 v5, 0x0

    const/4 v4, -0x2

    invoke-direct {v1, v5, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 758
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, v6}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 759
    invoke-virtual {v3, v12}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/high16 v0, 0x41700000    # 15.0f

    .line 760
    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 761
    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setTextColor(I)V

    const v2, -0x554441

    .line 762
    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 763
    const-string v0, "Search apps"

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 764
    const-string v0, "Search installed apps"

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setContentDescription(Ljava/lang/CharSequence;)V

    const v0, 0x80001

    .line 765
    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setInputType(I)V

    const v0, 0x10000006

    .line 766
    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setImeOptions(I)V

    const/high16 v0, 0x41400000    # 12.0f

    .line 768
    invoke-direct {v6, v0}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    invoke-direct {v6, v0}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v0

    invoke-virtual {v3, v1, v5, v0, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 769
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v0, v0, Lapp/avenue/drive/Palette;->card:I

    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v1, v1, Lapp/avenue/drive/Palette;->edge:I

    const/16 v2, 0xd

    invoke-direct {v6, v0, v2, v1}, Lapp/avenue/drive/DashboardActivity;->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 770
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42400000    # 48.0f

    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    invoke-direct {v0, v5, v1, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 771
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v2, v0, Lapp/avenue/drive/Palette;->button:I

    new-instance v1, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, v7}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda9;-><init>(Landroid/app/Dialog;)V

    const-string v17, "close"

    const-string v18, "Close apps"

    const v19, -0xc080a

    move-object/from16 v0, p0

    move-object/from16 v20, v1

    move-object/from16 v1, v17

    move/from16 v16, v2

    const v14, -0x554441

    move-object/from16 v2, v18

    move-object/from16 v21, v3

    move/from16 v3, v19

    move/from16 v4, v16

    move v11, v5

    move-object/from16 v5, v20

    invoke-direct/range {v0 .. v5}, Lapp/avenue/drive/DashboardActivity;->iconButton(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/ImageButton;

    move-result-object v0

    const/16 v1, 0x8

    const/16 v2, 0x30

    .line 772
    invoke-direct {v6, v2, v2, v1, v11}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 771
    invoke-virtual {v10, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 774
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 775
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v13, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 776
    invoke-direct {v6, v9}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 777
    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 778
    new-instance v1, Landroid/widget/GridView;

    invoke-direct {v1, v6}, Landroid/widget/GridView;-><init>(Landroid/content/Context;)V

    .line 779
    invoke-virtual {v1, v13}, Landroid/widget/GridView;->setNumColumns(I)V

    .line 780
    iget-boolean v2, v6, Lapp/avenue/drive/DashboardActivity;->wide:Z

    if-eqz v2, :cond_1

    const/high16 v2, 0x42dc0000    # 110.0f

    goto :goto_1

    :cond_1
    const/high16 v2, 0x42b40000    # 90.0f

    :goto_1
    invoke-direct {v6, v2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setColumnWidth(I)V

    const/4 v2, 0x2

    .line 781
    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setStretchMode(I)V

    .line 782
    invoke-direct {v6, v9}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setHorizontalSpacing(I)V

    .line 783
    invoke-direct {v6, v9}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setVerticalSpacing(I)V

    const/16 v2, 0x11

    .line 784
    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setGravity(I)V

    .line 785
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 786
    const-string v3, "No matching apps"

    const/16 v4, 0x10

    invoke-direct {v6, v3, v4, v14, v12}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 787
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 788
    new-instance v0, Lapp/avenue/drive/DashboardActivity$DrawerApps;

    const/4 v2, 0x0

    invoke-direct {v0, v6, v2}, Lapp/avenue/drive/DashboardActivity$DrawerApps;-><init>(Lapp/avenue/drive/DashboardActivity;Lapp/avenue/drive/DashboardActivity$1;)V

    .line 789
    invoke-virtual {v1, v0}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 790
    invoke-virtual {v1, v3}, Landroid/widget/GridView;->setEmptyView(Landroid/view/View;)V

    .line 791
    new-instance v2, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, v6, v0, v7}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda10;-><init>(Lapp/avenue/drive/DashboardActivity;Lapp/avenue/drive/DashboardActivity$DrawerApps;Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 794
    new-instance v1, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda11;

    move-object/from16 v2, v21

    invoke-direct {v1, v0, v2}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda11;-><init>(Lapp/avenue/drive/DashboardActivity$DrawerApps;Landroid/widget/EditText;)V

    invoke-direct {v6, v2, v1}, Lapp/avenue/drive/DashboardActivity;->watchSearch(Landroid/widget/EditText;Ljava/lang/Runnable;)V

    .line 795
    const-string v1, ""

    invoke-virtual {v0, v1}, Lapp/avenue/drive/DashboardActivity$DrawerApps;->filter(Ljava/lang/String;)V

    .line 796
    invoke-virtual {v7, v8}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 797
    invoke-virtual {v7}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 798
    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v1, v1, Lapp/avenue/drive/Palette;->base:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    const/16 v1, 0x13

    .line 799
    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 801
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 802
    invoke-virtual {v7}, Landroid/app/Dialog;->show()V

    .line 803
    invoke-virtual {v0, v13, v13}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method

.method private showAppearance()V
    .locals 17

    move-object/from16 v6, p0

    const/4 v7, 0x1

    .line 635
    new-array v8, v7, [Lapp/avenue/drive/Palette;

    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    const/4 v9, 0x0

    aput-object v0, v8, v9

    .line 636
    iget-object v1, v6, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    const-string v2, "custom_colour"

    iget v0, v0, Lapp/avenue/drive/Palette;->colour:I

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 637
    new-array v2, v7, [Lapp/avenue/drive/Palette;

    invoke-static {v0}, Lapp/avenue/drive/Palette;->custom(I)Lapp/avenue/drive/Palette;

    move-result-object v0

    aput-object v0, v2, v9

    .line 638
    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    .line 639
    new-instance v11, Landroid/widget/ScrollView;

    invoke-direct {v11, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 640
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v12

    const/high16 v0, 0x41a00000    # 20.0f

    .line 641
    invoke-direct {v6, v0}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v6, v3}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v4

    invoke-direct {v6, v0}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v0

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v6, v5}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v5

    invoke-virtual {v12, v1, v4, v0, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 642
    invoke-virtual {v11, v12}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 643
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v13

    const/16 v0, 0x10

    .line 644
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 645
    invoke-virtual/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->screenWidthDp:I

    const/16 v4, 0x1a4

    if-ge v1, v4, :cond_0

    const-string v1, "Palette"

    goto :goto_0

    :cond_0
    const-string v1, "Colour palette"

    :goto_0
    const/16 v14, 0xe

    const v15, -0xc080a

    .line 646
    invoke-direct {v6, v1, v14, v15, v7}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 647
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 648
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x2c

    .line 649
    invoke-direct {v6, v5, v4}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 650
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v4, 0x4

    const/16 v3, 0x30

    .line 651
    invoke-direct {v6, v5, v3, v9, v4}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v12, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 652
    sget-object v4, Lapp/avenue/drive/Palette;->PRESETS:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    const/4 v0, 0x2

    if-eqz v16, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v7, v16

    check-cast v7, Lapp/avenue/drive/Palette;

    .line 653
    invoke-interface {v10}, Ljava/util/Map;->size()I

    move-result v14

    if-ne v14, v0, :cond_1

    .line 654
    invoke-direct/range {p0 .. p0}, Lapp/avenue/drive/DashboardActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x6

    .line 655
    invoke-direct {v6, v5, v3, v9, v1}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v1, v0

    .line 657
    :cond_1
    iget-object v0, v7, Lapp/avenue/drive/Palette;->label:Ljava/lang/String;

    const/4 v3, 0x1

    const/16 v14, 0xe

    invoke-direct {v6, v0, v14, v15, v3}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v14, 0x10

    .line 658
    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v14, 0x41400000    # 12.0f

    .line 659
    invoke-direct {v6, v14}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v14

    const/high16 v15, 0x41000000    # 8.0f

    invoke-direct {v6, v15}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v14, v9, v5, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 660
    invoke-direct {v6, v15}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 661
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 662
    new-instance v3, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda42;

    invoke-direct {v3, v6, v8, v7, v10}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda42;-><init>(Lapp/avenue/drive/DashboardActivity;[Lapp/avenue/drive/Palette;Lapp/avenue/drive/Palette;Ljava/util/Map;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 666
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v14, -0x1

    invoke-direct {v3, v9, v14, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 667
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v15

    if-eqz v15, :cond_2

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-direct {v6, v15}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v15

    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 668
    :cond_2
    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 669
    invoke-interface {v10, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v5, v14

    const/16 v0, 0x10

    const/16 v3, 0x30

    const/4 v7, 0x1

    const/16 v14, 0xe

    const v15, -0xc080a

    goto :goto_1

    :cond_3
    move v14, v5

    const/high16 v5, 0x3f800000    # 1.0f

    .line 671
    const-string v1, "Custom colour"

    const/16 v3, 0xe

    const v4, -0xc080a

    const/4 v7, 0x1

    invoke-direct {v6, v1, v3, v4, v7}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v15

    const/16 v1, 0x10

    .line 672
    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 673
    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v3

    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    invoke-virtual {v15, v3, v9, v1, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 674
    invoke-direct {v6, v1}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v1

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 675
    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 676
    aget-object v1, v2, v9

    invoke-interface {v10, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 677
    new-instance v7, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda43;

    move v4, v0

    move-object v0, v7

    move-object/from16 v1, p0

    move v14, v5

    const/16 v5, 0x30

    move-object v3, v10

    const/16 v14, 0x2c

    move-object v4, v8

    move-object v5, v15

    invoke-direct/range {v0 .. v5}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda43;-><init>(Lapp/avenue/drive/DashboardActivity;[Lapp/avenue/drive/Palette;Ljava/util/Map;[Lapp/avenue/drive/Palette;Landroid/widget/TextView;)V

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v0, 0xac

    .line 684
    invoke-direct {v6, v0, v14}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v13, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 685
    iget-object v0, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    invoke-direct {v6, v10, v0}, Lapp/avenue/drive/DashboardActivity;->highlightPalette(Ljava/util/Map;Lapp/avenue/drive/Palette;)V

    .line 687
    const-string v0, "Audio card in landscape"

    const/16 v1, 0xe

    const v2, -0xc080a

    const/4 v3, 0x1

    invoke-direct {v6, v0, v1, v2, v3}, Lapp/avenue/drive/DashboardActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x1c

    const/16 v2, 0x8

    const/4 v3, -0x1

    invoke-direct {v6, v3, v1, v9, v2}, Lapp/avenue/drive/DashboardActivity;->spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 688
    new-instance v0, Landroid/widget/RadioGroup;

    invoke-direct {v0, v6}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    .line 689
    invoke-virtual {v0, v9}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 690
    new-instance v1, Landroid/widget/RadioButton;

    invoke-direct {v1, v6}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 691
    new-instance v2, Landroid/widget/RadioButton;

    invoke-direct {v2, v6}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 692
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/RadioButton;->setId(I)V

    .line 693
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/RadioButton;->setId(I)V

    .line 694
    const-string v4, "Left"

    invoke-virtual {v1, v4}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 695
    const-string v4, "Right"

    invoke-virtual {v2, v4}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 696
    filled-new-array {v1, v2}, [Landroid/widget/RadioButton;

    move-result-object v4

    move v5, v9

    :goto_2
    const/4 v7, 0x2

    if-ge v5, v7, :cond_4

    aget-object v10, v4, v5

    const v13, -0xc080a

    .line 697
    invoke-virtual {v10, v13}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 698
    iget-object v14, v6, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v14, v14, Lapp/avenue/drive/Palette;->accent:I

    invoke-static {v14}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v14

    invoke-virtual {v10, v14}, Landroid/widget/RadioButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 699
    new-instance v14, Landroid/widget/RadioGroup$LayoutParams;

    const/high16 v15, 0x42400000    # 48.0f

    invoke-direct {v6, v15}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v15

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v14, v9, v15, v7}, Landroid/widget/RadioGroup$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v10, v14}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 701
    :cond_4
    iget-boolean v4, v6, Lapp/avenue/drive/DashboardActivity;->audioOnLeft:Z

    if-eqz v4, :cond_5

    invoke-virtual {v1}, Landroid/widget/RadioButton;->getId()I

    move-result v2

    goto :goto_3

    :cond_5
    invoke-virtual {v2}, Landroid/widget/RadioButton;->getId()I

    move-result v2

    :goto_3
    invoke-virtual {v0, v2}, Landroid/widget/RadioGroup;->check(I)V

    const/16 v2, 0x30

    .line 702
    invoke-direct {v6, v3, v2}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v12, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 703
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v6}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Appearance"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "Cancel"

    const/4 v4, 0x0

    .line 704
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda44;

    invoke-direct {v3, v6, v8, v0, v1}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda44;-><init>(Lapp/avenue/drive/DashboardActivity;[Lapp/avenue/drive/Palette;Landroid/widget/RadioGroup;Landroid/widget/RadioButton;)V

    .line 705
    const-string v0, "Apply"

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 707
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showDirectionsSettings()V
    .locals 4

    .line 358
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "map_directions"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 363
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Directions on map"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Trinity Auto uses the active turn-by-turn notification from your chosen navigation app to show directions on the map. The directions stay on this device. Vela Route Test can also share its live route line on this device. Start a route in your navigation app, then return to Trinity Auto."

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    if-eqz v0, :cond_0

    .line 364
    const-string v2, "Done"

    goto :goto_0

    :cond_0
    const-string v2, "Enable"

    :goto_0
    new-instance v3, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda38;

    invoke-direct {v3, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda38;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    if-eqz v0, :cond_1

    .line 370
    new-instance v0, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda39;

    invoke-direct {v0, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda39;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    const-string v2, "Turn off"

    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    .line 375
    :cond_1
    const-string v0, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 377
    :goto_1
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showSettings()V
    .locals 14

    .line 607
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->navigationApp()Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    .line 608
    const-string v1, "music"

    invoke-direct {p0, v1}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v1

    .line 609
    const-string v2, "radio"

    invoke-direct {p0, v2}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v2

    .line 610
    const-string v3, "shortcut"

    invoke-direct {p0, v3}, Lapp/avenue/drive/DashboardActivity;->selected(Ljava/lang/String;)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v3

    .line 611
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Navigation app  \u00b7  "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 613
    const-string v5, "Choose app"

    invoke-static {v0, v5}, Lapp/avenue/drive/DashboardActivity;->appLabel(Lapp/avenue/drive/DashboardActivity$AppEntry;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 614
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    const-string v4, "map_directions"

    const/4 v6, 0x0

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "On"

    goto :goto_0

    :cond_0
    const-string v0, "Off"

    :goto_0
    const-string v4, "Directions on map  \u00b7  "

    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Music app  \u00b7  "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "Automatic"

    .line 615
    invoke-static {v1, v4}, Lapp/avenue/drive/DashboardActivity;->appLabel(Lapp/avenue/drive/DashboardActivity$AppEntry;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Radio app  \u00b7  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 616
    invoke-static {v2, v5}, Lapp/avenue/drive/DashboardActivity;->appLabel(Lapp/avenue/drive/DashboardActivity$AppEntry;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Shortcut app  \u00b7  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 617
    invoke-static {v3, v5}, Lapp/avenue/drive/DashboardActivity;->appLabel(Lapp/avenue/drive/DashboardActivity$AppEntry;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "Media access"

    const-string v13, "Set as Home app"

    const-string v6, "Appearance"

    filled-new-array/range {v6 .. v13}, [Ljava/lang/String;

    move-result-object v0

    .line 620
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Dashboard settings"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda0;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Done"

    const/4 v2, 0x0

    .line 631
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showShortcutLabels()Z
    .locals 2

    .line 597
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    const/16 v1, 0x1f4

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private size(II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 1451
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->dim(I)I

    move-result p1

    invoke-direct {p0, p2}, Lapp/avenue/drive/DashboardActivity;->dim(I)I

    move-result p2

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private spaced(IIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 1455
    invoke-direct {p0, p1, p2}, Lapp/avenue/drive/DashboardActivity;->size(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    int-to-float p2, p3

    .line 1456
    invoke-direct {p0, p2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    int-to-float p2, p4

    .line 1457
    invoke-direct {p0, p2}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object p1
.end method

.method private startLocation()V
    .locals 10

    .line 1322
    iget-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->tracking:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->visible:Z

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->hasLocation()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->locationOn()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1323
    :cond_0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->locations:Landroid/location/LocationManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    .line 1324
    const-string v2, "passive"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 1326
    :cond_1
    :try_start_0
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->locations:Landroid/location/LocationManager;

    invoke-virtual {v2, v4}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 1327
    invoke-virtual {p0, v2}, Lapp/avenue/drive/DashboardActivity;->onLocationChanged(Landroid/location/Location;)V

    .line 1328
    :cond_2
    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity;->locations:Landroid/location/LocationManager;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v9

    const-wide/16 v5, 0x3e8

    const/high16 v7, 0x40400000    # 3.0f

    move-object v8, p0

    invoke-virtual/range {v3 .. v9}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    .line 1329
    iput-boolean v1, p0, Lapp/avenue/drive/DashboardActivity;->tracking:Z
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method private stopLocation()V
    .locals 1

    .line 1337
    iget-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->tracking:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->locations:Landroid/location/LocationManager;

    invoke-virtual {v0, p0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    :cond_0
    const/4 v0, 0x0

    .line 1338
    iput-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->tracking:Z

    return-void
.end method

.method private suggested(Ljava/lang/String;I)Lapp/avenue/drive/DashboardActivity$AppEntry;
    .locals 4

    add-int/lit8 p2, p2, 0x1

    .line 1009
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->apps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/avenue/drive/DashboardActivity$AppEntry;

    .line 1010
    invoke-direct {p0, v2, p1}, Lapp/avenue/drive/DashboardActivity;->suggestionRank(Lapp/avenue/drive/DashboardActivity$AppEntry;Ljava/lang/String;)I

    move-result v3

    if-ge v3, p2, :cond_0

    move-object v1, v2

    move p2, v3

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method private suggestionRank(Lapp/avenue/drive/DashboardActivity$AppEntry;Ljava/lang/String;)I
    .locals 8

    .line 972
    iget-object v0, p1, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 973
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x2

    const-string v3, "navigation"

    const/4 v4, 0x1

    const-string v5, "radio"

    const/4 v6, 0x0

    const/4 v7, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    move v7, v2

    goto :goto_0

    :sswitch_1
    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    move v7, v4

    goto :goto_0

    :sswitch_2
    const-string v1, "music"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    move v7, v6

    :goto_0
    packed-switch v7, :pswitch_data_0

    goto/16 :goto_2

    .line 975
    :pswitch_0
    invoke-virtual {p1}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object p2

    const-string v1, "app.vela"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    const-string p2, "vela"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    const-string p2, "vela maps"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_1

    .line 976
    :cond_3
    const-string p2, "app.vela.trinitytest"

    invoke-virtual {p1}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    iget-boolean p1, p1, Lapp/avenue/drive/DashboardActivity$AppEntry;->geo:Z

    if-nez p1, :cond_4

    const-string p1, "map"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7

    :cond_4
    return v4

    :cond_5
    :goto_1
    return v6

    .line 983
    :pswitch_1
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "fm"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "fm "

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    :cond_6
    return v6

    .line 979
    :pswitch_2
    const-string p2, "com.google.android.apps.youtube.music"

    invoke-virtual {p1}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    const-string p2, "tv.plex.labs.plexamp"

    .line 980
    invoke-virtual {p1}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_3

    :cond_7
    :goto_2
    return v2

    :cond_8
    :goto_3
    return v6

    nop

    :sswitch_data_0
    .sparse-switch
        0x636ee25 -> :sswitch_2
        0x67413fb -> :sswitch_1
        0x6f060a14 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static supports(Landroid/media/session/PlaybackState;J)Z
    .locals 2

    if-eqz p0, :cond_0

    .line 1270
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v0

    and-long p0, v0, p1

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private toggleMap()V
    .locals 1

    .line 545
    iget-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->expanded:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->expanded:Z

    .line 546
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->resizePanels()V

    .line 547
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->resizeWebMap()V

    return-void
.end method

.method private transport(Ljava/lang/String;)V
    .locals 4
    const-string v0, "play"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :drive_skip
    const/4 v0, 0x4
    invoke-static {p0, v0}, Lapp/avenue/drive/Drive;->event(Landroid/app/Activity;I)V
    :drive_skip

    .line 1274
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    invoke-virtual {v0}, Lapp/avenue/drive/PlayerConnection;->current()Landroid/media/session/MediaController;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1276
    const-string v0, "play"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lapp/avenue/drive/DashboardActivity;->radioOpened:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    invoke-virtual {p1}, Lapp/avenue/drive/PlayerConnection;->hasAccess()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->resumeMusic()V

    :cond_0
    return-void

    .line 1279
    :cond_1
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v1

    .line 1280
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    .line 1281
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v2, "previous"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "next"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 1289
    invoke-static {v1}, Lapp/avenue/drive/PlayerConnection;->isPlaying(Landroid/media/session/PlaybackState;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-wide/16 v2, 0x202

    .line 1290
    invoke-static {v1, v2, v3}, Lapp/avenue/drive/DashboardActivity;->supports(Landroid/media/session/PlaybackState;J)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_0

    :cond_2
    const-wide/16 v2, 0x204

    .line 1291
    invoke-static {v1, v2, v3}, Lapp/avenue/drive/DashboardActivity;->supports(Landroid/media/session/PlaybackState;J)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->play()V

    goto :goto_0

    :cond_3
    const-wide/16 v2, 0x20

    .line 1286
    invoke-static {v1, v2, v3}, Lapp/avenue/drive/DashboardActivity;->supports(Landroid/media/session/PlaybackState;J)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    goto :goto_0

    :cond_4
    const-wide/16 v2, 0x10

    .line 1283
    invoke-static {v1, v2, v3}, Lapp/avenue/drive/DashboardActivity;->supports(Landroid/media/session/PlaybackState;J)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    :cond_5
    :goto_0
    return-void
.end method

.method private updateArt(Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/media/MediaDescription;Lapp/avenue/drive/DashboardActivity$AppEntry;Z)V
    .locals 5

    .line 1204
    const-string v0, ""

    if-nez p2, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    const-string v1, "android.media.metadata.MEDIA_ID"

    invoke-virtual {p2, v1}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    const/4 v2, 0x0

    if-nez p3, :cond_1

    move-object v3, v2

    goto :goto_1

    .line 1205
    :cond_1
    invoke-virtual {p3}, Landroid/media/MediaDescription;->getIconUri()Landroid/net/Uri;

    move-result-object v3

    :goto_1
    if-nez p3, :cond_2

    goto :goto_2

    .line 1206
    :cond_2
    invoke-virtual {p3}, Landroid/media/MediaDescription;->getIconBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    :goto_2
    if-nez v3, :cond_3

    if-eqz p2, :cond_3

    .line 1208
    const-string p3, "android.media.metadata.ALBUM_ART_URI"

    invoke-virtual {p2, p3}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 1209
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 1211
    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget p3, p0, Lapp/avenue/drive/DashboardActivity;->appGeneration:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "|"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p4, :cond_4

    goto :goto_3

    :cond_4
    iget-object v0, p4, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    :goto_3
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->track:Landroid/widget/TextView;

    .line 1212
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->artist:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x1

    const/4 p3, 0x0

    if-eqz v2, :cond_5

    move v0, p1

    goto :goto_4

    :cond_5
    move v0, p3

    :goto_4
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1213
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->artworkKey:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    return-void

    .line 1214
    :cond_6
    iput-object p2, p0, Lapp/avenue/drive/DashboardActivity;->artworkKey:Ljava/lang/String;

    .line 1215
    iget p2, p0, Lapp/avenue/drive/DashboardActivity;->artworkRequest:I

    add-int/2addr p2, p1

    iput p2, p0, Lapp/avenue/drive/DashboardActivity;->artworkRequest:I

    .line 1216
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->placeholder:Landroid/widget/ImageView;

    new-instance v0, Lapp/avenue/drive/Glyph;

    if-eqz p5, :cond_7

    const-string p5, "radio"

    goto :goto_5

    :cond_7
    const-string p5, "music"

    :goto_5
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v1, v1, Lapp/avenue/drive/Palette;->accent:I

    iget-boolean v4, p0, Lapp/avenue/drive/DashboardActivity;->compact:Z

    if-eqz v4, :cond_8

    const/high16 v4, 0x41f00000    # 30.0f

    goto :goto_6

    :cond_8
    const/high16 v4, 0x42180000    # 38.0f

    :goto_6
    invoke-direct {p0, v4}, Lapp/avenue/drive/DashboardActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, p5, v1, v4}, Lapp/avenue/drive/Glyph;-><init>(Ljava/lang/String;II)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz p4, :cond_9

    .line 1219
    :try_start_0
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->placeholder:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p5

    iget-object p4, p4, Lapp/avenue/drive/DashboardActivity$AppEntry;->component:Landroid/content/ComponentName;

    invoke-virtual {p5, p4}, Landroid/content/pm/PackageManager;->getActivityIcon(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-virtual {p1, p4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1222
    :catch_0
    :cond_9
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->artwork:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1223
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->placeholder:Landroid/widget/ImageView;

    if-nez v2, :cond_a

    goto :goto_7

    :cond_a
    const/4 p3, 0x4

    :goto_7
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    if-nez v2, :cond_d

    if-nez v3, :cond_b

    goto :goto_8

    .line 1225
    :cond_b
    invoke-virtual {v3}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p1

    .line 1226
    const-string p3, "content"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_c

    const-string p3, "android.resource"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    return-void

    .line 1228
    :cond_c
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->artworkWorker:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda20;

    invoke-direct {p3, p0, v3, p2}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda20;-><init>(Lapp/avenue/drive/DashboardActivity;Landroid/net/Uri;I)V

    invoke-interface {p1, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_d
    :goto_8
    return-void
.end method

.method private updateLocation()V
    .locals 8

    .line 1369
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->hasLocation()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 1370
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->locationOn()Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    .line 1371
    :goto_0
    iget-object v4, p0, Lapp/avenue/drive/DashboardActivity;->fix:Landroid/location/Location;

    if-eqz v4, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v4

    iget-object v6, p0, Lapp/avenue/drive/DashboardActivity;->fix:Landroid/location/Location;

    invoke-virtual {v6}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide v6, 0x6fc23ac00L

    cmp-long v4, v4, v6

    if-lez v4, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    if-nez v0, :cond_2

    .line 1373
    const-string v0, "Enable location"

    goto :goto_2

    :cond_2
    if-nez v3, :cond_3

    .line 1374
    const-string v0, "Location off"

    goto :goto_2

    .line 1375
    :cond_3
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->fix:Landroid/location/Location;

    if-nez v0, :cond_4

    const-string v0, "Finding location"

    goto :goto_2

    :cond_4
    if-eqz v1, :cond_5

    .line 1376
    const-string v0, "Last known position"

    goto :goto_2

    .line 1377
    :cond_5
    const-string v2, "gps"

    invoke-virtual {v0}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "GPS live"

    goto :goto_2

    :cond_6
    const-string v0, "Location on"

    .line 1378
    :goto_2
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->locationChip:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1379
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->locationChip:Landroid/widget/TextView;

    iget-boolean v4, p0, Lapp/avenue/drive/DashboardActivity;->wide:Z

    if-eqz v4, :cond_7

    iget-boolean v4, p0, Lapp/avenue/drive/DashboardActivity;->expanded:Z

    if-nez v4, :cond_7

    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->screenWidthDp:I

    const/16 v5, 0x21c

    if-ge v4, v5, :cond_7

    const-string v0, ""

    :cond_7
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v3, :cond_9

    .line 1380
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->fix:Landroid/location/Location;

    if-nez v0, :cond_8

    goto :goto_3

    :cond_8
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->fix:Landroid/location/Location;

    .line 1381
    invoke-virtual {v2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity;->fix:Landroid/location/Location;

    invoke-virtual {v3}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v2, v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 1380
    const-string v2, "update(%.6f,%.6f,%b)"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_9
    :goto_3
    const-string v0, "clear()"

    .line 1382
    :goto_4
    iget-boolean v1, p0, Lapp/avenue/drive/DashboardActivity;->mapReady:Z

    if-eqz v1, :cond_a

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->lastMapUpdate:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 1383
    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->lastMapUpdate:Ljava/lang/String;

    .line 1384
    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->mapCommand(Ljava/lang/String;)V

    :cond_a
    return-void
.end method

.method private updateNavigationButton()V
    .locals 4

    .line 568
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->navigationApp()Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    .line 569
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->navigation:Landroid/widget/ImageButton;

    if-nez v0, :cond_0

    const-string v0, "Choose navigation app"

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Open "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateProgress()V
    .locals 9

    .line 1246
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    invoke-virtual {v0}, Lapp/avenue/drive/PlayerConnection;->current()Landroid/media/session/MediaController;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 1247
    :cond_0
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_3

    .line 1248
    iget-wide v1, p0, Lapp/avenue/drive/DashboardActivity;->duration:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_3

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v1

    cmp-long v1, v1, v3

    if-ltz v1, :cond_3

    iget-boolean v1, p0, Lapp/avenue/drive/DashboardActivity;->draggingSeek:Z

    if-eqz v1, :cond_1

    goto :goto_1

    .line 1249
    :cond_1
    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v1

    long-to-double v1, v1

    .line 1250
    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_2

    .line 1251
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v7

    sub-long/2addr v5, v7

    long-to-float v5, v5

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v0

    mul-float/2addr v5, v0

    float-to-double v5, v5

    add-double/2addr v1, v5

    .line 1253
    :cond_2
    iget-wide v5, p0, Lapp/avenue/drive/DashboardActivity;->duration:J

    double-to-long v0, v1

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v5, v6, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 1254
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->seek:Landroid/widget/SeekBar;

    const-wide v3, 0x408f400000000000L    # 1000.0

    long-to-double v5, v0

    mul-double/2addr v5, v3

    iget-wide v3, p0, Lapp/avenue/drive/DashboardActivity;->duration:J

    long-to-double v3, v3

    div-double/2addr v5, v3

    double-to-int v3, v5

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1255
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->elapsed:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lapp/avenue/drive/DashboardActivity;->formatDuration(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1256
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->total:Landroid/widget/TextView;

    iget-wide v1, p0, Lapp/avenue/drive/DashboardActivity;->duration:J

    invoke-static {v1, v2}, Lapp/avenue/drive/DashboardActivity;->formatDuration(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private updateTransport(Landroid/widget/ImageButton;Z)V
    .locals 0

    .line 1265
    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setEnabled(Z)V

    if-eqz p2, :cond_0

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const p2, 0x3ec28f5c    # 0.38f

    .line 1266
    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setAlpha(F)V

    return-void
.end method

.method private watchDirections()V
    .locals 4

    .line 381
    iget-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->visible:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    const-string v3, "map_directions"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->navigationApp()Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    .line 382
    :cond_1
    invoke-virtual {v0}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v2

    :goto_1
    new-instance v3, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda18;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    invoke-static {v2, v3}, Lapp/avenue/drive/MediaAccess;->observeNavigation(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 383
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->route:Lapp/avenue/drive/ActiveRoute;

    if-eqz v0, :cond_2

    const-string v3, "app.vela.trinitytest"

    invoke-virtual {v0}, Lapp/avenue/drive/DashboardActivity$AppEntry;->packageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    invoke-virtual {v2, v1}, Lapp/avenue/drive/ActiveRoute;->watch(Z)V

    return-void
.end method

.method private watchSearch(Landroid/widget/EditText;Ljava/lang/Runnable;)V
    .locals 1

    .line 857
    new-instance v0, Lapp/avenue/drive/DashboardActivity$6;

    invoke-direct {v0, p0, p2}, Lapp/avenue/drive/DashboardActivity$6;-><init>(Lapp/avenue/drive/DashboardActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$buildDirectionsBanner$4$app-avenue-drive-DashboardActivity(Landroid/view/View;)V
    .locals 0

    .line 335
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->openNavigation()V

    return-void
.end method

.method synthetic lambda$buildMap$1$app-avenue-drive-DashboardActivity(Landroid/view/View;)Z
    .locals 0

    .line 310
    const-string p1, "navigation"

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->choose(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildMap$2$app-avenue-drive-DashboardActivity()V
    .locals 1

    .line 317
    const-string v0, "zoom(1)"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->mapCommand(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildMap$3$app-avenue-drive-DashboardActivity()V
    .locals 1

    .line 318
    const-string v0, "zoom(-1)"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->mapCommand(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildMedia$10$app-avenue-drive-DashboardActivity()V
    .locals 1

    .line 508
    const-string v0, "play"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->transport(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildMedia$11$app-avenue-drive-DashboardActivity()V
    .locals 1

    .line 509
    const-string v0, "next"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->transport(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildMedia$7$app-avenue-drive-DashboardActivity(Landroid/view/View;)V
    .locals 0

    .line 438
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->openCurrentAudio()V

    return-void
.end method

.method synthetic lambda$buildMedia$8$app-avenue-drive-DashboardActivity()V
    .locals 1

    .line 473
    const-string v0, "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->openSystem(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildMedia$9$app-avenue-drive-DashboardActivity()V
    .locals 1

    .line 507
    const-string v0, "previous"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->transport(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$choose$24$app-avenue-drive-DashboardActivity(Ljava/lang/String;Lapp/avenue/drive/DashboardActivity$AppEntry;)I
    .locals 0

    .line 890
    invoke-direct {p0, p2, p1}, Lapp/avenue/drive/DashboardActivity;->suggestionRank(Lapp/avenue/drive/DashboardActivity$AppEntry;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method synthetic lambda$choose$26$app-avenue-drive-DashboardActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 925
    invoke-direct {p0, p1, p2}, Lapp/avenue/drive/DashboardActivity;->saveSlot(Ljava/lang/String;Lapp/avenue/drive/DashboardActivity$AppEntry;)V

    return-void
.end method

.method synthetic lambda$choose$27$app-avenue-drive-DashboardActivity(Ljava/util/List;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 929
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p4

    if-lt p6, p4, :cond_0

    return-void

    .line 930
    :cond_0
    invoke-interface {p1, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/avenue/drive/DashboardActivity$AppEntry;

    .line 931
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 932
    invoke-direct {p0, p3, p1}, Lapp/avenue/drive/DashboardActivity;->saveSlot(Ljava/lang/String;Lapp/avenue/drive/DashboardActivity$AppEntry;)V

    return-void
.end method

.method synthetic lambda$renderShortcuts$13$app-avenue-drive-DashboardActivity()V
    .locals 1

    .line 559
    const-string v0, "radio"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->choose(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$renderShortcuts$14$app-avenue-drive-DashboardActivity()V
    .locals 1

    .line 563
    const-string v0, "shortcut"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->openSlot(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$renderShortcuts$15$app-avenue-drive-DashboardActivity()V
    .locals 1

    .line 563
    const-string v0, "shortcut"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->choose(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$resizeWebMap$12$app-avenue-drive-DashboardActivity()V
    .locals 3

    .line 551
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    const-string v1, "window.dispatchEvent(new Event(\'resize\'))"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method synthetic lambda$resumeMusic$29$app-avenue-drive-DashboardActivity(Lapp/avenue/drive/DashboardActivity$AppEntry;Ljava/lang/Boolean;)V
    .locals 1

    .line 1051
    iget-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->visible:Z

    if-nez v0, :cond_0

    return-void

    .line 1052
    :cond_0
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->connectPlayer()V

    .line 1053
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_1

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->launch(Lapp/avenue/drive/DashboardActivity$AppEntry;)Z

    :cond_1
    return-void
.end method

.method synthetic lambda$showAppDrawer$22$app-avenue-drive-DashboardActivity(Lapp/avenue/drive/DashboardActivity$DrawerApps;Landroid/app/Dialog;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 792
    invoke-virtual {p1, p5}, Lapp/avenue/drive/DashboardActivity$DrawerApps;->getItem(I)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object p1

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->launch(Lapp/avenue/drive/DashboardActivity$AppEntry;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method synthetic lambda$showAppearance$18$app-avenue-drive-DashboardActivity([Lapp/avenue/drive/Palette;Lapp/avenue/drive/Palette;Ljava/util/Map;Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p4, 0x0

    .line 663
    aput-object p2, p1, p4

    .line 664
    invoke-direct {p0, p3, p2}, Lapp/avenue/drive/DashboardActivity;->highlightPalette(Ljava/util/Map;Lapp/avenue/drive/Palette;)V

    return-void
.end method

.method synthetic lambda$showAppearance$19$app-avenue-drive-DashboardActivity(Ljava/util/Map;[Lapp/avenue/drive/Palette;[Lapp/avenue/drive/Palette;Landroid/widget/TextView;I)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 678
    aget-object v1, p2, v0

    invoke-interface {p1, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 679
    invoke-static {p5}, Lapp/avenue/drive/Palette;->custom(I)Lapp/avenue/drive/Palette;

    move-result-object p5

    aput-object p5, p2, v0

    .line 680
    aput-object p5, p3, v0

    .line 681
    aget-object p2, p2, v0

    invoke-interface {p1, p2, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 682
    aget-object p2, p3, v0

    invoke-direct {p0, p1, p2}, Lapp/avenue/drive/DashboardActivity;->highlightPalette(Ljava/util/Map;Lapp/avenue/drive/Palette;)V

    return-void
.end method

.method synthetic lambda$showAppearance$20$app-avenue-drive-DashboardActivity([Lapp/avenue/drive/Palette;Ljava/util/Map;[Lapp/avenue/drive/Palette;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 8

    .line 677
    new-instance p5, Lapp/avenue/drive/ColourPicker;

    const/4 v0, 0x0

    aget-object v0, p1, v0

    iget v0, v0, Lapp/avenue/drive/Palette;->colour:I

    new-instance v7, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda19;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p2

    move-object v4, p1

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda19;-><init>(Lapp/avenue/drive/DashboardActivity;Ljava/util/Map;[Lapp/avenue/drive/Palette;[Lapp/avenue/drive/Palette;Landroid/widget/TextView;)V

    invoke-direct {p5, p0, v0, v7}, Lapp/avenue/drive/ColourPicker;-><init>(Landroid/content/Context;ILjava/util/function/IntConsumer;)V

    .line 683
    invoke-virtual {p5}, Lapp/avenue/drive/ColourPicker;->show()V

    return-void
.end method

.method synthetic lambda$showAppearance$21$app-avenue-drive-DashboardActivity([Lapp/avenue/drive/Palette;Landroid/widget/RadioGroup;Landroid/widget/RadioButton;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/4 p4, 0x0

    .line 706
    aget-object p1, p1, p4

    invoke-virtual {p2}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result p2

    invoke-virtual {p3}, Landroid/widget/RadioButton;->getId()I

    move-result p3

    if-ne p2, p3, :cond_0

    const/4 p4, 0x1

    :cond_0
    invoke-direct {p0, p1, p4}, Lapp/avenue/drive/DashboardActivity;->applyAppearance(Lapp/avenue/drive/Palette;Z)V

    return-void
.end method

.method synthetic lambda$showDirectionsSettings$5$app-avenue-drive-DashboardActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 365
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "map_directions"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 366
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->watchDirections()V

    .line 367
    invoke-static {}, Lapp/avenue/drive/MediaAccess;->isConnected()Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->openSystem(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showDirectionsSettings$6$app-avenue-drive-DashboardActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 371
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "map_directions"

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 372
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->watchDirections()V

    return-void
.end method

.method synthetic lambda$showSettings$17$app-avenue-drive-DashboardActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    packed-switch p2, :pswitch_data_0

    goto :goto_0

    .line 629
    :pswitch_0
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->setAsHome()V

    goto :goto_0

    .line 628
    :pswitch_1
    const-string p1, "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->openSystem(Ljava/lang/String;)V

    goto :goto_0

    .line 627
    :pswitch_2
    const-string p1, "shortcut"

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->choose(Ljava/lang/String;)V

    goto :goto_0

    .line 626
    :pswitch_3
    const-string p1, "radio"

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->choose(Ljava/lang/String;)V

    goto :goto_0

    .line 625
    :pswitch_4
    const-string p1, "music"

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->choose(Ljava/lang/String;)V

    goto :goto_0

    .line 624
    :pswitch_5
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->showDirectionsSettings()V

    goto :goto_0

    .line 623
    :pswitch_6
    const-string p1, "navigation"

    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity;->choose(Ljava/lang/String;)V

    goto :goto_0

    .line 622
    :pswitch_7
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->showAppearance()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method synthetic lambda$updateArt$30$app-avenue-drive-DashboardActivity(ILandroid/graphics/Bitmap;)V
    .locals 1

    .line 1234
    iget v0, p0, Lapp/avenue/drive/DashboardActivity;->artworkRequest:I

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1235
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->artwork:Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1236
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity;->placeholder:Landroid/widget/ImageView;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$updateArt$31$app-avenue-drive-DashboardActivity(Landroid/net/Uri;I)V
    .locals 3

    .line 1229
    :try_start_0
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1230
    :try_start_1
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x2

    .line 1231
    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v1, 0x0

    .line 1232
    invoke-static {p1, v1, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1233
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->handler:Landroid/os/Handler;

    new-instance v2, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda40;

    invoke-direct {v2, p0, p2, v0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda40;-><init>(Lapp/avenue/drive/DashboardActivity;ILandroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    if-eqz p1, :cond_2

    .line 1239
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception p2

    if-eqz p1, :cond_1

    .line 1229
    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p2
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_2
    :goto_1
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 234
    iget-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->expanded:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->toggleMap()V

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 163
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 164
    const-string v0, "dashboard"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lapp/avenue/drive/DashboardActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    .line 165
    const-string v2, "palette"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    sget-object v3, Lapp/avenue/drive/Palette;->MINT:Lapp/avenue/drive/Palette;

    iget v3, v3, Lapp/avenue/drive/Palette;->colour:I

    .line 166
    const-string v4, "custom_colour"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 165
    invoke-static {v0, v2}, Lapp/avenue/drive/Palette;->fromPreference(Ljava/lang/String;I)Lapp/avenue/drive/Palette;

    move-result-object v0

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    .line 167
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->preferences:Landroid/content/SharedPreferences;

    const-string v2, "audio_on_left"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->audioOnLeft:Z

    .line 168
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->palette:Lapp/avenue/drive/Palette;

    iget v2, v2, Lapp/avenue/drive/Palette;->base:I

    invoke-virtual {v0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 169
    const-class v0, Landroid/location/LocationManager;

    invoke-virtual {p0, v0}, Lapp/avenue/drive/DashboardActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->locations:Landroid/location/LocationManager;

    .line 170
    const-class v0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v0}, Lapp/avenue/drive/DashboardActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->connectivity:Landroid/net/ConnectivityManager;

    .line 171
    new-instance v0, Lapp/avenue/drive/PlayerConnection;

    new-instance v2, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda7;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    invoke-direct {v0, p0, v2}, Lapp/avenue/drive/PlayerConnection;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    .line 172
    new-instance v0, Lapp/avenue/drive/PlaybackResume;

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->handler:Landroid/os/Handler;

    invoke-direct {v0, p0, v2}, Lapp/avenue/drive/PlaybackResume;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->playbackResume:Lapp/avenue/drive/PlaybackResume;

    .line 173
    new-instance v0, Lapp/avenue/drive/ActiveRoute;

    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity;->handler:Landroid/os/Handler;

    new-instance v4, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda8;

    invoke-direct {v4, p0}, Lapp/avenue/drive/DashboardActivity$$ExternalSyntheticLambda8;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    invoke-direct {v0, v2, v3, v4}, Lapp/avenue/drive/ActiveRoute;-><init>(Landroid/content/ContentResolver;Landroid/os/Handler;Ljava/util/function/Consumer;)V

    iput-object v0, p0, Lapp/avenue/drive/DashboardActivity;->route:Lapp/avenue/drive/ActiveRoute;

    .line 174
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    const/16 v2, 0x294

    const/4 v3, 0x1

    if-ge v0, v2, :cond_1

    .line 175
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v3

    :goto_1
    iput-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->wide:Z

    .line 176
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v2, 0x1f9

    if-ge v0, v2, :cond_2

    move v0, v3

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    iput-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->compact:Z

    if-eqz p1, :cond_3

    .line 177
    const-string v0, "expanded"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v3

    goto :goto_3

    :cond_3
    move v0, v1

    :goto_3
    iput-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->expanded:Z

    if-eqz p1, :cond_4

    .line 178
    const-string v0, "radioOpened"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    move v1, v3

    :cond_4
    iput-boolean v1, p0, Lapp/avenue/drive/DashboardActivity;->radioOpened:Z

    .line 179
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->loadApps()V

    .line 180
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->buildDashboard()V

    .line 181
    new-instance p1, Landroid/content/IntentFilter;

    const-string v0, "app.avenue.trinityv2.MEDIA_ACCESS_CHANGED"

    invoke-direct {p1, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 182
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_5

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->accessChanged:Landroid/content/BroadcastReceiver;

    const/4 v1, 0x4

    invoke-virtual {p0, v0, p1, v1}, Lapp/avenue/drive/DashboardActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_4

    .line 183
    :cond_5
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->accessChanged:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0, p1}, Lapp/avenue/drive/DashboardActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_4
    return-void
.end method

.method protected onDestroy()V
    .locals 2
    const/4 v0, 0x3
    invoke-static {p0, v0}, Lapp/avenue/drive/Drive;->event(Landroid/app/Activity;I)V

    .line 219
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->accessChanged:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lapp/avenue/drive/DashboardActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 220
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->artworkWorker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 221
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->route:Lapp/avenue/drive/ActiveRoute;

    invoke-virtual {v0}, Lapp/avenue/drive/ActiveRoute;->close()V

    .line 222
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->mapPanel:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 223
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 224
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onLocationChanged(Landroid/location/Location;)V
    .locals 6

    .line 1350
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    .line 1352
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->fix:Landroid/location/Location;

    if-eqz v2, :cond_1

    .line 1353
    invoke-virtual {p1}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v2

    iget-object v4, p0, Lapp/avenue/drive/DashboardActivity;->fix:Landroid/location/Location;

    invoke-virtual {v4}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 1354
    iget-object v4, p0, Lapp/avenue/drive/DashboardActivity;->fix:Landroid/location/Location;

    invoke-virtual {v4}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v4

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_0

    const-wide v2, 0x2cb417800L

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    .line 1355
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->fix:Landroid/location/Location;

    invoke-virtual {v0}, Landroid/location/Location;->hasAccuracy()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/location/Location;->hasAccuracy()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1356
    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v0

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->fix:Landroid/location/Location;

    invoke-virtual {v1}, Landroid/location/Location;->getAccuracy()F

    move-result v1

    const/high16 v2, 0x42b40000    # 90.0f

    add-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    :cond_0
    return-void

    .line 1358
    :cond_1
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity;->fix:Landroid/location/Location;

    .line 1359
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->updateLocation()V

    return-void
.end method

.method protected onPause()V
    .locals 4
    const/4 v0, 0x2
    invoke-static {p0, v0}, Lapp/avenue/drive/Drive;->event(Landroid/app/Activity;I)V

    const/4 v0, 0x0

    .line 202
    iput-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->visible:Z

    .line 203
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 204
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->playbackResume:Lapp/avenue/drive/PlaybackResume;

    invoke-virtual {v1}, Lapp/avenue/drive/PlaybackResume;->cancel()V

    .line 205
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->player:Lapp/avenue/drive/PlayerConnection;

    invoke-virtual {v1}, Lapp/avenue/drive/PlayerConnection;->stop()V

    .line 206
    invoke-static {}, Lapp/avenue/drive/MediaAccess;->stopObservingNavigation()V

    .line 207
    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->route:Lapp/avenue/drive/ActiveRoute;

    invoke-virtual {v1, v0}, Lapp/avenue/drive/ActiveRoute;->watch(Z)V

    const/4 v1, 0x0

    .line 208
    invoke-direct {p0, v1}, Lapp/avenue/drive/DashboardActivity;->renderDirections(Lapp/avenue/drive/NavigationCue;)V

    .line 209
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->stopLocation()V

    .line 210
    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity;->connectivity:Landroid/net/ConnectivityManager;

    if-eqz v2, :cond_0

    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity;->mapConnectivity:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v2, v3}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 211
    :cond_0
    iput-object v1, p0, Lapp/avenue/drive/DashboardActivity;->mapNetwork:Landroid/net/Network;

    .line 212
    iput-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->mapNetworkValidated:Z

    .line 213
    const-string v0, "setVisible(false)"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->mapCommand(Ljava/lang/String;)V

    .line 214
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    .line 215
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 0

    .line 1363
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->updateLocation()V

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 0

    .line 1362
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->updateLocation()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 1342
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x18

    if-ne p1, p2, :cond_0

    .line 1344
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->startLocation()V

    .line 1345
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->updateLocation()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 187
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    .line 188
    iput-boolean v0, p0, Lapp/avenue/drive/DashboardActivity;->visible:Z

    .line 189
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->loadApps()V

    .line 190
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->renderShortcuts()V

    .line 191
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->updateNavigationButton()V

    .line 192
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->webMap:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V

    .line 193
    const-string v0, "setVisible(true)"

    invoke-direct {p0, v0}, Lapp/avenue/drive/DashboardActivity;->mapCommand(Ljava/lang/String;)V

    .line 194
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->connectivity:Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->mapConnectivity:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 195
    :cond_0
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->connectPlayer()V

    .line 196
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->watchDirections()V

    .line 197
    invoke-direct {p0}, Lapp/avenue/drive/DashboardActivity;->startLocation()V
    const/4 v0, 0x1
    invoke-static {p0, v0}, Lapp/avenue/drive/Drive;->event(Landroid/app/Activity;I)V

    .line 198
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 228
    const-string v0, "expanded"

    iget-boolean v1, p0, Lapp/avenue/drive/DashboardActivity;->expanded:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 229
    const-string v0, "radioOpened"

    iget-boolean v1, p0, Lapp/avenue/drive/DashboardActivity;->radioOpened:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 230
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method
