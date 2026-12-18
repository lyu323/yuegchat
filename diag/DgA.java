package com.yuegchat.app;

import android.app.Application;
import android.content.Context;
import android.os.Environment;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.io.PrintWriter;
import java.io.StringWriter;

/** 诊断版 Application：抓崩溃栈写 logcat + 文件，然后交回系统默认处理器。 */
public class DgA extends Application {
    private static final String TAG = "YUEG_DIAG";

    @Override
    public void onCreate() {
        super.onCreate();
        final Thread.UncaughtExceptionHandler prev = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
            @Override
            public void uncaughtException(Thread t, Throwable e) {
                StringBuilder sb = new StringBuilder();
                sb.append("==== YUegChat crash diag ====\n");
                sb.append("time=").append(System.currentTimeMillis()).append("\n");
                sb.append("thread=").append(t.getName()).append("\n");
                try {
                    sb.append("sdk=").append(android.os.Build.VERSION.SDK_INT)
                      .append(" device=").append(android.os.Build.MODEL).append("\n");
                } catch (Throwable ignore) {}
                StringWriter sw = new StringWriter();
                PrintWriter pw = new PrintWriter(sw);
                e.printStackTrace(pw);
                Throwable c = e.getCause();
                int n = 0;
                while (c != null && n++ < 10) {
                    pw.println("--- cause " + n + " ---");
                    c.printStackTrace(pw);
                    c = c.getCause();
                }
                pw.flush();
                sb.append(sw.toString());
                final String text = sb.toString();
                Log.e(TAG, text);
                // 1) 应用私有外部目录：无需权限，一定可写
                try {
                    File d = getExternalFilesDir(null);
                    if (d != null) { d.mkdirs(); write(new File(d, "yueg_crash.txt"), text); }
                } catch (Throwable ignore) {}
                // 2) 公共 Download 目录：便于文件管理器直接找
                try {
                    File d = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
                    if (d != null) { d.mkdirs(); write(new File(d, "yueg_crash.txt"), text); }
                } catch (Throwable ignore) {}
                // 3) 应用内部 files 目录
                try { write(new File(getFilesDir(), "yueg_crash.txt"), text); } catch (Throwable ignore) {}
                if (prev != null) prev.uncaughtException(t, e);
            }

            private void write(File f, String s) {
                FileOutputStream fo = null;
                try {
                    fo = new FileOutputStream(f, false);
                    fo.write(s.getBytes("UTF-8"));
                    fo.flush();
                } catch (Throwable ignored) {
                } finally { if (fo != null) try { fo.close(); } catch (Exception ignored) {} }
            }
        });
        Log.i(TAG, "DiagApp installed, pid=" + android.os.Process.myPid());
    }
}
