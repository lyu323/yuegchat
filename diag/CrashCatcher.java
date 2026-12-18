package com.yuegchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.PrintWriter;
import java.io.StringWriter;

/** 启动保障层：合入主 dex，不新增 classes2.dex、不改 Manifest。
 *
 *  与 v6 的区别：不再自动跳转主界面。SplashActivity 现在只显示一个
 *  「落地页」，由用户点按钮才启动 HomeActivity。因此即使主界面整条
 *  UI 构建链全崩，App 也必定停在一个可见、可操作、不退出的界面上。
 *
 *  同时本类实现 OnClickListener，作为落地页按钮的监听器，
 *  避免为监听器新增类文件。
 */
public class CrashCatcher implements View.OnClickListener {
    private static final String TAG = "YUEG_DIAG";
    private static Context app;

    /** 全局未捕获异常兜底；整个方法体自保护，绝不向 Application.onCreate 冒泡。 */
    public static void install(Context c) {
        try {
            if (c != null) app = c.getApplicationContext();
            final Thread.UncaughtExceptionHandler prev = Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
                public void uncaughtException(Thread t, Throwable e) {
                    log(null, e);
                    if (prev != null) prev.uncaughtException(t, e);
                }
            });
            Log.i(TAG, "CrashCatcher installed");
        } catch (Throwable t) {
            try { Log.e(TAG, "install failed", t); } catch (Throwable ignore) {}
        }
    }

    /** 落地页：纯 framework 主题 + 纯代码 UI，不引用任何 R 资源 ID。
     *  切到 android.R.style.Theme_Material_NoActionBar，绕开 app 自定义主题链。 */
    public static void showBootScreen(Activity a) {
        try { a.setTheme(android.R.style.Theme_Material_NoActionBar); } catch (Throwable ignore) {}
        try {
            Log.i(TAG, "BOOT showBootScreen sdk=" + android.os.Build.VERSION.SDK_INT
                    + " model=" + android.os.Build.MODEL);
            LinearLayout root = new LinearLayout(a);
            root.setOrientation(LinearLayout.VERTICAL);
            root.setBackgroundColor(0xFF0A0E17);
            root.setPadding(40, 110, 40, 40);

            root.addView(text(a, "YUegChat", 24.0f, 0xFF00E5FF, 0));
            root.addView(text(a, "启动完成 · 本地免注册版", 14.0f, 0xFFC8D4FF, 18));

            TextView info = text(a,
                "sdk=" + android.os.Build.VERSION.SDK_INT
                + "  model=" + android.os.Build.MODEL
                + "\n若此前出现闪退，可点「查看崩溃日志」把内容发给开发者。",
                12.0f, 0xFF8894B8, 26);
            root.addView(info);

            TextView home = button(a, "进入主界面", "home");
            root.addView(home, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));
            TextView logs = button(a, "查看崩溃日志", "log");
            root.addView(logs, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));

            ScrollView sv = new ScrollView(a);
            sv.addView(root);
            a.setContentView(sv);
        } catch (Throwable e) {
            failsafe(a, e);
        }
    }

    private static TextView text(Activity a, String s, float size, int color, int top) {
        TextView t = new TextView(a);
        t.setText(s);
        t.setTextSize(size);
        t.setTextColor(color);
        t.setPadding(0, top, 0, 0);
        return t;
    }

    private static TextView button(Activity a, String s, String tag) {
        TextView t = new TextView(a);
        t.setText(s);
        t.setTextSize(16.0f);
        t.setTextColor(0xFF0A0E17);
        t.setBackgroundColor(0xFF00E5FF);
        t.setPadding(24, 26, 24, 26);
        t.setClickable(true);
        t.setTag(tag);
        t.setOnClickListener(new CrashCatcher());
        return t;
    }

    @Override
    public void onClick(View v) {
        try {
            Object tag = v.getTag();
            Context c = v.getContext();
            if ("home".equals(tag)) launchHome(c);
            else if ("log".equals(tag)) showLog(c);
        } catch (Throwable e) {
            log(null, e);
        }
    }

    /** 用户主动点「进入主界面」才启动，异常全部可见、不 finish。 */
    public static void launchHome(Context c) {
        try {
            Intent i = new Intent();
            i.setClassName(c, "com.yuegchat.app.activities.HomeActivity");
            if (!(c instanceof Activity)) i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
        } catch (Throwable e) {
            log(c, e);
            if (c instanceof Activity) showError((Activity) c, e);
        }
    }

    /** 不自动跳转时的兼容入口（保留给旧 smali 引用）。 */
    public static void goHome(Activity a) {
        showBootScreen(a);
    }

    private static void showLog(Context c) {
        String s = readLog();
        if (c instanceof Activity) {
            try {
                ScrollView sv = new ScrollView(c);
                sv.setBackgroundColor(0xFF0A0E17);
                TextView tv = new TextView(c);
                tv.setText(s);
                tv.setTextColor(0xFFFF8A80);
                tv.setTextSize(12.0f);
                tv.setPadding(28, 90, 28, 28);
                tv.setTextIsSelectable(true);
                sv.addView(tv);
                ((Activity) c).setContentView(sv);
            } catch (Throwable ignore) {}
        }
        try { Log.i(TAG, s); } catch (Throwable ignore) {}
    }

    /** 可见错误界面。 */
    public static void showError(Activity a, Throwable e) {
        try {
            log(a, e);
            ScrollView sv = new ScrollView(a);
            sv.setBackgroundColor(0xFF0A0E17);
            TextView tv = new TextView(a);
            tv.setText("YUegChat 启动异常（已写入 yueg_crash.txt）\n\n" + stack(e));
            tv.setTextColor(0xFFFF8A80);
            tv.setTextSize(12.0f);
            tv.setPadding(28, 90, 28, 28);
            tv.setTextIsSelectable(true);
            sv.addView(tv);
            a.setContentView(sv);
        } catch (Throwable ignore) {}
    }

    /** 最后一道防线：只写日志 + 最朴素 TextView；自身全程自保护。 */
    public static void failsafe(Activity a, Throwable e) {
        try { log(a, e); } catch (Throwable ignore) {}
        try {
            TextView tv = new TextView(a);
            tv.setText("YUegChat 启动异常\n" + stack(e));
            tv.setTextColor(0xFFFFFFFF);
            tv.setBackgroundColor(0xFF0A0E17);
            a.setContentView(tv);
        } catch (Throwable ignore) {}
    }

    public static void mark(Context c) {
        log(c, new Throwable("YUegChat: onCreate catch reached"));
    }

    public static void log(Context c, Throwable e) {
        if (app == null && c != null) {
            try { app = c.getApplicationContext(); } catch (Throwable ignore) {}
        }
        StringBuilder sb = new StringBuilder();
        sb.append("==== YUegChat crash diag ====\n");
        sb.append("time=").append(System.currentTimeMillis()).append("\n");
        try {
            sb.append("sdk=").append(android.os.Build.VERSION.SDK_INT)
              .append(" model=").append(android.os.Build.MODEL).append("\n");
        } catch (Throwable ignore) {}
        sb.append(stack(e));
        String text = sb.toString();
        try { Log.e(TAG, text); } catch (Throwable ignore) {}
        if (app == null) return;
        try { File d = app.getExternalFilesDir(null); if (d != null) { d.mkdirs(); write(new File(d, "yueg_crash.txt"), text); } } catch (Throwable ignore) {}
        try { File d = app.getFilesDir(); if (d != null) write(new File(d, "yueg_crash.txt"), text); } catch (Throwable ignore) {}
        try {
            File d = android.os.Environment.getExternalStoragePublicDirectory(android.os.Environment.DIRECTORY_DOWNLOADS);
            if (d != null) { d.mkdirs(); write(new File(d, "yueg_crash.txt"), text); }
        } catch (Throwable ignore) {}
    }

    private static String stack(Throwable e) {
        StringWriter sw = new StringWriter();
        PrintWriter pw = new PrintWriter(sw);
        e.printStackTrace(pw);
        Throwable k = e.getCause();
        int n = 0;
        while (k != null && n++ < 10) {
            pw.println("--- cause " + n + " ---");
            k.printStackTrace(pw);
            k = k.getCause();
        }
        pw.flush();
        return sw.toString();
    }

    private static String readLog() {
        if (app == null) return "尚无崩溃日志";
        File[] fs = { new File(app.getFilesDir(), "yueg_crash.txt"),
                      new File(app.getExternalFilesDir(null), "yueg_crash.txt") };
        String best = null;
        for (File f : fs) {
            try {
                if (f == null || !f.exists()) continue;
                FileInputStream in = new FileInputStream(f);
                byte[] b = new byte[(int) f.length()];
                in.read(b); in.close();
                String s = new String(b, "UTF-8");
                if (best == null || s.length() > best.length()) best = s;
            } catch (Throwable ignore) {}
        }
        return best == null ? "尚无崩溃日志（说明本次开机没有捕获到异常）" : best;
    }

    private static void write(File f, String s) {
        FileOutputStream fo = null;
        try {
            fo = new FileOutputStream(f, false);
            fo.write(s.getBytes("UTF-8"));
            fo.flush();
        } catch (Throwable ignored) {
        } finally { if (fo != null) try { fo.close(); } catch (Exception ignored) {} }
    }
}
