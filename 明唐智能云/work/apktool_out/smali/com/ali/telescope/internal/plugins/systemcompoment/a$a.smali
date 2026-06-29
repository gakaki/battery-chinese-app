.class public final Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;
.super Ljava/lang/Object;
.source "ActivityThreadData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/systemcompoment/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field private static b:Ljava/lang/reflect/Field;

.field private static c:Ljava/lang/reflect/Field;

.field private static d:Ljava/lang/reflect/Field;


# instance fields
.field public activityInfo:Landroid/content/pm/ActivityInfo;

.field public b:Landroid/app/Activity;

.field public intent:Landroid/content/Intent;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/Object;)Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 81
    :cond_0
    new-instance v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;-><init>()V

    .line 82
    sget-object v1, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->b:Ljava/lang/reflect/Field;

    if-nez v1, :cond_1

    :try_start_0
    const-string v1, "android.app.ActivityThread$ActivityClientRecord"

    .line 84
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "intent"

    .line 85
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->b:Ljava/lang/reflect/Field;

    const/4 v3, 0x1

    .line 86
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const-string v2, "activity"

    .line 87
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->c:Ljava/lang/reflect/Field;

    .line 88
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const-string v2, "activityInfo"

    .line 89
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->d:Ljava/lang/reflect/Field;

    .line 90
    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 95
    invoke-virtual {v1}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    .line 96
    invoke-static {v1}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception v1

    .line 92
    invoke-virtual {v1}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    .line 93
    invoke-static {v1}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/Throwable;)V

    .line 99
    :cond_1
    :goto_0
    sget-object v1, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->b:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_2

    .line 101
    :try_start_1
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->intent:Landroid/content/Intent;

    .line 102
    sget-object v1, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->c:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->b:Landroid/app/Activity;

    .line 103
    sget-object v1, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->d:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/ActivityInfo;

    iput-object p0, v0, Lcom/ali/telescope/internal/plugins/systemcompoment/a$a;->activityInfo:Landroid/content/pm/ActivityInfo;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    :catch_2
    move-exception p0

    .line 105
    invoke-virtual {p0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    :cond_2
    :goto_1
    return-object v0
.end method
