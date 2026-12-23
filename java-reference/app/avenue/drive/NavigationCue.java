package app.avenue.drive;

import android.app.Notification;
import android.graphics.drawable.Icon;
import android.os.Bundle;
import android.service.notification.StatusBarNotification;

/* loaded from: classes.dex */
final class NavigationCue {
    final String detail;
    final Icon icon;
    final String title;

    private NavigationCue(String str, String str2, Icon icon) {
        this.title = str;
        this.detail = str2;
        this.icon = icon;
    }

    static boolean matches(StatusBarNotification statusBarNotification, String str) {
        return statusBarNotification.getPackageName().equals(str) && "navigation".equals(statusBarNotification.getNotification().category);
    }

    static NavigationCue read(StatusBarNotification statusBarNotification, String str) {
        Bundle bundle;
        if (matches(statusBarNotification, str) && statusBarNotification.isOngoing()) {
            Notification notification = statusBarNotification.getNotification();
            if ((notification.flags & 512) != 0 || notification.visibility == -1 || (bundle = notification.extras) == null) {
                return null;
            }
            String strLine = line(bundle.getCharSequence("android.title"));
            String strLine2 = line(bundle.getCharSequence("android.text"));
            if (strLine.isEmpty()) {
                strLine = strLine2;
                strLine2 = "";
            }
            if (strLine.isEmpty()) {
                return null;
            }
            return new NavigationCue(strLine, strLine.equals(strLine2) ? "" : strLine2, notification.getLargeIcon());
        }
        return null;
    }

    private static String line(CharSequence charSequence) {
        if (charSequence == null) {
            return "";
        }
        int iMin = Math.min(charSequence.length(), 240);
        if (iMin < charSequence.length() && Character.isHighSurrogate(charSequence.charAt(iMin - 1))) {
            iMin--;
        }
        return charSequence.subSequence(0, iMin).toString().replace('\n', ' ').replace('\r', ' ').trim();
    }
}
