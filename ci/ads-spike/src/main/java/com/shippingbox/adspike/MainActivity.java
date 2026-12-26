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

import com.yandex.mobile.ads.common.AdError;
import com.yandex.mobile.ads.common.AdRequest;
import com.yandex.mobile.ads.common.AdRequestError;
import com.yandex.mobile.ads.common.ImpressionData;
import com.yandex.mobile.ads.common.YandexAds;
import com.yandex.mobile.ads.interstitial.InterstitialAd;
import com.yandex.mobile.ads.interstitial.InterstitialAdEventListener;
import com.yandex.mobile.ads.interstitial.InterstitialAdLoadListener;
import com.yandex.mobile.ads.interstitial.InterstitialAdLoader;

public final class MainActivity extends Activity {
    private static final String TAG = "CollectioneerAdsProbe";
    private final Handler main = new Handler(Looper.getMainLooper());
    private Button request;
    private TextView status;
    private int generation;
    private boolean loading;
    private InterstitialAdLoader loader;
    private InterstitialAd visibleAd;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        LinearLayout screen = new LinearLayout(this);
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
        request.setOnClickListener(view -> requestDemo());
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
        request.setEnabled(false);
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
            if (loader == null) loader = new InterstitialAdLoader(this);
            Log.i(TAG, "DEMO_REQUEST");
            AdRequest demo = new AdRequest.Builder("demo-interstitial-yandex").build();
            loader.loadAd(demo, new InterstitialAdLoadListener() {
                @Override public void onAdLoaded(InterstitialAd ad) {
                    if (isLoading(ticket)) showDemo(ad);
                }

                @Override public void onAdFailedToLoad(AdRequestError error) {
                    if (isLoading(ticket)) endRequest("load-failed");
                }
            });
        }));
    }

    private boolean isLoading(int ticket) {
        return loading && generation == ticket;
    }

    private void showDemo(InterstitialAd ad) {
        main.removeCallbacksAndMessages(null);
        loading = false;
        visibleAd = ad;
        ad.setAdEventListener(new InterstitialAdEventListener() {
            @Override public void onAdShown() { Log.i(TAG, "DEMO_SHOWN"); }
            @Override public void onAdFailedToShow(AdError error) { endRequest("show-failed"); }
            @Override public void onAdDismissed() { endRequest("dismissed"); }
            @Override public void onAdClicked() {}
            @Override public void onAdImpression(ImpressionData impression) {}
        });
        ad.show(this);
    }

    private void endRequest(String result) {
        main.removeCallbacksAndMessages(null);
        loading = false;
        if (visibleAd != null) {
            visibleAd.setAdEventListener(null);
            visibleAd = null;
        }
        status.setText(result.equals("dismissed") ? "Demo closed" : "Skipped: " + result);
        request.setEnabled(true);
        Log.i(TAG, "RESULT " + result);
    }

    @Override protected void onStop() {
        super.onStop();
        if (loading) endRequest("background");
    }

    @Override protected void onDestroy() {
        if (visibleAd != null) visibleAd.setAdEventListener(null);
        main.removeCallbacksAndMessages(null);
        super.onDestroy();
    }
}
