package com.majed.player.app;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import android.view.View;
import dalvik.system.InMemoryDexClassLoader;
import java.lang.reflect.Field;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class MajedApp extends Application {
    private static Context ctx;
    private static boolean deadMode;

    private static native void bindAttestation(Class<?> cls);

    private static native byte[] unlockDex(Context context);

    static {
        deadMode = false;
        try {
            System.loadLibrary("firebase_crash_monitor");
        } catch (Throwable th) {
            deadMode = true;
        }
    }

    public static Context context() {
        return ctx;
    }

    private void armBlankScreen() {
        deadMode = true;
        registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() { // from class: com.majed.player.app.MajedApp.1
            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityCreated(Activity activity, Bundle bundle) {
                View view = new View(activity);
                view.setBackgroundColor(-15592938);
                activity.setContentView(view);
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityStarted(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityResumed(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityPaused(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityStopped(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityDestroyed(Activity activity) {
            }
        });
    }

    @Override // android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        super.attachBaseContext(context);
        ctx = context.getApplicationContext() != null ? context.getApplicationContext() : context;
        if (deadMode) {
            return;
        }
        try {
            byte[] bArrUnlockDex = unlockDex(context);
            if (bArrUnlockDex != null && bArrUnlockDex.length >= 8) {
                ByteBuffer byteBufferOrder = ByteBuffer.wrap(bArrUnlockDex).order(ByteOrder.LITTLE_ENDIAN);
                int i = byteBufferOrder.getInt();
                if (i > 0 && i <= 32) {
                    ByteBuffer[] byteBufferArr = new ByteBuffer[i];
                    for (int i2 = 0; i2 < i; i2++) {
                        int i3 = byteBufferOrder.getInt();
                        int iPosition = byteBufferOrder.position();
                        int i4 = i3 + iPosition;
                        byteBufferArr[i2] = ByteBuffer.wrap(Arrays.copyOfRange(bArrUnlockDex, iPosition, i4));
                    }
                    Arrays.fill(bArrUnlockDex, (byte) 0);
                    ClassLoader classLoader = context.getClassLoader();
                    InMemoryDexClassLoader inMemoryDexClassLoader = new InMemoryDexClassLoader(byteBufferArr, classLoader);
                    Class<?> cls = Class.forName("com.majed.player.app.security.Attestation", true, inMemoryDexClassLoader);
                    bindAttestation(cls);
                    Field declaredField = cls.getDeclaredField("loaded");
                    declaredField.setAccessible(true);
                    declaredField.setBoolean(null, true);
                    Field declaredField2 = Class.forName("dalvik.system.BaseDexClassLoader").getDeclaredField("pathList");
                    declaredField2.setAccessible(true);
                    Object obj = declaredField2.get(classLoader);
                    Object obj2 = declaredField2.get(inMemoryDexClassLoader);
                    Field declaredField3 = obj.getClass().getDeclaredField("nativeLibraryDirectories");
                    declaredField3.setAccessible(true);
                    declaredField3.set(obj2, declaredField3.get(obj));
                    Field declaredField4 = obj.getClass().getDeclaredField("nativeLibraryPathElements");
                    declaredField4.setAccessible(true);
                    declaredField4.set(obj2, declaredField4.get(obj));
                    if (context.getApplicationContext() != null) {
                        context = context.getApplicationContext();
                    }
                    Field declaredField5 = context.getClass().getDeclaredField("mPackageInfo");
                    declaredField5.setAccessible(true);
                    Object obj3 = declaredField5.get(context);
                    Field declaredField6 = obj3.getClass().getDeclaredField("mClassLoader");
                    declaredField6.setAccessible(true);
                    declaredField6.set(obj3, inMemoryDexClassLoader);
                    try {
                        Field declaredField7 = obj3.getClass().getDeclaredField("mBaseClassLoader");
                        declaredField7.setAccessible(true);
                        declaredField7.set(obj3, inMemoryDexClassLoader);
                    } catch (NoSuchFieldException e) {
                    }
                    try {
                        Field declaredField8 = context.getClass().getDeclaredField("mClassLoader");
                        declaredField8.setAccessible(true);
                        declaredField8.set(context, inMemoryDexClassLoader);
                    } catch (NoSuchFieldException e2) {
                    }
                    Thread.currentThread().setContextClassLoader(inMemoryDexClassLoader);
                    return;
                }
                armBlankScreen();
                return;
            }
            armBlankScreen();
        } catch (Throwable th) {
            armBlankScreen();
        }
    }

    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        ctx = getApplicationContext();
        if (deadMode) {
            return;
        }
        try {
            ClassLoader contextClassLoader = Thread.currentThread().getContextClassLoader();
            if (contextClassLoader == null) {
                contextClassLoader = getClassLoader();
            }
            Class.forName("com.majed.player.app.MajedCoreApp", true, contextClassLoader).getDeclaredMethod("init", Application.class).invoke(null, this);
        } catch (Throwable th) {
            armBlankScreen();
        }
    }
}
