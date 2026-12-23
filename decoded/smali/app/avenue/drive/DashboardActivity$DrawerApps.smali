.class final Lapp/avenue/drive/DashboardActivity$DrawerApps;
.super Landroid/widget/BaseAdapter;
.source "DashboardActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/avenue/drive/DashboardActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DrawerApps"
.end annotation


# instance fields
.field private final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/avenue/drive/DashboardActivity$AppEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final icons:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Landroid/content/ComponentName;",
            "Landroid/graphics/drawable/Drawable$ConstantState;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lapp/avenue/drive/DashboardActivity;


# direct methods
.method private constructor <init>(Lapp/avenue/drive/DashboardActivity;)V
    .locals 1

    .line 806
    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 807
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->entries:Ljava/util/List;

    .line 808
    new-instance p1, Landroid/util/LruCache;

    const/16 v0, 0x48

    invoke-direct {p1, v0}, Landroid/util/LruCache;-><init>(I)V

    iput-object p1, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->icons:Landroid/util/LruCache;

    return-void
.end method

.method synthetic constructor <init>(Lapp/avenue/drive/DashboardActivity;Lapp/avenue/drive/DashboardActivity$1;)V
    .locals 0

    .line 806
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity$DrawerApps;-><init>(Lapp/avenue/drive/DashboardActivity;)V

    return-void
.end method

.method private appIcon(Lapp/avenue/drive/DashboardActivity$AppEntry;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 844
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->icons:Landroid/util/LruCache;

    iget-object v1, p1, Lapp/avenue/drive/DashboardActivity$AppEntry;->component:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable$ConstantState;

    if-eqz v0, :cond_0

    .line 845
    iget-object p1, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-virtual {p1}, Lapp/avenue/drive/DashboardActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 847
    :cond_0
    :try_start_0
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-virtual {v0}, Lapp/avenue/drive/DashboardActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p1, Lapp/avenue/drive/DashboardActivity$AppEntry;->component:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getActivityIcon(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 848
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->icons:Landroid/util/LruCache;

    iget-object p1, p1, Lapp/avenue/drive/DashboardActivity$AppEntry;->component:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 849
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 851
    :catch_0
    new-instance p1, Lapp/avenue/drive/Glyph;

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$2500(Lapp/avenue/drive/DashboardActivity;)Lapp/avenue/drive/Palette;

    move-result-object v0

    iget v0, v0, Lapp/avenue/drive/Palette;->accent:I

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    const/high16 v2, 0x42180000    # 38.0f

    invoke-static {v1, v2}, Lapp/avenue/drive/DashboardActivity;->access$1400(Lapp/avenue/drive/DashboardActivity;F)I

    move-result v1

    const-string v2, "apps"

    invoke-direct {p1, v2, v0, v1}, Lapp/avenue/drive/Glyph;-><init>(Ljava/lang/String;II)V

    return-object p1
.end method


# virtual methods
.method filter(Ljava/lang/String;)V
    .locals 3

    .line 811
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 812
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 813
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$2200(Lapp/avenue/drive/DashboardActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/avenue/drive/DashboardActivity$AppEntry;

    .line 814
    invoke-virtual {v1, p1}, Lapp/avenue/drive/DashboardActivity$AppEntry;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->entries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 816
    :cond_1
    invoke-virtual {p0}, Lapp/avenue/drive/DashboardActivity$DrawerApps;->notifyDataSetChanged()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 819
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lapp/avenue/drive/DashboardActivity$AppEntry;
    .locals 1

    .line 820
    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->entries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/avenue/drive/DashboardActivity$AppEntry;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 806
    invoke-virtual {p0, p1}, Lapp/avenue/drive/DashboardActivity$DrawerApps;->getItem(I)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    .line 825
    instance-of p3, p2, Landroid/widget/TextView;

    if-eqz p3, :cond_0

    .line 826
    check-cast p2, Landroid/widget/TextView;

    goto :goto_1

    .line 828
    :cond_0
    iget-object p2, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    const p3, -0xc080a

    const/4 v0, 0x1

    const-string v1, ""

    const/16 v2, 0xd

    invoke-static {p2, v1, v2, p3, v0}, Lapp/avenue/drive/DashboardActivity;->access$2300(Lapp/avenue/drive/DashboardActivity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 829
    new-instance p3, Landroid/widget/AbsListView$LayoutParams;

    iget-object v0, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v0}, Lapp/avenue/drive/DashboardActivity;->access$2400(Lapp/avenue/drive/DashboardActivity;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/high16 v1, 0x42b60000    # 91.0f

    goto :goto_0

    :cond_1
    const/high16 v1, 0x42cc0000    # 102.0f

    :goto_0
    invoke-static {v0, v1}, Lapp/avenue/drive/DashboardActivity;->access$1400(Lapp/avenue/drive/DashboardActivity;F)I

    move-result v0

    const/4 v1, -0x1

    invoke-direct {p3, v1, v0}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p3, 0x11

    .line 830
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 831
    iget-object p3, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p3, v0}, Lapp/avenue/drive/DashboardActivity;->access$1400(Lapp/avenue/drive/DashboardActivity;F)I

    move-result p3

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {v1, v2}, Lapp/avenue/drive/DashboardActivity;->access$1400(Lapp/avenue/drive/DashboardActivity;F)I

    move-result v1

    iget-object v2, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v2, v0}, Lapp/avenue/drive/DashboardActivity;->access$1400(Lapp/avenue/drive/DashboardActivity;F)I

    move-result v2

    iget-object v3, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-static {v3, v4}, Lapp/avenue/drive/DashboardActivity;->access$1400(Lapp/avenue/drive/DashboardActivity;F)I

    move-result v3

    invoke-virtual {p2, p3, v1, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 832
    iget-object p3, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {p3, v0}, Lapp/avenue/drive/DashboardActivity;->access$1400(Lapp/avenue/drive/DashboardActivity;F)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 833
    iget-object p3, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {p3}, Lapp/avenue/drive/DashboardActivity;->access$2500(Lapp/avenue/drive/DashboardActivity;)Lapp/avenue/drive/Palette;

    move-result-object v0

    iget v0, v0, Lapp/avenue/drive/Palette;->card:I

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v1}, Lapp/avenue/drive/DashboardActivity;->access$2500(Lapp/avenue/drive/DashboardActivity;)Lapp/avenue/drive/Palette;

    move-result-object v1

    iget v1, v1, Lapp/avenue/drive/Palette;->edge:I

    const/16 v2, 0x10

    invoke-static {p3, v0, v2, v1}, Lapp/avenue/drive/DashboardActivity;->access$2600(Lapp/avenue/drive/DashboardActivity;III)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 835
    :goto_1
    invoke-virtual {p0, p1}, Lapp/avenue/drive/DashboardActivity$DrawerApps;->getItem(I)Lapp/avenue/drive/DashboardActivity$AppEntry;

    move-result-object p1

    .line 836
    iget-object p3, p1, Lapp/avenue/drive/DashboardActivity$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 837
    invoke-direct {p0, p1}, Lapp/avenue/drive/DashboardActivity$DrawerApps;->appIcon(Lapp/avenue/drive/DashboardActivity$AppEntry;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 838
    iget-object p3, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    const/high16 v0, 0x42180000    # 38.0f

    invoke-static {p3, v0}, Lapp/avenue/drive/DashboardActivity;->access$1400(Lapp/avenue/drive/DashboardActivity;F)I

    move-result p3

    iget-object v1, p0, Lapp/avenue/drive/DashboardActivity$DrawerApps;->this$0:Lapp/avenue/drive/DashboardActivity;

    invoke-static {v1, v0}, Lapp/avenue/drive/DashboardActivity;->access$1400(Lapp/avenue/drive/DashboardActivity;F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, p3, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 p3, 0x0

    .line 839
    invoke-virtual {p2, p3, p1, p3, p3}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object p2
.end method
