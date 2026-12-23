package app.avenue.drive;

import android.content.Intent;
import android.service.notification.NotificationListenerService;
import android.service.notification.StatusBarNotification;
import java.util.function.Consumer;

/* loaded from: classes.dex */
public final class MediaAccess extends NotificationListenerService {
    public static final String CHANGED = "app.avenue.drive.MEDIA_ACCESS_CHANGED";
    private static MediaAccess connected;
    private static Consumer<NavigationCue> navigationObserver;
    private static String navigationPackage;
    private String activeNavigationKey;

    static boolean isConnected() {
        return connected != null;
    }

    static void observeNavigation(String str, Consumer<NavigationCue> consumer) {
        if (str == null) {
            stopObservingNavigation();
            consumer.accept(null);
            return;
        }
        navigationPackage = str;
        navigationObserver = consumer;
        MediaAccess mediaAccess = connected;
        if (mediaAccess == null) {
            consumer.accept(null);
        } else {
            mediaAccess.publishNavigation();
        }
    }

    static void stopObservingNavigation() {
        navigationObserver = null;
        navigationPackage = null;
        MediaAccess mediaAccess = connected;
        if (mediaAccess != null) {
            mediaAccess.activeNavigationKey = null;
        }
    }

    @Override // android.service.notification.NotificationListenerService
    public void onListenerConnected() {
        connected = this;
        publishNavigation();
        announce();
    }

    @Override // android.service.notification.NotificationListenerService
    public void onListenerDisconnected() {
        disconnect();
        announce();
    }

    @Override // android.service.notification.NotificationListenerService, android.app.Service
    public void onDestroy() {
        disconnect();
        super.onDestroy();
    }

    @Override // android.service.notification.NotificationListenerService
    public void onNotificationPosted(StatusBarNotification statusBarNotification) {
        navigationChanged(statusBarNotification);
    }

    @Override // android.service.notification.NotificationListenerService
    public void onNotificationRemoved(StatusBarNotification statusBarNotification) {
        navigationChanged(statusBarNotification);
    }

    private void navigationChanged(StatusBarNotification statusBarNotification) {
        if (connected != this || navigationObserver == null) {
            return;
        }
        if (statusBarNotification.getKey().equals(this.activeNavigationKey) || NavigationCue.matches(statusBarNotification, navigationPackage)) {
            publishNavigation();
        }
    }

    private void publishNavigation() {
        StatusBarNotification[] activeNotifications;
        NavigationCue navigationCue;
        Consumer<NavigationCue> consumer = navigationObserver;
        NavigationCue navigationCue2 = null;
        this.activeNavigationKey = null;
        if (consumer == null) {
            return;
        }
        try {
            activeNotifications = getActiveNotifications();
        } catch (SecurityException unused) {
            activeNotifications = null;
        }
        if (activeNotifications != null) {
            long postTime = Long.MIN_VALUE;
            for (StatusBarNotification statusBarNotification : activeNotifications) {
                if (statusBarNotification.getPostTime() >= postTime && (navigationCue = NavigationCue.read(statusBarNotification, navigationPackage)) != null) {
                    postTime = statusBarNotification.getPostTime();
                    this.activeNavigationKey = statusBarNotification.getKey();
                    navigationCue2 = navigationCue;
                }
            }
        }
        consumer.accept(navigationCue2);
    }

    private void disconnect() {
        if (connected != this) {
            return;
        }
        connected = null;
        this.activeNavigationKey = null;
        Consumer<NavigationCue> consumer = navigationObserver;
        if (consumer != null) {
            consumer.accept(null);
        }
    }

    private void announce() {
        sendBroadcast(new Intent(CHANGED).setPackage(getPackageName()));
    }
}
