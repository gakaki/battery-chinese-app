.class public Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;
.super Landroid/app/ActivityThread$H;
.source "FakeActivityThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "H"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "HandlerCallback"


# instance fields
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

.field private mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

.field private mOriginH:Landroid/os/Handler;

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

.field final synthetic this$0:Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread;


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread;Landroid/os/Handler;Landroid/app/Application;Ljava/lang/Object;Lcom/ali/telescope/internal/plugins/systemcompoment/f;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->this$0:Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread;

    invoke-direct {p0, p1}, Landroid/app/ActivityThread$H;-><init>(Landroid/app/ActivityThread;)V

    .line 70
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mOriginH:Landroid/os/Handler;

    .line 71
    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mApplication:Landroid/app/Application;

    .line 72
    iput-object p4, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mActivityThread:Ljava/lang/Object;

    .line 73
    iput-object p5, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

    :try_start_0
    const-string p1, "android.app.ActivityThread"

    .line 76
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mActivityThreadClass:Ljava/lang/Class;

    const-string p1, "android.app.LoadedApk$ReceiverDispatcher$Args"

    .line 77
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mReceiverDispatcher_ArgsClz:Ljava/lang/Class;

    const-string p1, "android.app.LoadedApk$ReceiverDispatcher"

    .line 78
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string p2, "mReceiver"

    .line 79
    invoke-static {p1, p2}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mReceiverField:Ljava/lang/reflect/Field;

    .line 80
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mReceiverDispatcher_ArgsClz:Ljava/lang/Class;

    invoke-static {p2, p1}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/reflect/Field;

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mOuterReceiverDispatcherField:Ljava/lang/reflect/Field;

    const-string p1, "android.app.LoadedApk$ServiceDispatcher$RunConnection"

    .line 82
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mServiceDispatcher_RunConnectionClz:Ljava/lang/Class;

    const-string p1, "android.app.LoadedApk$ServiceDispatcher"

    .line 83
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string p3, "mConnection"

    .line 84
    invoke-static {p1, p3}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p3

    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mConnectionField:Ljava/lang/reflect/Field;

    .line 85
    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mServiceDispatcher_RunConnectionClz:Ljava/lang/Class;

    invoke-static {p3, p1}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/reflect/Field;

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mOuterServiceDispatcherField:Ljava/lang/reflect/Field;

    .line 87
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x17

    if-le p1, p2, :cond_0

    const-string p1, "com.android.internal.os.SomeArgs"

    .line 88
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mSomeArgs:Ljava/lang/Class;

    const-string p2, "arg1"

    .line 89
    invoke-static {p1, p2}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mArgs1ForSomeArgs:Ljava/lang/reflect/Field;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 93
    invoke-static {p1}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public dispatchMessage(Landroid/os/Message;)V
    .locals 8

    .line 100
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

    if-nez v0, :cond_0

    .line 101
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mOriginH:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    return-void

    .line 108
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->av:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v1, :cond_1

    .line 109
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;

    move-result-object v0

    .line 110
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->intent:Landroid/content/Intent;

    .line 111
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mApplication:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v0

    .line 112
    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4

    .line 114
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

    .line 136
    :cond_2
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aB:I

    if-ne v0, v1, :cond_4

    .line 137
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/IBinder;

    .line 138
    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->getActivity(Landroid/os/IBinder;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 140
    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->getActivity(Landroid/os/IBinder;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;

    move-result-object v0

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->intent:Landroid/content/Intent;

    .line 141
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4

    :cond_3
    new-array v0, v4, [Ljava/lang/String;

    .line 143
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

    .line 146
    :cond_4
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aD:I

    if-ne v0, v1, :cond_5

    .line 147
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;

    move-result-object v0

    .line 148
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->a:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    goto/16 :goto_4

    .line 150
    :cond_5
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aF:I

    const-string v5, "Got Null SERVICE !! "

    if-eq v0, v1, :cond_c

    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aG:I

    if-ne v0, v1, :cond_6

    goto/16 :goto_1

    .line 158
    :cond_6
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aE:I

    if-ne v0, v1, :cond_8

    .line 159
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$e;->a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$e;

    move-result-object v0

    .line 160
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$e;->token:Landroid/os/IBinder;

    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->getService(Landroid/os/IBinder;)Landroid/app/Service;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 162
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4

    :cond_7
    new-array v0, v4, [Ljava/lang/String;

    .line 164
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

    .line 166
    :cond_8
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aH:I

    if-ne v0, v1, :cond_a

    .line 167
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/IBinder;

    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->getService(Landroid/os/IBinder;)Landroid/app/Service;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 169
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_4

    :cond_9
    new-array v0, v4, [Ljava/lang/String;

    .line 171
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

    .line 174
    :cond_a
    iget v0, p1, Landroid/os/Message;->what:I

    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aC:I

    if-ne v0, v1, :cond_b

    .line 175
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$d;->a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$d;

    move-result-object v0

    .line 176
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

    .line 151
    :cond_c
    :goto_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$b;->a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$b;

    move-result-object v0

    .line 152
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$b;->token:Landroid/os/IBinder;

    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->getService(Landroid/os/IBinder;)Landroid/app/Service;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 154
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_d
    new-array v0, v4, [Ljava/lang/String;

    .line 156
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

    .line 118
    :cond_e
    :goto_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-gt v0, v1, :cond_f

    .line 119
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/IBinder;

    goto :goto_3

    .line 122
    :cond_f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 124
    :try_start_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mArgs1ForSomeArgs:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 126
    invoke-static {v0}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    move-object v0, v2

    .line 129
    :goto_3
    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->getActivity(Landroid/os/IBinder;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 131
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->intent:Landroid/content/Intent;

    .line 132
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_10
    new-array v0, v4, [Ljava/lang/String;

    .line 134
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

    .line 182
    :goto_4
    iget v1, p1, Landroid/os/Message;->what:I

    .line 185
    iget v5, p1, Landroid/os/Message;->what:I

    if-nez v5, :cond_12

    .line 186
    invoke-virtual {p1}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mReceiverDispatcher_ArgsClz:Ljava/lang/Class;

    if-ne v5, v6, :cond_11

    .line 188
    :try_start_1
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mOuterReceiverDispatcherField:Ljava/lang/reflect/Field;

    invoke-virtual {p1}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 189
    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mReceiverField:Ljava/lang/reflect/Field;

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 190
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 192
    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aI:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    :catch_1
    move-exception v5

    .line 194
    invoke-static {v5}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    goto :goto_5

    .line 196
    :cond_11
    invoke-virtual {p1}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mServiceDispatcher_RunConnectionClz:Ljava/lang/Class;

    if-ne v5, v6, :cond_12

    .line 198
    :try_start_2
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mOuterServiceDispatcherField:Ljava/lang/reflect/Field;

    invoke-virtual {p1}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 199
    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mConnectionField:Ljava/lang/reflect/Field;

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 200
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 202
    sget v1, Lcom/ali/telescope/internal/plugins/systemcompoment/g;->aJ:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catch_2
    move-exception v5

    .line 204
    invoke-static {v5}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    .line 210
    :cond_12
    :goto_5
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

    if-eqz v5, :cond_13

    if-eqz v0, :cond_13

    .line 211
    new-instance v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;

    invoke-direct {v2}, Lcom/ali/telescope/internal/plugins/systemcompoment/e;-><init>()V

    .line 213
    iput-object v0, v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->className:Ljava/lang/String;

    .line 214
    iput v3, v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->at:I

    .line 215
    iput v1, v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->what:I

    .line 216
    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v0

    iput-wide v0, v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->T:J

    .line 217
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

    invoke-interface {v0, v2}, Lcom/ali/telescope/internal/plugins/systemcompoment/f;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/e;)V

    .line 221
    :cond_13
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mOriginH:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    .line 224
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

    if-eqz p1, :cond_14

    if-eqz v2, :cond_14

    .line 225
    iput v4, v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->at:I

    .line 226
    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v0

    iput-wide v0, v2, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->U:J

    .line 227
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mMessageDispatchListener:Lcom/ali/telescope/internal/plugins/systemcompoment/f;

    invoke-interface {p1, v2}, Lcom/ali/telescope/internal/plugins/systemcompoment/f;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/e;)V

    :cond_14
    return-void
.end method

.method public getActivity(Landroid/os/IBinder;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;
    .locals 2

    .line 246
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mActivities:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 247
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mActivityThreadClass:Ljava/lang/Class;

    const-string v1, "mActivities"

    invoke-static {v0, v1}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 249
    :try_start_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mActivityThread:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mActivities:Ljava/util/Map;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 251
    invoke-static {v0}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    .line 254
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mActivities:Ljava/util/Map;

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

    .line 234
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mServices:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 235
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mActivityThreadClass:Ljava/lang/Class;

    const-string v1, "mServices"

    invoke-static {v0, v1}, Lcom/ali/telescope/util/f;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 237
    :try_start_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mActivityThread:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mServices:Ljava/util/Map;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 239
    invoke-static {v0}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    .line 242
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/FakeActivityThread$FakeActivityThread$H;->mServices:Ljava/util/Map;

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
