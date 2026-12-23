package app.avenue.drive;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.PendingIntent;
import android.app.role.RoleManager;
import android.content.ActivityNotFoundException;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.Icon;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.media.MediaDescription;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.PlaybackState;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.format.DateFormat;
import android.util.LruCache;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.AbsListView;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.GridView;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import app.avenue.drive.DashboardActivity;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.IntConsumer;

/* loaded from: classes.dex */
public final class DashboardActivity extends Activity implements LocationListener {
    private static final int AMBER = -9562;
    private static final String CUSTOM_COLOUR = "custom_colour";
    private static final int DIM = -5588033;
    private static final Uri GEO = Uri.parse("geo:0,0");
    private static final int INK = -788490;
    private static final String LAST_MUSIC_APP = "last_music_app";
    private static final String LAST_MUSIC_ARTIST = "last_music_artist";
    private static final String LAST_MUSIC_TITLE = "last_music_title";
    private static final int LOCATION_PERMISSION = 24;
    private static final String MAP_DIRECTIONS = "map_directions";
    private static final String MAP_HOST = "avenue.local";
    private static final String MUSIC = "music";
    private static final String NAV = "navigation";
    private static final String QUICK = "shortcut";
    private static final String RADIO = "radio";
    private int appGeneration;
    private TextView artist;
    private ImageView artwork;
    private String artworkKey;
    private int artworkRequest;
    private boolean audioOnLeft;
    private TextView clock;
    private boolean compact;
    private ConnectivityManager connectivity;
    private LinearLayout directionsBanner;
    private ImageView directionsIcon;
    private boolean draggingSeek;
    private long duration;
    private TextView elapsed;
    private ImageButton expand;
    private boolean expanded;
    private Location fix;
    private TextView locationChip;
    private LocationManager locations;
    private TextView maneuverDetail;
    private TextView maneuverText;
    private Network mapNetwork;
    private boolean mapNetworkValidated;
    private FrameLayout mapPanel;
    private boolean mapReady;
    private LinearLayout media;
    private int mediaPoll;
    private TextView mediaSource;
    private ImageButton navigation;
    private ImageButton next;
    private Palette palette;
    private LinearLayout panels;
    private ImageView placeholder;
    private ImageButton play;
    private PlaybackResume playbackResume;
    private PlayerConnection player;
    private TextView playerAction;
    private SharedPreferences preferences;
    private ImageButton previous;
    private boolean radioOpened;
    private ActiveRoute route;
    private SeekBar seek;
    private LinearLayout shortcuts;
    private TextView total;
    private TextView track;
    private boolean tracking;
    private boolean visible;
    private WebView webMap;
    private boolean wide;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final ExecutorService artworkWorker = Executors.newSingleThreadExecutor();
    private String routeLine = "[]";
    private final List<AppEntry> apps = new ArrayList();
    private final ConnectivityManager.NetworkCallback mapConnectivity = new AnonymousClass1();
    private final BroadcastReceiver accessChanged = new BroadcastReceiver() { // from class: app.avenue.drive.DashboardActivity.2
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            DashboardActivity.this.connectPlayer();
        }
    };
    private final Runnable tick = new Runnable() { // from class: app.avenue.drive.DashboardActivity.3
        @Override // java.lang.Runnable
        public void run() {
            DashboardActivity.this.clock.setText(DateFormat.getTimeFormat(DashboardActivity.this).format(new Date()));
            DashboardActivity.this.updateLocation();
            DashboardActivity.this.route.poll();
            if (DashboardActivity.access$904(DashboardActivity.this) % 4 == 0 && DashboardActivity.this.player.hasAccess()) {
                DashboardActivity.this.player.refresh();
            }
            DashboardActivity.this.updateProgress();
            DashboardActivity.this.handler.postDelayed(this, 1000L);
        }
    };
    private String lastMapUpdate = "";

    @Override // android.location.LocationListener
    public void onStatusChanged(String str, int i, Bundle bundle) {
    }

    static /* synthetic */ int access$904(DashboardActivity dashboardActivity) {
        int i = dashboardActivity.mediaPoll + 1;
        dashboardActivity.mediaPoll = i;
        return i;
    }

    /* renamed from: app.avenue.drive.DashboardActivity$1, reason: invalid class name */
    class AnonymousClass1 extends ConnectivityManager.NetworkCallback {
        AnonymousClass1() {
        }

        @Override // android.net.ConnectivityManager.NetworkCallback
        public void onCapabilitiesChanged(final Network network, NetworkCapabilities networkCapabilities) {
            final boolean zHasCapability = networkCapabilities.hasCapability(16);
            DashboardActivity.this.handler.post(new Runnable() { // from class: app.avenue.drive.DashboardActivity$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m34xc3711eb0(network, zHasCapability);
                }
            });
        }

        /* renamed from: lambda$onCapabilitiesChanged$0$app-avenue-drive-DashboardActivity$1, reason: not valid java name */
        /* synthetic */ void m34xc3711eb0(Network network, boolean z) {
            if (DashboardActivity.this.visible) {
                boolean z2 = !network.equals(DashboardActivity.this.mapNetwork) || (z && !DashboardActivity.this.mapNetworkValidated);
                DashboardActivity.this.mapNetwork = network;
                DashboardActivity.this.mapNetworkValidated = z;
                if (z2) {
                    DashboardActivity.this.mapCommand("networkAvailable()");
                }
            }
        }
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        boolean z = false;
        SharedPreferences sharedPreferences = getSharedPreferences("dashboard", 0);
        this.preferences = sharedPreferences;
        this.palette = Palette.fromPreference(sharedPreferences.getString("palette", ""), this.preferences.getInt(CUSTOM_COLOUR, Palette.MINT.colour));
        this.audioOnLeft = this.preferences.getBoolean("audio_on_left", false);
        getWindow().setNavigationBarColor(this.palette.base);
        this.locations = (LocationManager) getSystemService(LocationManager.class);
        this.connectivity = (ConnectivityManager) getSystemService(ConnectivityManager.class);
        this.player = new PlayerConnection(this, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.renderPlayer();
            }
        });
        this.playbackResume = new PlaybackResume(this, this.handler);
        this.route = new ActiveRoute(getContentResolver(), this.handler, new Consumer() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda8
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.renderRoute((String) obj);
            }
        });
        this.wide = getResources().getConfiguration().screenWidthDp >= 660 || getResources().getConfiguration().orientation == 2;
        this.compact = getResources().getConfiguration().screenHeightDp < 505;
        this.expanded = bundle != null && bundle.getBoolean("expanded");
        if (bundle != null && bundle.getBoolean("radioOpened")) {
            z = true;
        }
        this.radioOpened = z;
        loadApps();
        buildDashboard();
        IntentFilter intentFilter = new IntentFilter(MediaAccess.CHANGED);
        if (Build.VERSION.SDK_INT >= 33) {
            registerReceiver(this.accessChanged, intentFilter, 4);
        } else {
            registerReceiver(this.accessChanged, intentFilter);
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        this.visible = true;
        loadApps();
        renderShortcuts();
        updateNavigationButton();
        this.webMap.onResume();
        mapCommand("setVisible(true)");
        ConnectivityManager connectivityManager = this.connectivity;
        if (connectivityManager != null) {
            connectivityManager.registerDefaultNetworkCallback(this.mapConnectivity);
        }
        connectPlayer();
        watchDirections();
        startLocation();
        this.handler.post(this.tick);
    }

    @Override // android.app.Activity
    protected void onPause() {
        this.visible = false;
        this.handler.removeCallbacks(this.tick);
        this.playbackResume.cancel();
        this.player.stop();
        MediaAccess.stopObservingNavigation();
        this.route.watch(false);
        renderDirections(null);
        stopLocation();
        ConnectivityManager connectivityManager = this.connectivity;
        if (connectivityManager != null) {
            connectivityManager.unregisterNetworkCallback(this.mapConnectivity);
        }
        this.mapNetwork = null;
        this.mapNetworkValidated = false;
        mapCommand("setVisible(false)");
        this.webMap.onPause();
        super.onPause();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        unregisterReceiver(this.accessChanged);
        this.artworkWorker.shutdownNow();
        this.route.close();
        this.mapPanel.removeView(this.webMap);
        this.webMap.destroy();
        super.onDestroy();
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        bundle.putBoolean("expanded", this.expanded);
        bundle.putBoolean("radioOpened", this.radioOpened);
        super.onSaveInstanceState(bundle);
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.expanded) {
            toggleMap();
        }
    }

    private void buildDashboard() {
        LinearLayout linearLayoutColumn = column();
        linearLayoutColumn.setBackgroundColor(this.palette.base);
        linearLayoutColumn.setPadding(dp(this.wide ? 14.0f : 10.0f), 0, dp(this.wide ? 14.0f : 10.0f), dp(5.0f));
        setContentView(linearLayoutColumn);
        LinearLayout linearLayoutRow = row();
        linearLayoutRow.setGravity(16);
        linearLayoutColumn.addView(linearLayoutRow, size(-1, this.compact ? 50 : 58));
        ImageView imageView = new ImageView(this);
        imageView.setImageResource(R.drawable.avenue);
        imageView.setBackground(shape(this.palette.card, 10, this.palette.edge));
        imageView.setClipToOutline(true);
        linearLayoutRow.addView(imageView, size(32, 32));
        TextView textViewLabel = label("Trinity Auto", 19, INK, true);
        textViewLabel.setPadding(dp(9.0f), 0, 0, 0);
        linearLayoutRow.addView(textViewLabel, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout linearLayoutRow2 = row();
        this.shortcuts = linearLayoutRow2;
        linearLayoutRow2.setGravity(16);
        linearLayoutRow.addView(this.shortcuts, size(-2, 48));
        TextView textViewLabel2 = label("", 18, INK, true);
        this.clock = textViewLabel2;
        textViewLabel2.setGravity(17);
        linearLayoutRow.addView(this.clock, spaced(-2, -1, 10, 0));
        if (getResources().getConfiguration().screenWidthDp < 410) {
            this.clock.setVisibility(8);
        }
        linearLayoutRow.addView(iconButton("settings", "Dashboard settings", DIM, this.palette.base, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.showSettings();
            }
        }), spaced(48, 48, 8, 0));
        LinearLayout linearLayout = new LinearLayout(this);
        this.panels = linearLayout;
        linearLayout.setOrientation(!this.wide ? 1 : 0);
        this.panels.setLayoutDirection(0);
        linearLayoutColumn.addView(this.panels, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        buildMap();
        buildMedia();
        resizePanels();
        renderShortcuts();
    }

    private void buildMap() {
        FrameLayout frameLayout = new FrameLayout(this);
        this.mapPanel = frameLayout;
        frameLayout.setBackground(shape(this.palette.card, 25, this.palette.edge));
        this.mapPanel.setClipToOutline(true);
        this.panels.addView(this.mapPanel);
        WebView webView = new WebView(this);
        this.webMap = webView;
        webView.setBackgroundColor(this.palette.card);
        this.webMap.getSettings().setJavaScriptEnabled(true);
        this.webMap.getSettings().setUserAgentString(this.webMap.getSettings().getUserAgentString() + " TrinityAuto/1.6 (app.avenue.drive)");
        this.webMap.getSettings().setAllowFileAccess(false);
        this.webMap.getSettings().setAllowContentAccess(false);
        this.webMap.setWebViewClient(new DashboardMapClient(this, null));
        final GestureDetector gestureDetector = new GestureDetector(this, new GestureDetector.SimpleOnGestureListener() { // from class: app.avenue.drive.DashboardActivity.4
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onDown(MotionEvent motionEvent) {
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onSingleTapUp(MotionEvent motionEvent) {
                if (motionEvent.getY() >= DashboardActivity.this.webMap.getHeight() - DashboardActivity.this.dp(72.0f)) {
                    return true;
                }
                DashboardActivity.this.toggleMap();
                return true;
            }
        });
        this.webMap.setOnTouchListener(new View.OnTouchListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda30
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return DashboardActivity.lambda$buildMap$0(gestureDetector, view, motionEvent);
            }
        });
        this.mapPanel.addView(this.webMap, new FrameLayout.LayoutParams(-1, -1));
        this.webMap.loadUrl("https://avenue.local/map.html");
        this.locationChip = chip("Enable location", "locate", this.palette.accent, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda31
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.locate();
            }
        });
        FrameLayout.LayoutParams layoutParamsCorner = corner(8388659);
        layoutParamsCorner.rightMargin = dp(112.0f);
        this.mapPanel.addView(this.locationChip, layoutParamsCorner);
        ImageButton imageButtonIconButton = iconButton("open", "Enlarge map", INK, this.palette.mapButton, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda32
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.toggleMap();
            }
        });
        this.expand = imageButtonIconButton;
        this.mapPanel.addView(imageButtonIconButton, corner(8388661, 48, 48));
        ImageButton imageButtonIconButton2 = iconButton("navigate", "Open navigation app", this.palette.accent, this.palette.mapButton, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda33
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.openNavigation();
            }
        });
        this.navigation = imageButtonIconButton2;
        imageButtonIconButton2.setOnLongClickListener(new View.OnLongClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda34
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return this.f$0.m8lambda$buildMap$1$appavenuedriveDashboardActivity(view);
            }
        });
        FrameLayout.LayoutParams layoutParamsCorner2 = corner(8388661, 48, 48);
        layoutParamsCorner2.setMarginEnd(dp(64.0f));
        this.mapPanel.addView(this.navigation, layoutParamsCorner2);
        buildDirectionsBanner();
        LinearLayout linearLayoutColumn = column();
        ImageButton imageButtonIconButton3 = iconButton("plus", "Zoom in", INK, this.palette.mapButton, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m9lambda$buildMap$2$appavenuedriveDashboardActivity();
            }
        });
        ImageButton imageButtonIconButton4 = iconButton("minus", "Zoom out", INK, this.palette.mapButton, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda36
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m10lambda$buildMap$3$appavenuedriveDashboardActivity();
            }
        });
        linearLayoutColumn.addView(imageButtonIconButton3, size(48, 48));
        linearLayoutColumn.addView(imageButtonIconButton4, spaced(48, 48, 0, 5));
        if (!this.compact) {
            linearLayoutColumn.addView(iconButton("locate", "Recenter map", this.palette.accent, this.palette.mapButton, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda31
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.locate();
                }
            }), spaced(48, 48, 0, 5));
        }
        this.mapPanel.addView(linearLayoutColumn, corner(8388693));
    }

    static /* synthetic */ boolean lambda$buildMap$0(GestureDetector gestureDetector, View view, MotionEvent motionEvent) {
        gestureDetector.onTouchEvent(motionEvent);
        return false;
    }

    /* renamed from: lambda$buildMap$1$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ boolean m8lambda$buildMap$1$appavenuedriveDashboardActivity(View view) {
        choose(NAV);
        return true;
    }

    /* renamed from: lambda$buildMap$2$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m9lambda$buildMap$2$appavenuedriveDashboardActivity() {
        mapCommand("zoom(1)");
    }

    /* renamed from: lambda$buildMap$3$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m10lambda$buildMap$3$appavenuedriveDashboardActivity() {
        mapCommand("zoom(-1)");
    }

    private void buildDirectionsBanner() {
        LinearLayout linearLayoutRow = row();
        this.directionsBanner = linearLayoutRow;
        linearLayoutRow.setGravity(16);
        this.directionsBanner.setPadding(dp(11.0f), dp(8.0f), dp(11.0f), dp(8.0f));
        this.directionsBanner.setMinimumHeight(dp(55.0f));
        this.directionsBanner.setBackground(ripple(this.palette.mapButton, 15, this.palette.edge));
        this.directionsBanner.setFocusable(true);
        this.directionsBanner.setOnClickListener(new View.OnClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m7x165477d0(view);
            }
        });
        ImageView imageView = new ImageView(this);
        this.directionsIcon = imageView;
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        this.directionsBanner.addView(this.directionsIcon, size(34, 34));
        LinearLayout linearLayoutColumn = column();
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.setMarginStart(dp(9.0f));
        this.directionsBanner.addView(linearLayoutColumn, layoutParams);
        TextView textViewLabel = label("", this.compact ? 16 : 19, INK, true);
        this.maneuverText = textViewLabel;
        textViewLabel.setSingleLine(false);
        this.maneuverText.setMaxLines(2);
        linearLayoutColumn.addView(this.maneuverText, size(-1, -2));
        TextView textViewLabel2 = label("", 12, DIM, false);
        this.maneuverDetail = textViewLabel2;
        linearLayoutColumn.addView(textViewLabel2, size(-1, -2));
        FrameLayout.LayoutParams layoutParamsCorner = corner(8388659, -1, -2);
        layoutParamsCorner.topMargin = dp(64.0f);
        this.mapPanel.addView(this.directionsBanner, layoutParamsCorner);
        this.directionsBanner.setVisibility(8);
    }

    /* renamed from: lambda$buildDirectionsBanner$4$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m7x165477d0(View view) {
        openNavigation();
    }

    private void showDirectionsSettings() {
        boolean z = this.preferences.getBoolean(MAP_DIRECTIONS, false);
        AlertDialog.Builder positiveButton = new AlertDialog.Builder(this).setTitle("Directions on map").setMessage("Trinity Auto uses the active turn-by-turn notification from your chosen navigation app to show directions on the map. The directions stay on this device. Vela Route Test can also share its live route line on this device. Start a route in your navigation app, then return to Trinity Auto.").setPositiveButton(z ? "Done" : "Enable", new DialogInterface.OnClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda38
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.m29x2b97124f(dialogInterface, i);
            }
        });
        if (z) {
            positiveButton.setNegativeButton("Turn off", new DialogInterface.OnClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda39
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    this.f$0.m30x9fd64aae(dialogInterface, i);
                }
            });
        } else {
            positiveButton.setNegativeButton("Cancel", (DialogInterface.OnClickListener) null);
        }
        positiveButton.show();
    }

    /* renamed from: lambda$showDirectionsSettings$5$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m29x2b97124f(DialogInterface dialogInterface, int i) {
        this.preferences.edit().putBoolean(MAP_DIRECTIONS, true).apply();
        watchDirections();
        if (MediaAccess.isConnected()) {
            return;
        }
        openSystem("android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS");
    }

    /* renamed from: lambda$showDirectionsSettings$6$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m30x9fd64aae(DialogInterface dialogInterface, int i) {
        this.preferences.edit().putBoolean(MAP_DIRECTIONS, false).apply();
        watchDirections();
    }

    private void watchDirections() {
        boolean z = false;
        AppEntry appEntryNavigationApp = (this.visible && this.preferences.getBoolean(MAP_DIRECTIONS, false)) ? navigationApp() : null;
        MediaAccess.observeNavigation(appEntryNavigationApp != null ? appEntryNavigationApp.packageName() : null, new Consumer() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda18
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.renderDirections((NavigationCue) obj);
            }
        });
        ActiveRoute activeRoute = this.route;
        if (appEntryNavigationApp != null && "app.vela.trinitytest".equals(appEntryNavigationApp.packageName())) {
            z = true;
        }
        activeRoute.watch(z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderRoute(String str) {
        this.routeLine = str;
        mapCommand("route(" + str + ")");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderDirections(NavigationCue navigationCue) {
        if (navigationCue == null) {
            this.directionsBanner.setVisibility(8);
            this.maneuverText.setText("");
            this.maneuverDetail.setText("");
            this.directionsIcon.setImageDrawable(null);
            return;
        }
        this.maneuverText.setText(navigationCue.title);
        this.maneuverDetail.setText(navigationCue.detail);
        this.maneuverDetail.setVisibility(navigationCue.detail.isEmpty() ? 8 : 0);
        Drawable drawableManeuverIcon = maneuverIcon(navigationCue.icon);
        ImageView imageView = this.directionsIcon;
        if (drawableManeuverIcon == null) {
            drawableManeuverIcon = new Glyph("navigate", this.palette.accent, dp(24.0f));
        }
        imageView.setImageDrawable(drawableManeuverIcon);
        this.directionsBanner.setVisibility(0);
    }

    private Drawable maneuverIcon(Icon icon) {
        if (icon != null && Build.VERSION.SDK_INT >= 28) {
            int type = icon.getType();
            if (type != 1 && type != 5 && type != 2) {
                return null;
            }
            try {
                return icon.loadDrawable(this);
            } catch (RuntimeException unused) {
            }
        }
        return null;
    }

    private void buildMedia() {
        int i;
        LinearLayout linearLayoutColumn = column();
        this.media = linearLayoutColumn;
        linearLayoutColumn.setPadding(dp(14.0f), dp(8.0f), dp(14.0f), dp(7.0f));
        this.media.setBackground(shape(this.palette.card, 25, this.palette.edge));
        this.panels.addView(this.media, (this.wide && this.audioOnLeft) ? 0 : 1);
        LinearLayout linearLayoutRow = row();
        linearLayoutRow.setGravity(16);
        TextView textViewLabel = label("Now playing", 14, this.palette.accent, true);
        this.mediaSource = textViewLabel;
        linearLayoutRow.addView(textViewLabel, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayoutRow.addView(iconButton("open", "Open current audio app", DIM, this.palette.card, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() throws PendingIntent.CanceledException {
                this.f$0.openCurrentAudio();
            }
        }), size(48, 48));
        this.media.addView(linearLayoutRow, size(-1, 48));
        LinearLayout linearLayout = new LinearLayout(this);
        int i2 = (!this.wide || getResources().getConfiguration().screenHeightDp < 370) ? 1 : 0;
        linearLayout.setOrientation(i2 ^ 1);
        linearLayout.setGravity(16);
        linearLayout.setClickable(true);
        linearLayout.setFocusable(true);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws PendingIntent.CanceledException {
                this.f$0.m13lambda$buildMedia$7$appavenuedriveDashboardActivity(view);
            }
        });
        this.media.addView(linearLayout, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        FrameLayout frameLayout = new FrameLayout(this);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{Palette.mix(this.palette.button, this.palette.accent, 0.25f), this.palette.button, this.palette.card});
        gradientDrawable.setCornerRadius(dp(16.0f));
        frameLayout.setBackground(gradientDrawable);
        frameLayout.setClipToOutline(true);
        ImageView imageView = new ImageView(this);
        this.placeholder = imageView;
        imageView.setImageDrawable(new Glyph(MUSIC, this.palette.accent, dp(i2 != 0 ? 35.0f : 46.0f)));
        frameLayout.addView(this.placeholder, new FrameLayout.LayoutParams(dp(i2 != 0 ? 35.0f : 46.0f), dp(i2 != 0 ? 35.0f : 46.0f), 17));
        ImageView imageView2 = new ImageView(this);
        this.artwork = imageView2;
        imageView2.setScaleType(ImageView.ScaleType.CENTER_CROP);
        frameLayout.addView(this.artwork, new FrameLayout.LayoutParams(-1, -1));
        if (i2 != 0) {
            int i3 = getResources().getConfiguration().screenHeightDp < 390 ? 57 : 80;
            linearLayout.addView(frameLayout, size(i3, i3));
        } else {
            linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        }
        LinearLayout linearLayoutColumn2 = column();
        linearLayoutColumn2.setGravity(16);
        this.track = label("Nothing playing", i2 != 0 ? 18 : LOCATION_PERMISSION, INK, true);
        this.artist = label("Open an audio app", 14, DIM, false);
        linearLayoutColumn2.addView(this.track, size(-1, -2));
        linearLayoutColumn2.addView(this.artist, spaced(-1, -2, 0, 4));
        if (i2 != 0) {
            linearLayout.addView(linearLayoutColumn2, new LinearLayout.LayoutParams(0, -1, 1.0f));
        } else {
            linearLayout.addView(linearLayoutColumn2, spaced(-1, -2, 0, 9));
        }
        if (i2 != 0) {
            linearLayoutColumn2.setPadding(dp(11.0f), 0, 0, 0);
        }
        TextView textViewChip = chip("Enable media controls", "settings", this.palette.accent, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m14lambda$buildMedia$8$appavenuedriveDashboardActivity();
            }
        });
        this.playerAction = textViewChip;
        this.media.addView(textViewChip, size(-1, 48));
        SeekBar seekBar = new SeekBar(this);
        this.seek = seekBar;
        seekBar.setMax(1000);
        this.seek.setProgressTintList(ColorStateList.valueOf(this.palette.accent));
        this.seek.setThumbTintList(ColorStateList.valueOf(this.palette.accent));
        this.seek.setPadding(dp(2.0f), 0, dp(2.0f), 0);
        this.seek.setContentDescription("Playback position");
        this.seek.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: app.avenue.drive.DashboardActivity.5
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i4, boolean z) {
                if (z) {
                    DashboardActivity.this.elapsed.setText(DashboardActivity.formatDuration((DashboardActivity.this.duration * i4) / 1000));
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
                DashboardActivity.this.draggingSeek = true;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
                MediaController mediaControllerCurrent = DashboardActivity.this.player.current();
                if (mediaControllerCurrent != null && DashboardActivity.this.duration > 0 && DashboardActivity.supports(mediaControllerCurrent.getPlaybackState(), 256L)) {
                    mediaControllerCurrent.getTransportControls().seekTo((DashboardActivity.this.duration * seekBar2.getProgress()) / 1000);
                }
                DashboardActivity.this.draggingSeek = false;
            }
        });
        this.media.addView(this.seek, size(-1, LOCATION_PERMISSION));
        LinearLayout linearLayoutRow2 = row();
        this.elapsed = label("", 11, DIM, false);
        this.total = label("", 11, DIM, false);
        linearLayoutRow2.addView(this.elapsed, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayoutRow2.addView(this.total, size(-2, -2));
        this.media.addView(linearLayoutRow2, size(-1, -2));
        this.elapsed.setTag(linearLayoutRow2);
        LinearLayout linearLayoutRow3 = row();
        linearLayoutRow3.setGravity(17);
        this.previous = iconButton("previous", "Previous", INK, this.palette.button, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m15lambda$buildMedia$9$appavenuedriveDashboardActivity();
            }
        });
        this.play = iconButton("play", "Play", this.palette.base, this.palette.accent, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m11lambda$buildMedia$10$appavenuedriveDashboardActivity();
            }
        });
        this.next = iconButton("next", "Next", INK, this.palette.button, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m12lambda$buildMedia$11$appavenuedriveDashboardActivity();
            }
        });
        if (this.wide && getResources().getConfiguration().screenWidthDp < 540) {
            linearLayoutRow3.addView(this.previous, new LinearLayout.LayoutParams(0, dp(48.0f), 1.0f));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp(48.0f), 1.15f);
            layoutParams.setMargins(dp(4.0f), 0, dp(4.0f), 0);
            linearLayoutRow3.addView(this.play, layoutParams);
            linearLayoutRow3.addView(this.next, new LinearLayout.LayoutParams(0, dp(48.0f), 1.0f));
            i = 48;
        } else {
            i = 48;
            linearLayoutRow3.addView(this.previous, size(52, 48));
            linearLayoutRow3.addView(this.play, spaced(66, 48, 9, 0));
            linearLayoutRow3.addView(this.next, spaced(52, 48, 9, 0));
        }
        this.media.addView(linearLayoutRow3, spaced(-1, i, 0, 5));
    }

    /* renamed from: lambda$buildMedia$7$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m13lambda$buildMedia$7$appavenuedriveDashboardActivity(View view) throws PendingIntent.CanceledException {
        openCurrentAudio();
    }

    /* renamed from: lambda$buildMedia$8$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m14lambda$buildMedia$8$appavenuedriveDashboardActivity() {
        openSystem("android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS");
    }

    /* renamed from: lambda$buildMedia$9$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m15lambda$buildMedia$9$appavenuedriveDashboardActivity() {
        transport("previous");
    }

    /* renamed from: lambda$buildMedia$10$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m11lambda$buildMedia$10$appavenuedriveDashboardActivity() {
        transport("play");
    }

    /* renamed from: lambda$buildMedia$11$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m12lambda$buildMedia$11$appavenuedriveDashboardActivity() {
        transport("next");
    }

    private void resizePanels() {
        this.media.setVisibility(this.expanded ? 8 : 0);
        if (this.wide) {
            this.mapPanel.setLayoutParams(new LinearLayout.LayoutParams(0, -1, 1.0f));
            int i = getResources().getConfiguration().screenWidthDp;
            LinearLayout.LayoutParams size = size(Math.min(340, Math.min((i * 43) / 100, Math.max(230, (i * 3) / 10))), -1);
            if (this.audioOnLeft) {
                size.setMarginEnd(dp(9.0f));
            } else {
                size.setMarginStart(dp(9.0f));
            }
            this.media.setLayoutParams(size);
        } else {
            this.mapPanel.setLayoutParams(new LinearLayout.LayoutParams(-1, 0, 1.15f));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
            layoutParams.topMargin = dp(8.0f);
            this.media.setLayoutParams(layoutParams);
        }
        this.expand.setContentDescription(this.expanded ? "Restore split view" : "Enlarge map");
        this.expand.setImageDrawable(new Glyph(this.expanded ? "maps" : "open", INK, dp(22.0f)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleMap() {
        this.expanded = !this.expanded;
        resizePanels();
        resizeWebMap();
    }

    private void resizeWebMap() {
        this.webMap.postDelayed(new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m22lambda$resizeWebMap$12$appavenuedriveDashboardActivity();
            }
        }, 120L);
    }

    /* renamed from: lambda$resizeWebMap$12$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m22lambda$resizeWebMap$12$appavenuedriveDashboardActivity() {
        this.webMap.evaluateJavascript("window.dispatchEvent(new Event('resize'))", null);
    }

    private void renderShortcuts() {
        this.shortcuts.removeAllViews();
        AppEntry appEntrySelected = selected(RADIO);
        AppEntry appEntrySelected2 = selected(QUICK);
        this.shortcuts.addView(shortcutButton("Apps", "apps", DIM, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.showAppDrawer();
            }
        }, null), shortcutParams(false));
        TextView textViewShortcutButton = shortcutButton("Radio", RADIO, AMBER, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.openRadio();
            }
        }, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m19lambda$renderShortcuts$13$appavenuedriveDashboardActivity();
            }
        });
        if (appEntrySelected != null) {
            textViewShortcutButton.setContentDescription("Open Radio: " + appEntrySelected.label);
        }
        this.shortcuts.addView(textViewShortcutButton, shortcutParams(true));
        this.shortcuts.addView(shortcutButton(appEntrySelected2 == null ? "Shortcut" : appEntrySelected2.label, appEntrySelected2 == null ? "plus" : "open", DIM, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m20lambda$renderShortcuts$14$appavenuedriveDashboardActivity();
            }
        }, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m21lambda$renderShortcuts$15$appavenuedriveDashboardActivity();
            }
        }), shortcutParams(true));
    }

    /* renamed from: lambda$renderShortcuts$13$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m19lambda$renderShortcuts$13$appavenuedriveDashboardActivity() {
        choose(RADIO);
    }

    /* renamed from: lambda$renderShortcuts$14$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m20lambda$renderShortcuts$14$appavenuedriveDashboardActivity() {
        openSlot(QUICK);
    }

    /* renamed from: lambda$renderShortcuts$15$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m21lambda$renderShortcuts$15$appavenuedriveDashboardActivity() {
        choose(QUICK);
    }

    private void updateNavigationButton() {
        String str;
        AppEntry appEntryNavigationApp = navigationApp();
        ImageButton imageButton = this.navigation;
        if (appEntryNavigationApp == null) {
            str = "Choose navigation app";
        } else {
            str = "Open " + appEntryNavigationApp.label;
        }
        imageButton.setContentDescription(str);
    }

    private TextView shortcutButton(String str, String str2, int i, Runnable runnable, final Runnable runnable2) {
        TextView textViewChip = chip(str, str2, i, runnable);
        textViewChip.setGravity(17);
        boolean zShowShortcutLabels = showShortcutLabels();
        textViewChip.setTextSize(12.0f);
        textViewChip.setContentDescription(str);
        if (zShowShortcutLabels) {
            textViewChip.setCompoundDrawablesRelativeWithIntrinsicBounds(new Glyph(str2, i, dp(16.0f)), (Drawable) null, (Drawable) null, (Drawable) null);
            textViewChip.setCompoundDrawablePadding(dp(4.0f));
        } else {
            textViewChip.setText("");
            textViewChip.setCompoundDrawablesRelativeWithIntrinsicBounds((Drawable) null, (Drawable) null, (Drawable) null, (Drawable) null);
            textViewChip.setBackground(new RippleDrawable(ColorStateList.valueOf(687865855), shape(this.palette.button, 12, this.palette.edge), shape(-1, 12, 0)));
            textViewChip.setForeground(new Glyph(str2, i, dp(29.0f)));
            textViewChip.setForegroundGravity(17);
        }
        textViewChip.setBackground(new InsetDrawable(textViewChip.getBackground(), 0, dp(7.0f), 0, dp(7.0f)));
        int iDp = zShowShortcutLabels ? dp(5.0f) : 0;
        textViewChip.setPadding(iDp, 0, iDp, 0);
        if (runnable2 != null) {
            textViewChip.setOnLongClickListener(new View.OnLongClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda27
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return DashboardActivity.lambda$shortcutButton$16(runnable2, view);
                }
            });
        }
        return textViewChip;
    }

    static /* synthetic */ boolean lambda$shortcutButton$16(Runnable runnable, View view) {
        runnable.run();
        return true;
    }

    private boolean showShortcutLabels() {
        return getResources().getConfiguration().screenWidthDp >= 500;
    }

    private LinearLayout.LayoutParams shortcutParams(boolean z) {
        LinearLayout.LayoutParams size = size(showShortcutLabels() ? 78 : 48, 48);
        size.setMarginStart(z ? dp(4.0f) : 0);
        return size;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showSettings() {
        AppEntry appEntryNavigationApp = navigationApp();
        AppEntry appEntrySelected = selected(MUSIC);
        AppEntry appEntrySelected2 = selected(RADIO);
        AppEntry appEntrySelected3 = selected(QUICK);
        String str = "Navigation app  ·  " + appLabel(appEntryNavigationApp, "Choose app");
        new AlertDialog.Builder(this).setTitle("Dashboard settings").setItems(new String[]{"Appearance", str, "Directions on map  ·  ".concat(this.preferences.getBoolean(MAP_DIRECTIONS, false) ? "On" : "Off"), "Music app  ·  " + appLabel(appEntrySelected, "Automatic"), "Radio app  ·  " + appLabel(appEntrySelected2, "Choose app"), "Shortcut app  ·  " + appLabel(appEntrySelected3, "Choose app"), "Media access", "Set as Home app"}, new DialogInterface.OnClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.m31lambda$showSettings$17$appavenuedriveDashboardActivity(dialogInterface, i);
            }
        }).setNegativeButton("Done", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$showSettings$17$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m31lambda$showSettings$17$appavenuedriveDashboardActivity(DialogInterface dialogInterface, int i) {
        switch (i) {
            case 0:
                showAppearance();
                break;
            case 1:
                choose(NAV);
                break;
            case 2:
                showDirectionsSettings();
                break;
            case 3:
                choose(MUSIC);
                break;
            case 4:
                choose(RADIO);
                break;
            case 5:
                choose(QUICK);
                break;
            case 6:
                openSystem("android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS");
                break;
            case 7:
                setAsHome();
                break;
        }
    }

    private void showAppearance() {
        Palette palette = this.palette;
        final Palette[] paletteArr = {palette};
        final Palette[] paletteArr2 = {Palette.custom(this.preferences.getInt(CUSTOM_COLOUR, palette.colour))};
        final LinkedHashMap linkedHashMap = new LinkedHashMap();
        ScrollView scrollView = new ScrollView(this);
        LinearLayout linearLayoutColumn = column();
        linearLayoutColumn.setPadding(dp(20.0f), dp(8.0f), dp(20.0f), dp(10.0f));
        scrollView.addView(linearLayoutColumn);
        LinearLayout linearLayoutRow = row();
        linearLayoutRow.setGravity(16);
        String str = getResources().getConfiguration().screenWidthDp < 420 ? "Palette" : "Colour palette";
        int i = INK;
        TextView textViewLabel = label(str, 14, INK, true);
        textViewLabel.setGravity(16);
        int i2 = -1;
        linearLayoutRow.addView(textViewLabel, new LinearLayout.LayoutParams(0, -1, 1.0f));
        linearLayoutColumn.addView(linearLayoutRow, size(-1, 44));
        LinearLayout linearLayoutRow2 = row();
        int i3 = 48;
        linearLayoutColumn.addView(linearLayoutRow2, spaced(-1, 48, 0, 4));
        for (final Palette palette2 : Palette.PRESETS) {
            if (linkedHashMap.size() == 2) {
                LinearLayout linearLayoutRow3 = row();
                linearLayoutColumn.addView(linearLayoutRow3, spaced(i2, i3, 0, 6));
                linearLayoutRow2 = linearLayoutRow3;
            }
            TextView textViewLabel2 = label(palette2.label, 14, i, true);
            textViewLabel2.setGravity(16);
            textViewLabel2.setPadding(dp(12.0f), 0, dp(8.0f), 0);
            textViewLabel2.setCompoundDrawablePadding(dp(8.0f));
            textViewLabel2.setFocusable(true);
            textViewLabel2.setOnClickListener(new View.OnClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda42
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m25lambda$showAppearance$18$appavenuedriveDashboardActivity(paletteArr, palette2, linkedHashMap, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -1, 1.0f);
            if (linearLayoutRow2.getChildCount() != 0) {
                layoutParams.setMarginStart(dp(6.0f));
            }
            linearLayoutRow2.addView(textViewLabel2, layoutParams);
            linkedHashMap.put(palette2, textViewLabel2);
            i2 = -1;
            i3 = 48;
            i = INK;
        }
        final TextView textViewLabel3 = label("Custom colour", 14, INK, true);
        textViewLabel3.setGravity(16);
        textViewLabel3.setPadding(dp(12.0f), 0, dp(12.0f), 0);
        textViewLabel3.setCompoundDrawablePadding(dp(8.0f));
        textViewLabel3.setFocusable(true);
        linkedHashMap.put(paletteArr2[0], textViewLabel3);
        textViewLabel3.setOnClickListener(new View.OnClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda43
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m27lambda$showAppearance$20$appavenuedriveDashboardActivity(paletteArr2, linkedHashMap, paletteArr, textViewLabel3, view);
            }
        });
        linearLayoutRow.addView(textViewLabel3, size(172, 44));
        highlightPalette(linkedHashMap, this.palette);
        linearLayoutColumn.addView(label("Audio card in landscape", 14, INK, true), spaced(-1, 28, 0, 8));
        final RadioGroup radioGroup = new RadioGroup(this);
        radioGroup.setOrientation(0);
        final RadioButton radioButton = new RadioButton(this);
        RadioButton radioButton2 = new RadioButton(this);
        radioButton.setId(View.generateViewId());
        radioButton2.setId(View.generateViewId());
        radioButton.setText("Left");
        radioButton2.setText("Right");
        RadioButton[] radioButtonArr = {radioButton, radioButton2};
        for (int i4 = 0; i4 < 2; i4++) {
            RadioButton radioButton3 = radioButtonArr[i4];
            radioButton3.setTextColor(INK);
            radioButton3.setButtonTintList(ColorStateList.valueOf(this.palette.accent));
            radioGroup.addView(radioButton3, new RadioGroup.LayoutParams(0, dp(48.0f), 1.0f));
        }
        radioGroup.check(this.audioOnLeft ? radioButton.getId() : radioButton2.getId());
        linearLayoutColumn.addView(radioGroup, size(-1, 48));
        new AlertDialog.Builder(this).setTitle("Appearance").setView(scrollView).setNegativeButton("Cancel", (DialogInterface.OnClickListener) null).setPositiveButton("Apply", new DialogInterface.OnClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda44
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i5) {
                this.f$0.m28lambda$showAppearance$21$appavenuedriveDashboardActivity(paletteArr, radioGroup, radioButton, dialogInterface, i5);
            }
        }).show();
    }

    /* renamed from: lambda$showAppearance$18$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m25lambda$showAppearance$18$appavenuedriveDashboardActivity(Palette[] paletteArr, Palette palette, Map map, View view) {
        paletteArr[0] = palette;
        highlightPalette(map, palette);
    }

    /* renamed from: lambda$showAppearance$20$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m27lambda$showAppearance$20$appavenuedriveDashboardActivity(final Palette[] paletteArr, final Map map, final Palette[] paletteArr2, final TextView textView, View view) {
        new ColourPicker(this, paletteArr[0].colour, new IntConsumer() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda19
            @Override // java.util.function.IntConsumer
            public final void accept(int i) {
                this.f$0.m26lambda$showAppearance$19$appavenuedriveDashboardActivity(map, paletteArr, paletteArr2, textView, i);
            }
        }).show();
    }

    /* renamed from: lambda$showAppearance$19$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m26lambda$showAppearance$19$appavenuedriveDashboardActivity(Map map, Palette[] paletteArr, Palette[] paletteArr2, TextView textView, int i) {
        map.remove(paletteArr[0]);
        Palette paletteCustom = Palette.custom(i);
        paletteArr[0] = paletteCustom;
        paletteArr2[0] = paletteCustom;
        map.put(paletteArr[0], textView);
        highlightPalette(map, paletteArr2[0]);
    }

    /* renamed from: lambda$showAppearance$21$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m28lambda$showAppearance$21$appavenuedriveDashboardActivity(Palette[] paletteArr, RadioGroup radioGroup, RadioButton radioButton, DialogInterface dialogInterface, int i) {
        applyAppearance(paletteArr[0], radioGroup.getCheckedRadioButtonId() == radioButton.getId());
    }

    private void highlightPalette(Map<Palette, TextView> map, Palette palette) {
        for (Map.Entry<Palette, TextView> entry : map.entrySet()) {
            Palette key = entry.getKey();
            TextView value = entry.getValue();
            boolean zMatches = key.matches(palette);
            value.setSelected(zMatches);
            value.setBackground(ripple(key.card, 12, zMatches ? key.accent : key.edge));
            GradientDrawable gradientDrawableShape = shape(key.colour, 9, 0);
            gradientDrawableShape.setBounds(0, 0, dp(16.0f), dp(16.0f));
            Glyph glyph = key.isCustom() ? new Glyph("open", DIM, dp(18.0f)) : null;
            if (glyph != null) {
                glyph.setBounds(0, 0, dp(18.0f), dp(18.0f));
            }
            value.setCompoundDrawablesRelative(gradientDrawableShape, null, glyph, null);
        }
    }

    private void applyAppearance(Palette palette, boolean z) {
        SharedPreferences.Editor editorPutBoolean = this.preferences.edit().putString("palette", palette.id).putBoolean("audio_on_left", z);
        if (palette.isCustom()) {
            editorPutBoolean.putInt(CUSTOM_COLOUR, palette.colour);
        }
        editorPutBoolean.apply();
        if (!palette.matches(this.palette)) {
            recreate();
            return;
        }
        if (this.audioOnLeft != z) {
            this.audioOnLeft = z;
            if (this.wide) {
                this.panels.removeView(this.media);
                this.panels.addView(this.media, !z ? 1 : 0);
                resizePanels();
                resizeWebMap();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showAppDrawer() {
        loadApps();
        final Dialog dialog = new Dialog(this, R.style.AvenueTheme);
        LinearLayout linearLayoutColumn = column();
        linearLayoutColumn.setBackgroundColor(this.palette.base);
        linearLayoutColumn.setPadding(dp(14.0f), dp(5.0f), dp(14.0f), dp(8.0f));
        LinearLayout linearLayoutRow = row();
        linearLayoutRow.setGravity(16);
        linearLayoutRow.setFocusableInTouchMode(true);
        linearLayoutColumn.addView(linearLayoutRow, size(-1, 56));
        TextView textViewLabel = label("Apps", 22, INK, true);
        textViewLabel.setCompoundDrawablesRelativeWithIntrinsicBounds(new Glyph("apps", this.palette.accent, dp(23.0f)), (Drawable) null, (Drawable) null, (Drawable) null);
        textViewLabel.setCompoundDrawablePadding(dp(9.0f));
        linearLayoutRow.addView(textViewLabel, new LinearLayout.LayoutParams(0, -2, this.wide ? 1.0f : 0.6f));
        final EditText editText = new EditText(this);
        editText.setSingleLine(true);
        editText.setTextSize(15.0f);
        editText.setTextColor(INK);
        editText.setHintTextColor(DIM);
        editText.setHint("Search apps");
        editText.setContentDescription("Search installed apps");
        editText.setInputType(524289);
        editText.setImeOptions(268435462);
        editText.setPadding(dp(12.0f), 0, dp(12.0f), 0);
        editText.setBackground(shape(this.palette.card, 13, this.palette.edge));
        linearLayoutRow.addView(editText, new LinearLayout.LayoutParams(0, dp(48.0f), 1.0f));
        linearLayoutRow.addView(iconButton("close", "Close apps", INK, this.palette.button, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                dialog.dismiss();
            }
        }), spaced(48, 48, 8, 0));
        FrameLayout frameLayout = new FrameLayout(this);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = dp(8.0f);
        linearLayoutColumn.addView(frameLayout, layoutParams);
        GridView gridView = new GridView(this);
        gridView.setNumColumns(-1);
        gridView.setColumnWidth(dp(this.wide ? 110.0f : 90.0f));
        gridView.setStretchMode(2);
        gridView.setHorizontalSpacing(dp(8.0f));
        gridView.setVerticalSpacing(dp(8.0f));
        gridView.setGravity(17);
        frameLayout.addView(gridView, new FrameLayout.LayoutParams(-1, -1));
        View viewLabel = label("No matching apps", 16, DIM, true);
        frameLayout.addView(viewLabel, new FrameLayout.LayoutParams(-2, -2, 17));
        final DrawerApps drawerApps = new DrawerApps(this, null);
        gridView.setAdapter((ListAdapter) drawerApps);
        gridView.setEmptyView(viewLabel);
        gridView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda10
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i, long j) {
                this.f$0.m24lambda$showAppDrawer$22$appavenuedriveDashboardActivity(drawerApps, dialog, adapterView, view, i, j);
            }
        });
        watchSearch(editText, new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                drawerApps.filter(editText.getText().toString());
            }
        });
        drawerApps.filter("");
        dialog.setContentView(linearLayoutColumn);
        Window window = dialog.getWindow();
        window.setNavigationBarColor(this.palette.base);
        window.setSoftInputMode(19);
        linearLayoutRow.requestFocus();
        dialog.show();
        window.setLayout(-1, -1);
    }

    /* renamed from: lambda$showAppDrawer$22$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m24lambda$showAppDrawer$22$appavenuedriveDashboardActivity(DrawerApps drawerApps, Dialog dialog, AdapterView adapterView, View view, int i, long j) {
        if (launch(drawerApps.getItem(i))) {
            dialog.dismiss();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class DrawerApps extends BaseAdapter {
        private final List<AppEntry> entries;
        private final LruCache<ComponentName, Drawable.ConstantState> icons;

        @Override // android.widget.Adapter
        public long getItemId(int i) {
            return i;
        }

        private DrawerApps() {
            this.entries = new ArrayList();
            this.icons = new LruCache<>(72);
        }

        /* synthetic */ DrawerApps(DashboardActivity dashboardActivity, AnonymousClass1 anonymousClass1) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public void filter(String str) {
            this.entries.clear();
            String lowerCase = str.trim().toLowerCase(Locale.ROOT);
            for (AppEntry appEntry : DashboardActivity.this.apps) {
                if (appEntry.matches(lowerCase)) {
                    this.entries.add(appEntry);
                }
            }
            notifyDataSetChanged();
        }

        @Override // android.widget.Adapter
        public int getCount() {
            return this.entries.size();
        }

        @Override // android.widget.Adapter
        public AppEntry getItem(int i) {
            return this.entries.get(i);
        }

        @Override // android.widget.Adapter
        public View getView(int i, View view, ViewGroup viewGroup) throws PackageManager.NameNotFoundException {
            TextView textViewLabel;
            if (!(view instanceof TextView)) {
                textViewLabel = DashboardActivity.this.label("", 13, DashboardActivity.INK, true);
                DashboardActivity dashboardActivity = DashboardActivity.this;
                textViewLabel.setLayoutParams(new AbsListView.LayoutParams(-1, dashboardActivity.dp(dashboardActivity.compact ? 91.0f : 102.0f)));
                textViewLabel.setGravity(17);
                textViewLabel.setPadding(DashboardActivity.this.dp(6.0f), DashboardActivity.this.dp(11.0f), DashboardActivity.this.dp(6.0f), DashboardActivity.this.dp(7.0f));
                textViewLabel.setCompoundDrawablePadding(DashboardActivity.this.dp(6.0f));
                DashboardActivity dashboardActivity2 = DashboardActivity.this;
                textViewLabel.setBackground(dashboardActivity2.ripple(dashboardActivity2.palette.card, 16, DashboardActivity.this.palette.edge));
            } else {
                textViewLabel = (TextView) view;
            }
            AppEntry item = getItem(i);
            textViewLabel.setText(item.label);
            Drawable drawableAppIcon = appIcon(item);
            drawableAppIcon.setBounds(0, 0, DashboardActivity.this.dp(38.0f), DashboardActivity.this.dp(38.0f));
            textViewLabel.setCompoundDrawablesRelative(null, drawableAppIcon, null, null);
            return textViewLabel;
        }

        private Drawable appIcon(AppEntry appEntry) throws PackageManager.NameNotFoundException {
            Drawable.ConstantState constantState = this.icons.get(appEntry.component);
            if (constantState != null) {
                return constantState.newDrawable(DashboardActivity.this.getResources()).mutate();
            }
            try {
                Drawable activityIcon = DashboardActivity.this.getPackageManager().getActivityIcon(appEntry.component);
                if (activityIcon.getConstantState() != null) {
                    this.icons.put(appEntry.component, activityIcon.getConstantState());
                }
                return activityIcon.mutate();
            } catch (PackageManager.NameNotFoundException unused) {
                return new Glyph("apps", DashboardActivity.this.palette.accent, DashboardActivity.this.dp(38.0f));
            }
        }
    }

    private void watchSearch(EditText editText, final Runnable runnable) {
        editText.addTextChangedListener(new TextWatcher() { // from class: app.avenue.drive.DashboardActivity.6
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                runnable.run();
            }
        });
    }

    private void setAsHome() {
        RoleManager roleManager;
        if (Build.VERSION.SDK_INT >= 29 && (roleManager = (RoleManager) getSystemService(RoleManager.class)) != null && roleManager.isRoleAvailable("android.app.role.HOME") && !roleManager.isRoleHeld("android.app.role.HOME")) {
            startActivityForResult(roleManager.createRequestRoleIntent("android.app.role.HOME"), 25);
        } else {
            openSystem("android.settings.HOME_SETTINGS");
        }
    }

    private static String appLabel(AppEntry appEntry, String str) {
        return appEntry == null ? str : appEntry.label;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:4:0x0014  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void choose(final java.lang.String r13) {
        /*
            Method dump skipped, instructions count: 310
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: app.avenue.drive.DashboardActivity.choose(java.lang.String):void");
    }

    static /* synthetic */ void lambda$choose$25(EditText editText, List list, List list2, ArrayAdapter arrayAdapter) {
        String lowerCase = editText.getText().toString().trim().toLowerCase(Locale.ROOT);
        list.clear();
        ArrayList arrayList = new ArrayList();
        Iterator it = list2.iterator();
        while (it.hasNext()) {
            AppEntry appEntry = (AppEntry) it.next();
            if (appEntry.matches(lowerCase)) {
                list.add(appEntry);
                arrayList.add(appEntry.label);
            }
        }
        boolean zIsEmpty = arrayList.isEmpty();
        arrayAdapter.setNotifyOnChange(false);
        arrayAdapter.clear();
        if (zIsEmpty) {
            arrayList.add("No matching apps");
        }
        arrayAdapter.addAll(arrayList);
        arrayAdapter.notifyDataSetChanged();
    }

    /* renamed from: lambda$choose$26$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m17lambda$choose$26$appavenuedriveDashboardActivity(String str, DialogInterface dialogInterface, int i) {
        saveSlot(str, null);
    }

    /* renamed from: lambda$choose$27$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m18lambda$choose$27$appavenuedriveDashboardActivity(List list, AlertDialog alertDialog, String str, AdapterView adapterView, View view, int i, long j) {
        if (i >= list.size()) {
            return;
        }
        AppEntry appEntry = (AppEntry) list.get(i);
        alertDialog.dismiss();
        saveSlot(str, appEntry);
    }

    private void saveSlot(String str, AppEntry appEntry) {
        if (appEntry == null) {
            this.preferences.edit().remove(str).apply();
        } else {
            this.preferences.edit().putString(str, appEntry.component.flattenToString()).apply();
        }
        if (RADIO.equals(str) || MUSIC.equals(str)) {
            this.playbackResume.cancel();
        }
        if (RADIO.equals(str)) {
            this.radioOpened = false;
        }
        renderShortcuts();
        updateNavigationButton();
        if (NAV.equals(str)) {
            watchDirections();
        }
        connectPlayer();
    }

    private void loadApps() {
        PackageManager packageManager = getPackageManager();
        Intent intentAddCategory = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (ResolveInfo resolveInfo : packageManager.queryIntentActivities(intentAddCategory, 0)) {
            String string = resolveInfo.activityInfo.packageName;
            if (!getPackageName().equals(string)) {
                CharSequence charSequenceLoadLabel = resolveInfo.loadLabel(packageManager);
                ComponentName componentName = new ComponentName(string, resolveInfo.activityInfo.name);
                if (charSequenceLoadLabel != null) {
                    string = charSequenceLoadLabel.toString();
                }
                AppEntry appEntry = new AppEntry(componentName, string);
                linkedHashMap.put(appEntry.component.flattenToString(), appEntry);
            }
        }
        for (ResolveInfo resolveInfo2 : packageManager.queryIntentActivities(new Intent("android.intent.action.VIEW", GEO), 0)) {
            for (AppEntry appEntry2 : linkedHashMap.values()) {
                if (appEntry2.packageName().equals(resolveInfo2.activityInfo.packageName)) {
                    appEntry2.geo = true;
                }
            }
        }
        this.apps.clear();
        this.apps.addAll(linkedHashMap.values());
        this.apps.sort(Comparator.comparing(new Function() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda28
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return ((DashboardActivity.AppEntry) obj).label.toLowerCase(Locale.ROOT);
            }
        }));
        this.appGeneration++;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:48:0x00a9 A[RETURN] */
    /* renamed from: suggestionRank, reason: merged with bridge method [inline-methods] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public int m16lambda$choose$24$appavenuedriveDashboardActivity(app.avenue.drive.DashboardActivity.AppEntry r9, java.lang.String r10) {
        /*
            r8 = this;
            java.lang.String r0 = r9.label
            java.util.Locale r1 = java.util.Locale.ROOT
            java.lang.String r0 = r0.toLowerCase(r1)
            r10.hashCode()
            int r1 = r10.hashCode()
            r2 = 2
            java.lang.String r3 = "navigation"
            r4 = 1
            java.lang.String r5 = "radio"
            r6 = 0
            r7 = -1
            switch(r1) {
                case 104263205: goto L2d;
                case 108270587: goto L24;
                case 1862666772: goto L1b;
                default: goto L1a;
            }
        L1a:
            goto L37
        L1b:
            boolean r10 = r10.equals(r3)
            if (r10 != 0) goto L22
            goto L37
        L22:
            r7 = r2
            goto L37
        L24:
            boolean r10 = r10.equals(r5)
            if (r10 != 0) goto L2b
            goto L37
        L2b:
            r7 = r4
            goto L37
        L2d:
            java.lang.String r1 = "music"
            boolean r10 = r10.equals(r1)
            if (r10 != 0) goto L36
            goto L37
        L36:
            r7 = r6
        L37:
            switch(r7) {
                case 0: goto L90;
                case 1: goto L79;
                case 2: goto L3c;
                default: goto L3a;
            }
        L3a:
            goto La9
        L3c:
            java.lang.String r10 = r9.packageName()
            java.lang.String r1 = "app.vela"
            boolean r10 = r10.equals(r1)
            if (r10 != 0) goto L78
            java.lang.String r10 = "vela"
            boolean r10 = r0.equals(r10)
            if (r10 != 0) goto L78
            java.lang.String r10 = "vela maps"
            boolean r10 = r0.equals(r10)
            if (r10 == 0) goto L59
            goto L78
        L59:
            java.lang.String r10 = "app.vela.trinitytest"
            java.lang.String r1 = r9.packageName()
            boolean r10 = r10.equals(r1)
            if (r10 != 0) goto L77
            boolean r9 = r9.geo
            if (r9 != 0) goto L77
            java.lang.String r9 = "map"
            boolean r9 = r0.contains(r9)
            if (r9 != 0) goto L77
            boolean r9 = r0.contains(r3)
            if (r9 == 0) goto La9
        L77:
            return r4
        L78:
            return r6
        L79:
            boolean r9 = r0.contains(r5)
            if (r9 != 0) goto L8f
            java.lang.String r9 = "fm"
            boolean r9 = r0.equals(r9)
            if (r9 != 0) goto L8f
            java.lang.String r9 = "fm "
            boolean r9 = r0.startsWith(r9)
            if (r9 == 0) goto La9
        L8f:
            return r6
        L90:
            java.lang.String r10 = "com.google.android.apps.youtube.music"
            java.lang.String r0 = r9.packageName()
            boolean r10 = r10.equals(r0)
            if (r10 != 0) goto Laa
            java.lang.String r10 = "tv.plex.labs.plexamp"
            java.lang.String r9 = r9.packageName()
            boolean r9 = r10.equals(r9)
            if (r9 == 0) goto La9
            goto Laa
        La9:
            return r2
        Laa:
            return r6
        */
        throw new UnsupportedOperationException("Method not decompiled: app.avenue.drive.DashboardActivity.m16lambda$choose$24$appavenuedriveDashboardActivity(app.avenue.drive.DashboardActivity$AppEntry, java.lang.String):int");
    }

    private AppEntry selected(String str) {
        String string = this.preferences.getString(str, "");
        for (AppEntry appEntry : this.apps) {
            if (appEntry.component.flattenToString().equals(string)) {
                return appEntry;
            }
        }
        return null;
    }

    private AppEntry byPackage(String str) {
        for (AppEntry appEntry : this.apps) {
            if (appEntry.packageName().equals(str)) {
                return appEntry;
            }
        }
        return null;
    }

    private AppEntry navigationApp() {
        AppEntry appEntrySelected = selected(NAV);
        return appEntrySelected != null ? appEntrySelected : suggested(NAV, 1);
    }

    private AppEntry suggested(String str, int i) {
        int i2 = i + 1;
        AppEntry appEntry = null;
        for (AppEntry appEntry2 : this.apps) {
            int iM16lambda$choose$24$appavenuedriveDashboardActivity = m16lambda$choose$24$appavenuedriveDashboardActivity(appEntry2, str);
            if (iM16lambda$choose$24$appavenuedriveDashboardActivity < i2) {
                appEntry = appEntry2;
                i2 = iM16lambda$choose$24$appavenuedriveDashboardActivity;
            }
        }
        return appEntry;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openNavigation() {
        AppEntry appEntryNavigationApp = navigationApp();
        if (appEntryNavigationApp == null) {
            choose(NAV);
        } else {
            launch(appEntryNavigationApp);
        }
    }

    private void openMusic() {
        AppEntry appEntrySelected = selected(MUSIC);
        MediaController mediaControllerCurrent = this.player.current();
        if (appEntrySelected == null && mediaControllerCurrent != null && !isRadio(mediaControllerCurrent.getPackageName())) {
            appEntrySelected = byPackage(mediaControllerCurrent.getPackageName());
        }
        if (appEntrySelected == null) {
            appEntrySelected = musicToResume();
        }
        if (appEntrySelected == null) {
            choose(MUSIC);
        } else if (launch(appEntrySelected)) {
            this.radioOpened = false;
            connectPlayer();
        }
    }

    private AppEntry musicToResume() {
        AppEntry appEntrySelected = selected(MUSIC);
        if (appEntrySelected != null) {
            return appEntrySelected;
        }
        AppEntry appEntryByPackage = byPackage(this.preferences.getString(LAST_MUSIC_APP, ""));
        return (appEntryByPackage == null || isRadio(appEntryByPackage.packageName())) ? suggested(MUSIC, 0) : appEntryByPackage;
    }

    private void resumeMusic() {
        final AppEntry appEntryMusicToResume = musicToResume();
        if (appEntryMusicToResume == null || this.playbackResume.pending()) {
            return;
        }
        this.playbackResume.start(appEntryMusicToResume.packageName(), new Consumer() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda37
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.m23lambda$resumeMusic$29$appavenuedriveDashboardActivity(appEntryMusicToResume, (Boolean) obj);
            }
        });
        renderPlayer();
    }

    /* renamed from: lambda$resumeMusic$29$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m23lambda$resumeMusic$29$appavenuedriveDashboardActivity(AppEntry appEntry, Boolean bool) {
        if (this.visible) {
            connectPlayer();
            if (bool.booleanValue()) {
                return;
            }
            launch(appEntry);
        }
    }

    private void rememberMusic(AppEntry appEntry, CharSequence charSequence, CharSequence charSequence2) {
        if (appEntry == null || TextUtils.isEmpty(charSequence)) {
            return;
        }
        String strPackageName = appEntry.packageName();
        String string = charSequence.toString();
        String string2 = charSequence2 == null ? "" : charSequence2.toString();
        if (strPackageName.equals(this.preferences.getString(LAST_MUSIC_APP, "")) && string.equals(this.preferences.getString(LAST_MUSIC_TITLE, "")) && string2.equals(this.preferences.getString(LAST_MUSIC_ARTIST, ""))) {
            return;
        }
        this.preferences.edit().putString(LAST_MUSIC_APP, strPackageName).putString(LAST_MUSIC_TITLE, string).putString(LAST_MUSIC_ARTIST, string2).apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openRadio() {
        AppEntry appEntrySelected = selected(RADIO);
        if (appEntrySelected == null) {
            choose(RADIO);
        } else if (launch(appEntrySelected)) {
            this.radioOpened = true;
            connectPlayer();
        }
    }

    private void openSlot(String str) {
        AppEntry appEntrySelected = selected(str);
        if (appEntrySelected == null) {
            choose(str);
        } else {
            launch(appEntrySelected);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openCurrentAudio() throws PendingIntent.CanceledException {
        MediaController mediaControllerCurrent = this.player.current();
        if (mediaControllerCurrent != null) {
            PendingIntent sessionActivity = mediaControllerCurrent.getSessionActivity();
            if (sessionActivity != null) {
                try {
                    sessionActivity.send();
                    return;
                } catch (PendingIntent.CanceledException unused) {
                }
            }
            AppEntry appEntryByPackage = byPackage(mediaControllerCurrent.getPackageName());
            if (appEntryByPackage != null && launch(appEntryByPackage)) {
                return;
            }
        }
        if (!this.radioOpened || selected(RADIO) == null) {
            openMusic();
        } else {
            openRadio();
        }
    }

    private boolean launch(AppEntry appEntry) {
        try {
            startActivity(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER").setComponent(appEntry.component).addFlags(270532608));
            return true;
        } catch (ActivityNotFoundException | SecurityException unused) {
            Toast.makeText(this, "Unable to open " + appEntry.label, 0).show();
            return false;
        }
    }

    private void openSystem(String str) {
        try {
            startActivity(new Intent(str));
        } catch (ActivityNotFoundException | SecurityException unused) {
            Toast.makeText(this, "This device does not offer that setting", 1).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class AppEntry {
        final ComponentName component;
        boolean geo;
        final String label;

        AppEntry(ComponentName componentName, String str) {
            this.component = componentName;
            this.label = str;
        }

        String packageName() {
            return this.component.getPackageName();
        }

        boolean matches(String str) {
            return this.label.toLowerCase(Locale.ROOT).contains(str) || packageName().toLowerCase(Locale.ROOT).contains(str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void connectPlayer() {
        if (this.visible) {
            AppEntry appEntrySelected = selected(MUSIC);
            AppEntry appEntrySelected2 = selected(RADIO);
            this.player.start(appEntrySelected == null ? null : appEntrySelected.packageName(), appEntrySelected2 != null ? appEntrySelected2.packageName() : null, this.radioOpened);
            renderPlayer();
        }
    }

    private boolean isRadio(String str) {
        AppEntry appEntrySelected = selected(RADIO);
        return appEntrySelected != null && appEntrySelected.packageName().equals(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderPlayer() {
        boolean zIsRadio;
        String str;
        String str2;
        MediaController mediaControllerCurrent = this.player.current();
        AppEntry appEntrySelected = selected(RADIO);
        if (mediaControllerCurrent != null) {
            zIsRadio = isRadio(mediaControllerCurrent.getPackageName());
        } else {
            zIsRadio = this.radioOpened && appEntrySelected != null;
        }
        if (mediaControllerCurrent != null) {
            appEntrySelected = byPackage(mediaControllerCurrent.getPackageName());
        } else if (!zIsRadio) {
            appEntrySelected = musicToResume();
        }
        AppEntry appEntry = appEntrySelected;
        String packageName = "";
        boolean z = mediaControllerCurrent == null && !zIsRadio && appEntry != null && appEntry.packageName().equals(this.preferences.getString(LAST_MUSIC_APP, ""));
        MediaMetadata metadata = mediaControllerCurrent == null ? null : mediaControllerCurrent.getMetadata();
        MediaDescription description = metadata == null ? null : metadata.getDescription();
        PlaybackState playbackState = mediaControllerCurrent == null ? null : mediaControllerCurrent.getPlaybackState();
        boolean zIsPlaying = PlayerConnection.isPlaying(playbackState);
        this.mediaSource.setText(zIsRadio ? "Radio" : z ? "Last played" : "Now playing");
        this.duration = metadata == null ? 0L : metadata.getLong("android.media.metadata.DURATION");
        CharSequence title = description == null ? null : description.getTitle();
        CharSequence text = metadata != null ? metadata.getText("android.media.metadata.ARTIST") : null;
        if (TextUtils.isEmpty(text) && description != null) {
            text = description.getSubtitle();
        }
        if (zIsPlaying && !zIsRadio) {
            rememberMusic(appEntry, title, text);
        }
        if (z) {
            title = this.preferences.getString(LAST_MUSIC_TITLE, "");
            text = this.preferences.getString(LAST_MUSIC_ARTIST, "");
        }
        if (appEntry == null) {
            str = "";
        } else {
            str = appEntry.label;
        }
        TextView textView = this.track;
        if (TextUtils.isEmpty(title)) {
            title = appLabel(appEntry, "Nothing playing");
        }
        textView.setText(title);
        if (this.playbackResume.pending()) {
            this.artist.setText("Connecting to " + str + "…");
        } else if (!TextUtils.isEmpty(text)) {
            this.artist.setText(text);
        } else if (mediaControllerCurrent != null) {
            this.artist.setText(str.isEmpty() ? "Audio" : str);
        } else if (zIsRadio && this.player.hasAccess()) {
            this.artist.setText("Open radio for station controls");
        } else if (appEntry != null) {
            this.artist.setText("Tap to open");
        } else {
            this.artist.setText("Tap to open an audio app");
        }
        this.playerAction.setVisibility(this.player.hasAccess() ? 8 : 0);
        long j = zIsPlaying ? 2L : 4L;
        MediaMetadata mediaMetadata = metadata;
        updateTransport(this.previous, supports(playbackState, 16L));
        updateTransport(this.next, supports(playbackState, 32L));
        boolean z2 = mediaControllerCurrent == null && !zIsRadio && appEntry != null && this.player.hasAccess();
        updateTransport(this.play, !this.playbackResume.pending() && (z2 || supports(playbackState, j | 512)));
        this.play.setImageDrawable(new Glyph(zIsPlaying ? "pause" : "play", this.palette.base, dp(24.0f)));
        ImageButton imageButton = this.play;
        if (zIsPlaying) {
            str2 = "Pause";
        } else if (z2) {
            str2 = "Resume " + str;
        } else {
            str2 = "Play";
        }
        imageButton.setContentDescription(str2);
        boolean z3 = this.duration > 0 && playbackState != null && playbackState.getPosition() >= 0;
        this.seek.setVisibility(z3 ? 0 : 8);
        ((View) this.elapsed.getTag()).setVisibility((!z3 || this.compact) ? 8 : 0);
        this.seek.setEnabled(supports(playbackState, 256L) && z3);
        if (mediaControllerCurrent != null) {
            packageName = mediaControllerCurrent.getPackageName();
        }
        updateArt(packageName, mediaMetadata, description, appEntry, zIsRadio);
        updateProgress();
    }

    private void updateArt(String str, MediaMetadata mediaMetadata, MediaDescription mediaDescription, AppEntry appEntry, boolean z) {
        String string;
        String string2 = mediaMetadata == null ? "" : mediaMetadata.getString("android.media.metadata.MEDIA_ID");
        final Uri iconUri = mediaDescription == null ? null : mediaDescription.getIconUri();
        Bitmap iconBitmap = mediaDescription != null ? mediaDescription.getIconBitmap() : null;
        if (iconUri == null && mediaMetadata != null && (string = mediaMetadata.getString("android.media.metadata.ALBUM_ART_URI")) != null) {
            iconUri = Uri.parse(string);
        }
        StringBuilder sb = new StringBuilder();
        sb.append(this.appGeneration);
        sb.append("|");
        sb.append(str);
        sb.append("|");
        sb.append(appEntry != null ? appEntry.label : "");
        sb.append("|");
        sb.append(string2);
        sb.append("|");
        sb.append((Object) this.track.getText());
        sb.append("|");
        sb.append((Object) this.artist.getText());
        sb.append("|");
        sb.append(iconUri);
        sb.append("|");
        sb.append(iconBitmap != null);
        String string3 = sb.toString();
        if (string3.equals(this.artworkKey)) {
            return;
        }
        this.artworkKey = string3;
        final int i = this.artworkRequest + 1;
        this.artworkRequest = i;
        this.placeholder.setImageDrawable(new Glyph(z ? RADIO : MUSIC, this.palette.accent, dp(this.compact ? 30.0f : 38.0f)));
        if (appEntry != null) {
            try {
                this.placeholder.setImageDrawable(getPackageManager().getActivityIcon(appEntry.component));
            } catch (PackageManager.NameNotFoundException unused) {
            }
        }
        this.artwork.setImageBitmap(iconBitmap);
        this.placeholder.setVisibility(iconBitmap != null ? 4 : 0);
        if (iconBitmap != null || iconUri == null) {
            return;
        }
        String scheme = iconUri.getScheme();
        if ("content".equals(scheme) || "android.resource".equals(scheme)) {
            this.artworkWorker.execute(new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda20
                @Override // java.lang.Runnable
                public final void run() throws IOException {
                    this.f$0.m33lambda$updateArt$31$appavenuedriveDashboardActivity(iconUri, i);
                }
            });
        }
    }

    /* renamed from: lambda$updateArt$31$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m33lambda$updateArt$31$appavenuedriveDashboardActivity(Uri uri, final int i) throws IOException {
        try {
            InputStream inputStreamOpenInputStream = getContentResolver().openInputStream(uri);
            try {
                BitmapFactory.Options options = new BitmapFactory.Options();
                options.inSampleSize = 2;
                final Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpenInputStream, null, options);
                if (bitmapDecodeStream != null) {
                    this.handler.post(new Runnable() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda40
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m32lambda$updateArt$30$appavenuedriveDashboardActivity(i, bitmapDecodeStream);
                        }
                    });
                }
                if (inputStreamOpenInputStream != null) {
                    inputStreamOpenInputStream.close();
                }
            } catch (Throwable th) {
                if (inputStreamOpenInputStream != null) {
                    try {
                        inputStreamOpenInputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException | RuntimeException unused) {
        }
    }

    /* renamed from: lambda$updateArt$30$app-avenue-drive-DashboardActivity, reason: not valid java name */
    /* synthetic */ void m32lambda$updateArt$30$appavenuedriveDashboardActivity(int i, Bitmap bitmap) {
        if (i != this.artworkRequest || isDestroyed()) {
            return;
        }
        this.artwork.setImageBitmap(bitmap);
        this.placeholder.setVisibility(4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateProgress() {
        MediaController mediaControllerCurrent = this.player.current();
        PlaybackState playbackState = mediaControllerCurrent == null ? null : mediaControllerCurrent.getPlaybackState();
        if (playbackState == null || this.duration <= 0 || playbackState.getPosition() < 0 || this.draggingSeek) {
            return;
        }
        double position = playbackState.getPosition();
        if (playbackState.getState() == 3) {
            position += (SystemClock.elapsedRealtime() - playbackState.getLastPositionUpdateTime()) * playbackState.getPlaybackSpeed();
        }
        long jMin = Math.min(this.duration, Math.max(0L, (long) position));
        this.seek.setProgress((int) ((jMin * 1000.0d) / this.duration));
        this.elapsed.setText(formatDuration(jMin));
        this.total.setText(formatDuration(this.duration));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String formatDuration(long j) {
        long j2 = j / 1000;
        return String.format(Locale.ROOT, "%d:%02d", Long.valueOf(j2 / 60), Long.valueOf(j2 % 60));
    }

    private void updateTransport(ImageButton imageButton, boolean z) {
        imageButton.setEnabled(z);
        imageButton.setAlpha(z ? 1.0f : 0.38f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean supports(PlaybackState playbackState, long j) {
        return (playbackState == null || (playbackState.getActions() & j) == 0) ? false : true;
    }

    private void transport(String str) {
        MediaController mediaControllerCurrent = this.player.current();
        if (mediaControllerCurrent == null) {
            if ("play".equals(str) && !this.radioOpened && this.player.hasAccess()) {
                resumeMusic();
                return;
            }
            return;
        }
        PlaybackState playbackState = mediaControllerCurrent.getPlaybackState();
        MediaController.TransportControls transportControls = mediaControllerCurrent.getTransportControls();
        str.hashCode();
        if (str.equals("previous")) {
            if (supports(playbackState, 16L)) {
                transportControls.skipToPrevious();
            }
        } else if (str.equals("next")) {
            if (supports(playbackState, 32L)) {
                transportControls.skipToNext();
            }
        } else if (PlayerConnection.isPlaying(playbackState) && supports(playbackState, 514L)) {
            transportControls.pause();
        } else if (supports(playbackState, 516L)) {
            transportControls.play();
        }
    }

    private boolean hasLocation() {
        return checkSelfPermission("android.permission.ACCESS_COARSE_LOCATION") == 0 || checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void locate() {
        if (!hasLocation()) {
            requestPermissions(new String[]{"android.permission.ACCESS_FINE_LOCATION", "android.permission.ACCESS_COARSE_LOCATION"}, LOCATION_PERMISSION);
        } else if (!locationOn()) {
            openSystem("android.settings.LOCATION_SOURCE_SETTINGS");
        } else {
            startLocation();
            mapCommand("locate()");
        }
    }

    private boolean locationOn() {
        return Build.VERSION.SDK_INT >= 28 ? this.locations.isLocationEnabled() : this.locations.isProviderEnabled("gps") || this.locations.isProviderEnabled("network");
    }

    private void startLocation() {
        if (!this.tracking && this.visible && hasLocation() && locationOn()) {
            for (String str : this.locations.getProviders(true)) {
                if (!"passive".equals(str)) {
                    try {
                        Location lastKnownLocation = this.locations.getLastKnownLocation(str);
                        if (lastKnownLocation != null) {
                            onLocationChanged(lastKnownLocation);
                        }
                        this.locations.requestLocationUpdates(str, 1000L, 3.0f, this, Looper.getMainLooper());
                        this.tracking = true;
                    } catch (IllegalArgumentException | SecurityException unused) {
                    }
                }
            }
        }
    }

    private void stopLocation() {
        if (this.tracking) {
            this.locations.removeUpdates(this);
        }
        this.tracking = false;
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == LOCATION_PERMISSION) {
            startLocation();
            updateLocation();
        }
    }

    @Override // android.location.LocationListener
    public void onLocationChanged(Location location) {
        long jElapsedRealtimeNanos = SystemClock.elapsedRealtimeNanos();
        if (this.fix != null) {
            long elapsedRealtimeNanos = location.getElapsedRealtimeNanos() - this.fix.getElapsedRealtimeNanos();
            long elapsedRealtimeNanos2 = jElapsedRealtimeNanos - this.fix.getElapsedRealtimeNanos();
            if (elapsedRealtimeNanos < 0) {
                return;
            }
            if (elapsedRealtimeNanos2 < 12000000000L && this.fix.hasAccuracy() && location.hasAccuracy() && location.getAccuracy() > this.fix.getAccuracy() + 90.0f) {
                return;
            }
        }
        this.fix = location;
        updateLocation();
    }

    @Override // android.location.LocationListener
    public void onProviderEnabled(String str) {
        updateLocation();
    }

    @Override // android.location.LocationListener
    public void onProviderDisabled(String str) {
        updateLocation();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateLocation() {
        String str;
        boolean zHasLocation = hasLocation();
        boolean z = zHasLocation && locationOn();
        boolean z2 = this.fix != null && SystemClock.elapsedRealtimeNanos() - this.fix.getElapsedRealtimeNanos() > 30000000000L;
        if (!zHasLocation) {
            str = "Enable location";
        } else if (!z) {
            str = "Location off";
        } else {
            Location location = this.fix;
            if (location == null) {
                str = "Finding location";
            } else if (z2) {
                str = "Last known position";
            } else {
                str = "gps".equals(location.getProvider()) ? "GPS live" : "Location on";
            }
        }
        this.locationChip.setContentDescription(str);
        TextView textView = this.locationChip;
        if (this.wide && !this.expanded && getResources().getConfiguration().screenWidthDp < 540) {
            str = "";
        }
        textView.setText(str);
        String str2 = (!z || this.fix == null) ? "clear()" : String.format(Locale.ROOT, "update(%.6f,%.6f,%b)", Double.valueOf(this.fix.getLatitude()), Double.valueOf(this.fix.getLongitude()), Boolean.valueOf(z2));
        if (!this.mapReady || str2.equals(this.lastMapUpdate)) {
            return;
        }
        this.lastMapUpdate = str2;
        mapCommand(str2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mapCommand(String str) {
        if (this.mapReady) {
            this.webMap.evaluateJavascript("if(window.avenueMap)window.avenueMap." + str, null);
        }
    }

    private final class DashboardMapClient extends WebViewClient {
        private DashboardMapClient() {
        }

        /* synthetic */ DashboardMapClient(DashboardActivity dashboardActivity, AnonymousClass1 anonymousClass1) {
            this();
        }

        @Override // android.webkit.WebViewClient
        public WebResourceResponse shouldInterceptRequest(WebView webView, WebResourceRequest webResourceRequest) {
            String str;
            Uri url = webResourceRequest.getUrl();
            if (!DashboardActivity.MAP_HOST.equals(url.getHost())) {
                return null;
            }
            String path = url.getPath();
            if ("/map.html".equals(path)) {
                str = "text/html";
            } else if ("/maplibre-gl.css".equals(path) || "/leaflet.css".equals(path)) {
                str = "text/css";
            } else if ("/map.js".equals(path) || "/maplibre-gl.js".equals(path) || "/leaflet.js".equals(path)) {
                str = "application/javascript";
            } else {
                return emptyResponse();
            }
            try {
                return new WebResourceResponse(str, "UTF-8", DashboardActivity.this.getAssets().open(path.substring(1)));
            } catch (IOException unused) {
                return emptyResponse();
            }
        }

        private WebResourceResponse emptyResponse() {
            return new WebResourceResponse("text/plain", "UTF-8", 404, "Not found", Collections.emptyMap(), new ByteArrayInputStream(new byte[0]));
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, WebResourceRequest webResourceRequest) {
            if (!webResourceRequest.isForMainFrame()) {
                return true;
            }
            Uri url = webResourceRequest.getUrl();
            if ("https".equals(url.getScheme()) && !DashboardActivity.MAP_HOST.equals(url.getHost()) && webResourceRequest.hasGesture()) {
                try {
                    DashboardActivity.this.startActivity(new Intent("android.intent.action.VIEW", url));
                } catch (ActivityNotFoundException unused) {
                }
            }
            return true;
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            DashboardActivity.this.mapReady = true;
            DashboardActivity.this.mapCommand("setVisible(" + DashboardActivity.this.visible + ")");
            DashboardActivity.this.lastMapUpdate = "";
            DashboardActivity.this.updateLocation();
            DashboardActivity dashboardActivity = DashboardActivity.this;
            dashboardActivity.renderRoute(dashboardActivity.routeLine);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(float f) {
        return Math.round(getResources().getDisplayMetrics().density * f);
    }

    private int dim(int i) {
        return i < 0 ? i : dp(i);
    }

    private LinearLayout column() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        return linearLayout;
    }

    private LinearLayout row() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        return linearLayout;
    }

    private LinearLayout.LayoutParams size(int i, int i2) {
        return new LinearLayout.LayoutParams(dim(i), dim(i2));
    }

    private LinearLayout.LayoutParams spaced(int i, int i2, int i3, int i4) {
        LinearLayout.LayoutParams size = size(i, i2);
        size.setMarginStart(dp(i3));
        size.topMargin = dp(i4);
        return size;
    }

    private FrameLayout.LayoutParams corner(int i) {
        return corner(i, -2, -2);
    }

    private FrameLayout.LayoutParams corner(int i, int i2, int i3) {
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(dim(i2), dim(i3), i);
        layoutParams.setMargins(dp(10.0f), dp(10.0f), dp(10.0f), dp(10.0f));
        return layoutParams;
    }

    private GradientDrawable shape(int i, int i2, int i3) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(i2));
        if (i3 != 0) {
            gradientDrawable.setStroke(dp(1.0f), i3);
        }
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Drawable ripple(int i, int i2, int i3) {
        return new RippleDrawable(ColorStateList.valueOf(687865855), shape(i, i2, i3), shape(-1, i2, 0));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView label(String str, int i, int i2, boolean z) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextSize(i);
        textView.setTextColor(i2);
        textView.setSingleLine();
        textView.setEllipsize(TextUtils.TruncateAt.END);
        if (z) {
            textView.setTypeface(Typeface.create("sans-serif-medium", 0));
        }
        return textView;
    }

    private TextView chip(String str, String str2, int i, final Runnable runnable) {
        TextView textViewLabel = label(str, 13, i, true);
        textViewLabel.setGravity(16);
        textViewLabel.setMinHeight(dp(48.0f));
        textViewLabel.setPadding(dp(10.0f), 0, dp(10.0f), 0);
        textViewLabel.setCompoundDrawablePadding(dp(6.0f));
        textViewLabel.setCompoundDrawablesRelativeWithIntrinsicBounds(new Glyph(str2, i, dp(18.0f)), (Drawable) null, (Drawable) null, (Drawable) null);
        textViewLabel.setBackground(ripple(this.palette.button, 14, this.palette.edge));
        textViewLabel.setFocusable(true);
        textViewLabel.setOnClickListener(new View.OnClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return textViewLabel;
    }

    private ImageButton iconButton(String str, String str2, int i, int i2, final Runnable runnable) {
        ImageButton imageButton = new ImageButton(this);
        int i3 = 0;
        imageButton.setPadding(0, 0, 0, 0);
        imageButton.setScaleType(ImageView.ScaleType.CENTER);
        imageButton.setImageDrawable(new Glyph(str, i, dp(22.0f)));
        imageButton.setContentDescription(str2);
        if (i2 != this.palette.base && i2 != this.palette.accent && i2 != this.palette.card) {
            i3 = this.palette.edge;
        }
        imageButton.setBackground(ripple(i2, 14, i3));
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: app.avenue.drive.DashboardActivity$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return imageButton;
    }
}
