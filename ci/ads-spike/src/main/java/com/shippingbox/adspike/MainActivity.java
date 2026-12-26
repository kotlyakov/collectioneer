package com.shippingbox.adspike;

import android.app.Activity;
import android.os.Bundle;
import android.view.Gravity;
import android.widget.TextView;

public final class MainActivity extends Activity {
    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        TextView screen = new TextView(this);
        screen.setGravity(Gravity.CENTER);
        screen.setTextSize(22);
        screen.setText(getApplicationInfo().loadLabel(getPackageManager())
                + "\nOffline probe ready");
        setContentView(screen);
    }
}
