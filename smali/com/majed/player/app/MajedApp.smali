###### Class com.majed.player.app.MajedApp (com.majed.player.app.MajedApp)
.class public Lcom/majed/player/app/MajedApp;
.super Landroid/app/Application;
.source "MajedApp.java"


# static fields
.field private static ctx:Landroid/content/Context;

.field private static deadMode:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    const/4 v0, 0x0

    sput-boolean v0, Lcom/majed/player/app/MajedApp;->deadMode:Z

    .line 19
    :try_start_3
    const-string v0, "firebase_crash_monitor"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_9

    goto :goto_d

    :catchall_9
    move-exception v0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/majed/player/app/MajedApp;->deadMode:Z

    .line 20
    :goto_d
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method private armBlankScreen()V
    .registers 2

    .line 30
    const/4 v0, 0x1

    sput-boolean v0, Lcom/majed/player/app/MajedApp;->deadMode:Z

    .line 31
    new-instance v0, Lcom/majed/player/app/MajedApp$1;

    invoke-direct {v0, p0}, Lcom/majed/player/app/MajedApp$1;-><init>(Lcom/majed/player/app/MajedApp;)V

    invoke-virtual {p0, v0}, Lcom/majed/player/app/MajedApp;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 44
    return-void
.end method

.method private static native bindAttestation(Ljava/lang/Class;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation
.end method

.method public static context()Landroid/content/Context;
    .registers 1

    .line 26
    sget-object v0, Lcom/majed/player/app/MajedApp;->ctx:Landroid/content/Context;

    return-object v0
.end method

.method private static native unlockDex(Landroid/content/Context;)[B
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .registers 11

    .line 48
    const-string v0, "mClassLoader"

    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    .line 49
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_10

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_11

    :cond_10
    move-object v1, p1

    :goto_11
    sput-object v1, Lcom/majed/player/app/MajedApp;->ctx:Landroid/content/Context;

    .line 50
    sget-boolean v1, Lcom/majed/player/app/MajedApp;->deadMode:Z

    if-eqz v1, :cond_18

    return-void

    .line 52
    :cond_18
    :try_start_18
    invoke-static {p1}, Lcom/majed/player/app/MajedApp;->unlockDex(Landroid/content/Context;)[B

    move-result-object v1

    .line 53
    if-eqz v1, :cond_116

    array-length v2, v1

    const/16 v3, 0x8

    if-ge v2, v3, :cond_25

    goto/16 :goto_116

    .line 57
    :cond_25
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 58
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    .line 59
    if-lez v3, :cond_112

    const/16 v4, 0x20

    if-le v3, v4, :cond_3b

    goto/16 :goto_112

    .line 63
    :cond_3b
    new-array v4, v3, [Ljava/nio/ByteBuffer;

    .line 64
    const/4 v5, 0x0

    move v6, v5

    :goto_3f
    if-ge v6, v3, :cond_5d

    .line 65
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    .line 66
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v8

    .line 67
    add-int/2addr v7, v8

    invoke-static {v1, v8, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    .line 68
    invoke-static {v8}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v8

    aput-object v8, v4, v6

    .line 69
    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v7

    check-cast v7, Ljava/nio/ByteBuffer;

    .line 64
    add-int/lit8 v6, v6, 0x1

    goto :goto_3f

    .line 71
    :cond_5d
    invoke-static {v1, v5}, Ljava/util/Arrays;->fill([BB)V

    .line 73
    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 74
    new-instance v2, Ldalvik/system/InMemoryDexClassLoader;

    invoke-direct {v2, v4, v1}, Ldalvik/system/InMemoryDexClassLoader;-><init>([Ljava/nio/ByteBuffer;Ljava/lang/ClassLoader;)V

    .line 76
    const-string v3, "com.majed.player.app.security.Attestation"

    const/4 v4, 0x1

    invoke-static {v3, v4, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 77
    invoke-static {v3}, Lcom/majed/player/app/MajedApp;->bindAttestation(Ljava/lang/Class;)V

    .line 78
    const-string v5, "loaded"

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 79
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 80
    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 82
    const-string v3, "dalvik.system.BaseDexClassLoader"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v5, "pathList"

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 83
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 84
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 85
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 87
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "nativeLibraryDirectories"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 88
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 89
    invoke-virtual {v5, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 91
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "nativeLibraryPathElements"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 92
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 93
    invoke-virtual {v5, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v3, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 95
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_c9

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 96
    :cond_c9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "mPackageInfo"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 97
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 98
    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 100
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 101
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 102
    invoke-virtual {v3, v1, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_e8
    .catchall {:try_start_18 .. :try_end_e8} :catchall_11a

    .line 104
    :try_start_e8
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "mBaseClassLoader"

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v3, v1, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_f8
    .catch Ljava/lang/NoSuchFieldException; {:try_start_e8 .. :try_end_f8} :catch_f9
    .catchall {:try_start_e8 .. :try_end_f8} :catchall_11a

    goto :goto_fa

    :catch_f9
    move-exception v1

    .line 105
    :goto_fa
    :try_start_fa
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p1, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_108
    .catch Ljava/lang/NoSuchFieldException; {:try_start_fa .. :try_end_108} :catch_109
    .catchall {:try_start_fa .. :try_end_108} :catchall_11a

    goto :goto_10a

    :catch_109
    move-exception p1

    .line 107
    :goto_10a
    :try_start_10a
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/Thread;->setContextClassLoader(Ljava/lang/ClassLoader;)V

    .line 110
    goto :goto_11e

    .line 60
    :cond_112
    :goto_112
    invoke-direct {p0}, Lcom/majed/player/app/MajedApp;->armBlankScreen()V

    .line 61
    return-void

    .line 54
    :cond_116
    :goto_116
    invoke-direct {p0}, Lcom/majed/player/app/MajedApp;->armBlankScreen()V
    :try_end_119
    .catchall {:try_start_10a .. :try_end_119} :catchall_11a

    .line 55
    return-void

    .line 108
    :catchall_11a
    move-exception p1

    .line 109
    invoke-direct {p0}, Lcom/majed/player/app/MajedApp;->armBlankScreen()V

    .line 111
    :goto_11e
    return-void
.end method

.method public onCreate()V
    .registers 6

    .line 115
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 116
    invoke-virtual {p0}, Lcom/majed/player/app/MajedApp;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/majed/player/app/MajedApp;->ctx:Landroid/content/Context;

    .line 117
    sget-boolean v0, Lcom/majed/player/app/MajedApp;->deadMode:Z

    if-eqz v0, :cond_e

    return-void

    .line 119
    :cond_e
    :try_start_e
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 120
    const-string v1, "com.majed.player.app.MajedCoreApp"

    if-eqz v0, :cond_1b

    goto :goto_1f

    :cond_1b
    invoke-virtual {p0}, Lcom/majed/player/app/MajedApp;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    :goto_1f
    const/4 v2, 0x1

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 121
    const-string v1, "init"

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/app/Application;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_39
    .catchall {:try_start_e .. :try_end_39} :catchall_3a

    .line 124
    goto :goto_3e

    .line 122
    :catchall_3a
    move-exception v0

    .line 123
    invoke-direct {p0}, Lcom/majed/player/app/MajedApp;->armBlankScreen()V

    .line 125
    :goto_3e
    return-void
.end method

###### Class com.majed.player.app.MajedApp.AnonymousClass1 (com.majed.player.app.MajedApp$1)
.class Lcom/majed/player/app/MajedApp$1;
.super Ljava/lang/Object;
.source "MajedApp.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/majed/player/app/MajedApp;->armBlankScreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/majed/player/app/MajedApp;


# direct methods
.method constructor <init>(Lcom/majed/player/app/MajedApp;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 31
    iput-object p1, p0, Lcom/majed/player/app/MajedApp$1;->this$0:Lcom/majed/player/app/MajedApp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 4

    .line 33
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 34
    const v0, -0xededea

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 35
    invoke-virtual {p1, p2}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 36
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    .line 42
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    .line 39
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    .line 38
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .line 41
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    .line 37
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    .line 40
    return-void
.end method
