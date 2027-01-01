package androidx.core.app;

public class NotificationCompat {
    public static final String CATEGORY_STATUS = "status";
    public static final String CATEGORY_ALARM = "alarm";
    public static final int PRIORITY_HIGH = 1;
    public static final int VISIBILITY_PUBLIC = 1;

    public static class Builder {
        public Builder(android.content.Context context, String channel) {}
        public Builder setSmallIcon(int icon) { return this; }
        public Builder setContentTitle(CharSequence title) { return this; }
        public Builder setContentText(CharSequence text) { return this; }
        public Builder setStyle(Style style) { return this; }
        public Builder setPriority(int priority) { return this; }
        public Builder setCategory(String category) { return this; }
        public Builder setVisibility(int visibility) { return this; }
        public Builder setDefaults(int defaults) { return this; }
        public Builder setAutoCancel(boolean autoCancel) { return this; }
        public Builder setContentIntent(android.app.PendingIntent intent) { return this; }
        public android.app.Notification build() { return null; }
    }

    public static class Style {}

    public static class BigTextStyle extends Style {
        public BigTextStyle bigText(CharSequence text) { return this; }
    }
}
