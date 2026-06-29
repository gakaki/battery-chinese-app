.class public Lcom/ali/telescope/internal/plugins/systemcompoment/b;
.super Ljava/lang/Object;
.source "HandlerCallbackHook.java"

# interfaces
.implements Landroid/os/Handler$Callback;
.implements Lcom/ali/telescope/internal/plugins/systemcompoment/d;


# instance fields
.field private a:Landroid/os/Handler$Callback;

.field private mActivities:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/IBinder;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mActivityThread:Ljava/lang/Object;

.field private mActivityThreadClass:Ljava/lang/Class;

.field private mApplication:Landroid/app/Application;

.field private mArgs1ForSomeArgs:Ljava/lang/reflect/Field;

.field private mConnectionField:Ljava/lang/reflect/Field;

.field private mHandler:Landroid/os/Handler;

.field private mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

.field private mOuterReceiverDispatcherField:Ljava/lang/reflect/Field;

.field private mOuterServiceDispatcherField:Ljava/lang/reflect/Field;

.field private mReceiverDispatcher_ArgsClz:Ljava/lang/Class;

.field private mReceiverField:Ljava/lang/reflect/Field;

.field private mServiceDispatcher_RunConnectionClz:Ljava/lang/Class;

.field private mServices:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/IBinder;",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation
.end field

.field private mSomeArgs:Ljava/lang/Class;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Landroid/os/Message;)Z
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->a:Landroid/os/Handler$Callback;

    if-eqz v0, :cond_0

    .line 259
    invoke-interface {v0, p1}, Landroid/os/Handler$Callback;->handleMessage(Landroid/os/Message;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 262
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    :cond_1
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public a(Landroid/app/Application;Lcom/ali/telescope/internal/plugins/systemcompoment/f;)Z
    .locals 4

    const-string v0, "HandlerCallback"

    .line 69
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mApplication:Landroid/app/Application;

    .line 70
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

    const/4 p1, 0x1

    const/4 p2, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    .line 74
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mActivityThreadClass:Ljava/lang/Class;

    const-string v1, "android.app.LoadedApk$ReceiverDispatcher$Args"

    .line 75
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mReceiverDispatcher_ArgsClz:Ljava/lang/Class;

    const-string v1, "android.app.LoadedApk$ReceiverDispatcher"

    .line 76
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mReceiver"

    .line 77
    invoke-static {v1, v2}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    iput-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mReceiverField:Ljava/lang/reflect/Field;

    .line 78
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mReceiverDispatcher_ArgsClz:Ljava/lang/Class;

    invoke-static {v2, v1}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Field;

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mOuterReceiverDispatcherField:Ljava/lang/reflect/Field;

    const-string v1, "android.app.LoadedApk$ServiceDispatcher$RunConnection"

    .line 80
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mServiceDispatcher_RunConnectionClz:Ljava/lang/Class;

    const-string v1, "android.app.LoadedApk$ServiceDispatcher"

    .line 81
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mConnection"

    .line 82
    invoke-static {v1, v2}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    iput-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mConnectionField:Ljava/lang/reflect/Field;

    .line 83
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mServiceDispatcher_RunConnectionClz:Ljava/lang/Class;

    invoke-static {v2, v1}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Field;

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mOuterServiceDispatcherField:Ljava/lang/reflect/Field;

    .line 85
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-le v1, v2, :cond_0

    const-string v1, "com.android.internal.os.SomeArgs"

    .line 86
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mSomeArgs:Ljava/lang/Class;

    const-string v2, "arg1"

    .line 87
    invoke-static {v1, v2}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mArgs1ForSomeArgs:Ljava/lang/reflect/Field;

    .line 90
    :cond_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mActivityThreadClass:Ljava/lang/Class;

    const-string v2, "currentActivityThread"

    new-array v3, p2, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 91
    invoke-virtual {v1, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const/4 v2, 0x0

    new-array v3, p2, [Ljava/lang/Object;

    .line 93
    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mActivityThread:Ljava/lang/Object;

    .line 95
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mActivityThreadClass:Ljava/lang/Class;

    const-string v2, "mH"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 96
    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 97
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mActivityThread:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    .line 99
    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mHandler:Landroid/os/Handler;

    .line 101
    const-class v1, Landroid/os/Handler;

    const-string v2, "mCallback"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 102
    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 103
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler$Callback;

    iput-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->a:Landroid/os/Handler$Callback;

    .line 105
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v1, "HOOK mH Handler success!"

    .line 107
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    new-array p1, p1, [Ljava/lang/String;

    .line 110
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HOOK mH Handler fail! "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, p2

    invoke-static {v0, p1}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 111
    invoke-static {v1}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getActivity(Landroid/os/IBinder;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;
    .locals 2

    .line 280
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mActivities:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 281
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mActivityThreadClass:Ljava/lang/Class;

    const-string v1, "mActivities"

    invoke-static {v0, v1}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 283
    :try_start_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mActivityThread:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mActivities:Ljava/util/Map;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 285
    invoke-static {v0}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    .line 288
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mActivities:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;

    move-result-object p1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method public getService(Landroid/os/IBinder;)Landroid/app/Service;
    .locals 2

    .line 268
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mServices:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 269
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mActivityThreadClass:Ljava/lang/Class;

    const-string v1, "mServices"

    invoke-static {v0, v1}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 271
    :try_start_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mActivityThread:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mServices:Ljava/util/Map;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 273
    invoke-static {v0}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    .line 276
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mServices:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Service;

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 8

    .line 127
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

    if-nez v0, :cond_0

    .line 128
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->a(Landroid/os/Message;)Z

    move-result p1

    return p1

    .line 131
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->av:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v1, :cond_1

    .line 132
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;

    move-result-object v0

    .line 133
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->intent:Landroid/content/Intent;

    .line 134
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mApplication:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v0

    .line 135
    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4

    .line 137
    :cond_1
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aA:I

    const-string v5, "Got Null Record !! "

    const-string v6, "HandlerCallback"

    if-eq v0, v1, :cond_e

    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aw:I

    if-eq v0, v1, :cond_e

    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->ax:I

    if-eq v0, v1, :cond_e

    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->az:I

    if-eq v0, v1, :cond_e

    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->ay:I

    if-ne v0, v1, :cond_2

    goto/16 :goto_2

    .line 159
    :cond_2
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aB:I

    if-ne v0, v1, :cond_4

    .line 160
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/IBinder;

    .line 161
    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->getActivity(Landroid/os/IBinder;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 163
    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->getActivity(Landroid/os/IBinder;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;

    move-result-object v0

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->intent:Landroid/content/Intent;

    .line 164
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4

    :cond_3
    new-array v0, v4, [Ljava/lang/String;

    .line 166
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p1, Landroid/os/Message;->what:I

    invoke-static {v7}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {v6, v0}, Lcom/ali/telescope/util/TelescopeLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 169
    :cond_4
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aD:I

    if-ne v0, v1, :cond_5

    .line 170
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;

    move-result-object v0

    .line 171
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->a:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    goto/16 :goto_4

    .line 173
    :cond_5
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aF:I

    const-string v5, "Got Null SERVICE !! "

    if-eq v0, v1, :cond_c

    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aG:I

    if-ne v0, v1, :cond_6

    goto/16 :goto_1

    .line 181
    :cond_6
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aE:I

    if-ne v0, v1, :cond_8

    .line 182
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$e;->a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$e;

    move-result-object v0

    .line 183
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$e;->token:Landroid/os/IBinder;

    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->getService(Landroid/os/IBinder;)Landroid/app/Service;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 185
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4

    :cond_7
    new-array v0, v4, [Ljava/lang/String;

    .line 187
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p1, Landroid/os/Message;->what:I

    invoke-static {v7}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {v6, v0}, Lcom/ali/telescope/util/TelescopeLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 189
    :cond_8
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aH:I

    if-ne v0, v1, :cond_a

    .line 190
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/IBinder;

    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->getService(Landroid/os/IBinder;)Landroid/app/Service;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 192
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4

    :cond_9
    new-array v0, v4, [Ljava/lang/String;

    .line 194
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p1, Landroid/os/Message;->what:I

    invoke-static {v7}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {v6, v0}, Lcom/ali/telescope/util/TelescopeLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 197
    :cond_a
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aC:I

    if-ne v0, v1, :cond_b

    .line 198
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$d;->a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$d;

    move-result-object v0

    .line 199
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$d;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4

    :cond_b
    :goto_0
    move-object v0, v2

    goto/16 :goto_4

    .line 174
    :cond_c
    :goto_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$b;->a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$b;

    move-result-object v0

    .line 175
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$b;->token:Landroid/os/IBinder;

    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->getService(Landroid/os/IBinder;)Landroid/app/Service;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 177
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_d
    new-array v0, v4, [Ljava/lang/String;

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p1, Landroid/os/Message;->what:I

    invoke-static {v7}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {v6, v0}, Lcom/ali/telescope/util/TelescopeLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 141
    :cond_e
    :goto_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-gt v0, v1, :cond_f

    .line 142
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/IBinder;

    goto :goto_3

    .line 145
    :cond_f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 147
    :try_start_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mArgs1ForSomeArgs:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 149
    invoke-static {v0}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    move-object v0, v2

    .line 152
    :goto_3
    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->getActivity(Landroid/os/IBinder;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 154
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->intent:Landroid/content/Intent;

    .line 155
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_10
    new-array v0, v4, [Ljava/lang/String;

    .line 157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p1, Landroid/os/Message;->what:I

    invoke-static {v7}, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->a(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {v6, v0}, Lcom/ali/telescope/util/TelescopeLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 205
    :goto_4
    iget v1, p1, Landroid/os/Message;->what:I

    .line 208
    iget v5, p1, Landroid/os/Message;->what:I

    if-nez v5, :cond_12

    .line 209
    invoke-virtual {p1}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mReceiverDispatcher_ArgsClz:Ljava/lang/Class;

    if-ne v5, v6, :cond_11

    .line 211
    :try_start_1
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mOuterReceiverDispatcherField:Ljava/lang/reflect/Field;

    invoke-virtual {p1}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 212
    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mReceiverField:Ljava/lang/reflect/Field;

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 213
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 215
    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aI:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    :catch_1
    move-exception v5

    .line 217
    invoke-static {v5}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    goto :goto_5

    .line 219
    :cond_11
    invoke-virtual {p1}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mServiceDispatcher_RunConnectionClz:Ljava/lang/Class;

    if-ne v5, v6, :cond_12

    .line 221
    :try_start_2
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mOuterServiceDispatcherField:Ljava/lang/reflect/Field;

    invoke-virtual {p1}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 222
    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mConnectionField:Ljava/lang/reflect/Field;

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 223
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 225
    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aJ:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catch_2
    move-exception v5

    .line 227
    invoke-static {v5}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    .line 233
    :cond_12
    :goto_5
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

    if-eqz v5, :cond_13

    if-eqz v0, :cond_13

    .line 234
    new-instance v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;

    invoke-direct {v2}, Lcom/ali/telescope/internal/plugins/systemcompoment/e;-><init>()V

    .line 236
    iput-object v0, v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->className:Ljava/lang/String;

    .line 237
    iput v3, v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->at:I

    .line 238
    iput v1, v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->what:I

    .line 239
    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v0

    iput-wide v0, v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->T:J

    .line 240
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

    invoke-interface {v0, v2}, Lcom/ali/telescope/internal/plugins/systemcompoment/f;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/e;)V

    .line 244
    :cond_13
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->a(Landroid/os/Message;)Z

    move-result p1

    .line 247
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

    if-eqz v0, :cond_14

    if-eqz v2, :cond_14

    .line 248
    iput v4, v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->at:I

    .line 249
    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v0

    iput-wide v0, v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->U:J

    .line 250
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;->mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

    invoke-interface {v0, v2}, Lcom/ali/telescope/internal/plugins/systemcompoment/f;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/e;)V

    :cond_14
    return p1
.end method
