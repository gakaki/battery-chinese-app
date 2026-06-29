.class public final Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;
.super Ljava/lang/Object;
.source "ActivityThreadData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/systemcompoment/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# static fields
.field private static b:Ljava/lang/reflect/Field;

.field private static e:Ljava/lang/reflect/Field;

.field private static f:Ljava/lang/reflect/Field;


# instance fields
.field public a:Landroid/content/pm/ServiceInfo;

.field public intent:Landroid/content/Intent;

.field public token:Landroid/os/IBinder;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 125
    :cond_0
    new-instance v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;-><init>()V

    .line 126
    sget-object v1, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->b:Ljava/lang/reflect/Field;

    if-nez v1, :cond_1

    :try_start_0
    const-string v1, "android.app.ActivityThread$CreateServiceData"

    .line 128
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "intent"

    .line 129
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->b:Ljava/lang/reflect/Field;

    const/4 v3, 0x1

    .line 130
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const-string v2, "token"

    .line 131
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->e:Ljava/lang/reflect/Field;

    .line 132
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const-string v2, "info"

    .line 133
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->f:Ljava/lang/reflect/Field;

    .line 134
    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 139
    invoke-virtual {v1}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    .line 140
    invoke-static {v1}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception v1

    .line 136
    invoke-virtual {v1}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    .line 137
    invoke-static {v1}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    .line 143
    :cond_1
    :goto_0
    sget-object v1, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->b:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_2

    .line 145
    :try_start_1
    sget-object v1, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->e:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->token:Landroid/os/IBinder;

    .line 146
    sget-object v1, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->f:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ServiceInfo;

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->a:Landroid/content/pm/ServiceInfo;

    .line 147
    sget-object v1, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->b:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Intent;

    iput-object p0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$c;->intent:Landroid/content/Intent;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    :catch_2
    move-exception p0

    .line 149
    invoke-virtual {p0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    :cond_2
    :goto_1
    return-object v0
.end method
