package com.tvremote.adfree;

import android.os.Bundle;
import android.widget.Button;
import android.widget.GridLayout;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import android.view.View;

public class MainActivity extends AppCompatActivity {

    private TextView tvStatus;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        setupUI();
    }

    private void setupUI() {
        android.widget.LinearLayout rootLayout = new android.widget.LinearLayout(this);
        rootLayout.setOrientation(android.widget.LinearLayout.VERTICAL);

        tvStatus = new TextView(this);
        tvStatus.setText("TV Remote Control - Ad Free");
        tvStatus.setTextSize(24);
        tvStatus.setPadding(20, 30, 20, 20);
        tvStatus.setGravity(android.view.Gravity.CENTER);

        rootLayout.addView(tvStatus);

        GridLayout buttonGrid = new GridLayout(this);
        buttonGrid.setColumnCount(3);
        buttonGrid.setPadding(16, 16, 16, 16);

        String[] buttons = {
            "POWER", "VOL+", "VOL-",
            "CH+", "CH-", "MUTE",
            "1", "2", "3",
            "4", "5", "6",
            "7", "8", "9",
            "0", "INPUT", "GUIDE",
            "UP", "DOWN", "LEFT",
            "RIGHT", "SELECT", "BACK",
            "MENU", "EXIT", "INFO"
        };

        int buttonSize = 120;
        int horizontalPadding = 8;

        for (String buttonText : buttons) {
            Button btn = new Button(this);
            btn.setText(buttonText);
            btn.setTextSize(16);
            GridLayout.LayoutParams params = new GridLayout.LayoutParams();
            params.width = buttonSize;
            params.height = buttonSize;
            params.setMargins(horizontalPadding, horizontalPadding, horizontalPadding, horizontalPadding);
            btn.setLayoutParams(params);

            final String label = buttonText;
            btn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    onButtonClicked(label);
                }
            });

            buttonGrid.addView(btn);
        }

        rootLayout.addView(buttonGrid);

        setContentView(rootLayout);
    }

    private void onButtonClicked(String buttonLabel) {
        switch (buttonLabel) {
            case "POWER":
                tvStatus.setText("Power Button Pressed\n(No TV Connected)");
                break;
            case "VOL+":
                tvStatus.setText("Volume Up");
                break;
            case "VOL-":
                tvStatus.setText("Volume Down");
                break;
            case "CH+":
                tvStatus.setText("Channel Up");
                break;
            case "CH-":
                tvStatus.setText("Channel Down");
                break;
            case "MUTE":
                tvStatus.setText("Mute Toggled");
                break;
            case "INPUT":
                tvStatus.setText("Input Button Pressed");
                break;
            default:
                tvStatus.setText(buttonLabel + " Button Pressed");
                break;
        }
    }
}