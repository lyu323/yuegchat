package com.yuegchat.app;

import android.content.Context;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.io.PrintWriter;
import java.io.StringWriter;

/** 注入主 dex 的崩溃记录器：不新增 classes2.dex、不改 Manifest。
 *  install() 由 App.onCreate 调用；log() 由 HomeActivity.onCreate 的 catch 分支调用，
 *  这样被 catch 吞掉的异常也能留下完整堆栈。 */
public class CrashCatcher {
    private static final String TAG = "YUEG_DIAG";
    private static Context app;

    public static void install(Context c) {
        app = c.getApplicationContext();
        final Thread.UncaughtExceptionHandler prev = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
            public void uncaughtException(Thread t, Throwable e) {
                log(null, e);
                if (prev != null) prev.uncaughtException(t, e);
            }
        });
        Log.i(TAG, "CrashCatcher installed");
    }

    /** 重制版启动器：跳过 Splash 的动画与 3 秒 Handler，直接进主界面。
     *  用 setClassName 字符串，不引用 HomeActivity.class，保持本类可独立编译。 */
    public static void goHome(android.app.Activity a) {
        try {
            android.content.Intent i = new android.content.Intent();
            i.setClassName(a, "com.yuegchat.app.activities.HomeActivity");
            i.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
            a.startActivity(i);
            a.finish();
        } catch (Throwable e) {
            log(a, e);
        }
    }

    /** 被 catch 吞掉的异常：记录到达 catch 分支及当时的调用栈。 */
    public static void mark(Context c) {
        log(c, new Throwable("YUegChat: exception swallowed in HomeActivity.onCreate catch"));
    }

    public static void log(Context c, Throwable e) {
        if (app == null && c != null) app = c.getApplicationContext();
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
        Log.e(TAG, text);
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
