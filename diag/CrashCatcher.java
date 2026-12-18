package com.yuegchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.io.FileOutputStream;
import java.io.PrintWriter;
import java.io.StringWriter;

/** 启动链保障层：合入主 dex，不新增 classes2.dex、不改 Manifest。
 *  install() 由 App.onCreate 调用；showError() 由各 Activity 的 catch 分支调用。
 *  设计原则：任何异常都留可见界面 + 写文件日志，绝不静默退出。 */
public class CrashCatcher {
    private static final String TAG = "YUEG_DIAG";
    private static Context app;

    /** 全局未捕获异常兜底。整个方法体自保护，绝不向 Application.onCreate 冒泡。 */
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

    /** 极简启动器：跳过 Splash 动画与 3 秒 Handler，直接进主界面。 */
    public static void goHome(Activity a) {
        try {
            Intent i = new Intent();
            i.setClassName(a, "com.yuegchat.app.activities.HomeActivity");
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            a.startActivity(i);
            a.finish();
        } catch (Throwable e) {
            showError(a, e);   // 不 finish，留界面
        }
    }

    /** 可见错误界面：纯代码构造，不引用任何 R 资源 ID，避免资源链再出问题。
     *  同时把完整堆栈写入 yueg_crash.txt 与 logcat。 */
    public static void showError(Activity a, Throwable e) {
        try {
            log(a, e);
            StringWriter sw = new StringWriter();
            PrintWriter pw = new PrintWriter(sw);
            e.printStackTrace(pw);
            Throwable k = e.getCause();
            int n = 0;
            while (k != null && n++ < 8) {
                pw.println("--- cause " + n + " ---");
                k.printStackTrace(pw);
                k = k.getCause();
            }
            pw.flush();
            ScrollView sv = new ScrollView(a);
            sv.setBackgroundColor(0xFF0A0E17);
            TextView tv = new TextView(a);
            tv.setText("YUegChat 启动异常（已写入 yueg_crash.txt）\n\n" + sw.toString());
            tv.setTextColor(0xFFFF8A80);
            tv.setTextSize(12.0f);
            tv.setPadding(28, 90, 28, 28);
            tv.setTextIsSelectable(true);
            sv.addView(tv);
            a.setContentView(sv);
        } catch (Throwable ignore) {}
    }

    /** 记录「到达 catch 分支」这一事实与当时的调用栈。 */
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
        sb.append(sw.toString());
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
