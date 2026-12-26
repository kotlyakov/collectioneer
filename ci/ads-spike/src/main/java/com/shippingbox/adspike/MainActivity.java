package com.shippingbox.adspike;

import android.app.Activity;
import android.net.ConnectivityManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.Gravity;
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

public final class MainActivity extends Activity {
    private static final String TAG = "CollectioneerAdsProbe";
    private final Handler main = new Handler(Looper.getMainLooper());
    private LinearLayout screen;
    private Button request;
    private TextView status;
    private int generation;
    private boolean loading;
    private BannerAdView banner;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        screen = new LinearLayout(this);
        screen.setOrientation(LinearLayout.VERTICAL);
        screen.setGravity(Gravity.CENTER);
        status = new TextView(this);
        status.setGravity(Gravity.CENTER);
        status.setTextSize(22);
        status.setText(getApplicationInfo().loadLabel(getPackageManager())
                + "\nOffline probe ready");
        request = new Button(this);
        request.setAllCaps(false);
        request.setText("Request demo ad");
        request.setOnClickListener(view -> {
            if (loading || banner != null) endRequest("dismissed");
            else requestDemo();
        });
        screen.addView(status);
        screen.addView(request);
        setContentView(screen);
    }

    private void requestDemo() {
        ConnectivityManager connectivity = getSystemService(ConnectivityManager.class);
        if (connectivity.getActiveNetwork() == null) {
            endRequest("offline");
            return;
        }

        loading = true;
        request.setText("Continue");
        status.setText("Loading demo ad");
        int ticket = ++generation;
        // The probe can inject a zero deadline without depending on network latency.
        long deadlineMs = getIntent().getBooleanExtra("forceTimeout", false) ? 0 : 8000;
        main.postDelayed(() -> endRequest("timeout"), deadlineMs);
        YandexAds.setUserConsent(false);
        YandexAds.setAgeRestricted(true);
        YandexAds.setLocationTracking(false);
        YandexAds.setAppAdAnalyticsReporting(false);
        YandexAds.initialize(this, () -> main.post(() -> {
            if (!isLoading(ticket)) return;
            loadBanner(ticket);
        }));
    }

    private boolean isLoading(int ticket) {
        return loading && generation == ticket;
    }

    private void loadBanner(int ticket) {
        BannerAdView ad = new BannerAdView(this);
        banner = ad;
        float density = getResources().getDisplayMetrics().density;
        int width = (int) (screen.getWidth() / density);
        ad.setAdSize(BannerAdSize.inline(this, width, 100));
        ad.setBannerAdEventListener(new BannerAdEventListener() {
            @Override public void onAdLoaded() {
                if (!isLoading(ticket)) return;
                main.removeCallbacksAndMessages(null);
                loading = false;
                status.setText("Demo banner");
            }

            @Override public void onAdFailedToLoad(AdRequestError error) {
                if (isLoading(ticket)) endRequest("load-failed");
            }

            @Override public void onAdClicked() {}
            @Override public void onImpression(ImpressionData impression) {
                if (banner == ad) Log.i(TAG, "DEMO_IMPRESSION");
            }
        });
        LinearLayout.LayoutParams slot = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        slot.bottomMargin = Math.round(12 * density);
        screen.addView(ad, 1, slot);
        Log.i(TAG, "DEMO_REQUEST");
        ad.loadAd(new AdRequest.Builder("demo-banner-yandex").build());
    }

    private void removeBanner() {
        BannerAdView ad = banner;
        banner = null;
        if (ad != null) {
            ad.setBannerAdEventListener(null);
            screen.removeView(ad);
            ad.destroy();
        }
    }

    private void endRequest(String result) {
        main.removeCallbacksAndMessages(null);
        loading = false;
        removeBanner();
        status.setText(result.equals("dismissed") ? "Demo closed" : "Skipped: " + result);
        request.setText("Request demo ad");
        Log.i(TAG, "RESULT " + result);
    }

    @Override protected void onStop() {
        super.onStop();
        if (loading || banner != null) endRequest("background");
    }

    @Override protected void onDestroy() {
        removeBanner();
        main.removeCallbacksAndMessages(null);
        super.onDestroy();
    }
}
