package com.shippingbox.adsdemo;

import android.app.Activity;
import android.app.Dialog;
import android.net.ConnectivityManager;
import android.net.TrafficStats;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.yandex.mobile.ads.banner.BannerAdEventListener;
import com.yandex.mobile.ads.banner.BannerAdSize;
import com.yandex.mobile.ads.banner.BannerAdView;
import com.yandex.mobile.ads.common.AdRequest;
import com.yandex.mobile.ads.common.AdRequestError;
import com.yandex.mobile.ads.common.ImpressionData;
import com.yandex.mobile.ads.common.YandexAds;

import org.godotengine.godot.Godot;
import org.godotengine.godot.plugin.GodotPlugin;
import org.godotengine.godot.plugin.UsedByGodot;

public final class CollectioneerDemoAds extends GodotPlugin {
    private static final String TAG = "CollectioneerDemoAds";
    private final Handler main = new Handler(Looper.getMainLooper());
    private Dialog dialog;
    private LinearLayout panel;
    private TextView status;
    private BannerAdView banner;
    private int generation;

    public CollectioneerDemoAds(Godot godot) {
        super(godot);
        logTraffic("boot");
    }

    private static void logTraffic(String phase) {
        int uid = Process.myUid();
        Log.i(TAG, "TRAFFIC " + phase + " uid=" + uid + " ms=" + SystemClock.elapsedRealtime()
                + " rx=" + TrafficStats.getUidRxBytes(uid) + " tx=" + TrafficStats.getUidTxBytes(uid));
    }

    @Override public String getPluginName() {
        return TAG;
    }

    @UsedByGodot
    public void show_demo_banner() {
        runOnUiThread(this::requestDemo);
    }

    private void requestDemo() {
        Activity activity = getActivity();
        if (dialog != null || activity == null || activity.isFinishing()
                || activity.isDestroyed() || !activity.hasWindowFocus()) {
            return;
        }

        logTraffic("before");
        // Used by the isolated emulator profile on the same APK and network.
        if (activity.getIntent().getBooleanExtra("demoProfileControl", false)) {
            main.postDelayed(() -> logTraffic("after"), 8000);
            Log.i(TAG, "RESULT profile-control");
            return;
        }

        ConnectivityManager connectivity = activity.getSystemService(ConnectivityManager.class);
        if (connectivity.getActiveNetwork() == null) {
            logTraffic("after");
            Log.i(TAG, "RESULT offline");
            return;
        }

        // A separate modal window owns focus and touches while the ad is open.
        dialog = new Dialog(activity, android.R.style.Theme_Material_Light_Dialog_NoActionBar);
        panel = new LinearLayout(activity);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setGravity(Gravity.CENTER_HORIZONTAL);
        status = new TextView(activity);
        status.setText("Загрузка тестовой рекламы");
        status.setGravity(Gravity.CENTER);
        status.setTextSize(20);
        panel.addView(status);
        Button continueButton = new Button(activity);
        continueButton.setAllCaps(false);
        continueButton.setText("Продолжить");
        continueButton.setOnClickListener(view -> endRequest("dismissed"));
        panel.addView(continueButton);
        dialog.setContentView(panel);
        dialog.setCanceledOnTouchOutside(false);
        dialog.setOnCancelListener(ignored -> endRequest("dismissed"));
        dialog.show();
        dialog.getWindow().setLayout(WindowManager.LayoutParams.MATCH_PARENT,
                WindowManager.LayoutParams.WRAP_CONTENT);

        int ticket = ++generation;
        main.postDelayed(() -> endRequest("timeout"), 8000);
        Log.i(TAG, "DEMO_PENDING");
        Runnable initialize = () -> {
            if (!isActive(ticket)) return;
            YandexAds.setUserConsent(false);
            YandexAds.setAgeRestricted(true);
            YandexAds.setLocationTracking(false);
            YandexAds.setAppAdAnalyticsReporting(false);
            YandexAds.initialize(activity, () -> main.post(() -> {
                if (isActive(ticket)) loadWhenMeasured(activity, ticket);
            }));
        };
        if (activity.getIntent().getBooleanExtra("demoDelayBeforeSdk", false)) {
            main.postDelayed(initialize, 5000);
        } else {
            initialize.run();
        }
    }

    private void loadWhenMeasured(Activity activity, int ticket) {
        if (panel.getWidth() > 0) {
            loadBanner(activity, ticket);
            return;
        }

        panel.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
            @Override
            public void onLayoutChange(View view, int left, int top, int right, int bottom,
                    int oldLeft, int oldTop, int oldRight, int oldBottom) {
                if (right <= left) return;
                view.removeOnLayoutChangeListener(this);
                if (isActive(ticket)) loadBanner(activity, ticket);
            }
        });
    }

    private boolean isActive(int ticket) {
        return dialog != null && generation == ticket;
    }

    private void loadBanner(Activity activity, int ticket) {
        if (!isActive(ticket)) return;

        float density = activity.getResources().getDisplayMetrics().density;
        int width = (int) (panel.getWidth() / density);
        if (width <= 0) {
            endRequest("size-unavailable");
            return;
        }

        BannerAdView ad = new BannerAdView(activity);
        banner = ad;
        ad.setAdSize(BannerAdSize.inline(activity, width, 100));
        ad.setBannerAdEventListener(new BannerAdEventListener() {
            @Override public void onAdLoaded() {
                if (isActive(ticket)) status.setText("Тестовая реклама");
            }

            @Override public void onAdFailedToLoad(AdRequestError error) {
                if (isActive(ticket)) endRequest("load-failed");
            }

            @Override public void onAdClicked() {}

            @Override public void onImpression(ImpressionData impression) {
                if (!isActive(ticket)) return;
                main.removeCallbacksAndMessages(null);
                logTraffic("impression");
                Log.i(TAG, "DEMO_IMPRESSION");
            }
        });
        LinearLayout.LayoutParams slot = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        panel.addView(ad, 1, slot);
        Log.i(TAG, "DEMO_REQUEST");
        ad.loadAd(new AdRequest.Builder("demo-banner-yandex").build());
    }

    private void endRequest(String result) {
        if (dialog == null) return;

        Dialog closing = dialog;
        dialog = null;
        main.removeCallbacksAndMessages(null);
        if (banner != null) {
            banner.setBannerAdEventListener(null);
            panel.removeView(banner);
            banner.destroy();
            banner = null;
        }
        closing.dismiss();
        status = null;
        panel = null;
        logTraffic("after");
        Log.i(TAG, "RESULT " + result);
    }

    @Override public void onMainStop() {
        endRequest("background");
    }

    @Override public void onMainDestroy() {
        endRequest("background");
    }
}
