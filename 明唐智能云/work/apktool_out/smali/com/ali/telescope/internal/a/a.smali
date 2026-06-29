.class public Lcom/ali/telescope/internal/a/a;
.super Ljava/lang/Object;
.source "DataManagerProxy.java"

# interfaces
.implements Lcom/ali/telescope/internal/a/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/a/a$a;
    }
.end annotation


# instance fields
.field private a:Lcom/ali/telescope/internal/a/b;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lcom/ali/telescope/internal/a/a;->a:Lcom/ali/telescope/internal/a/b;

    return-void
.end method

.method synthetic constructor <init>(Lcom/ali/telescope/internal/a/a$1;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Lcom/ali/telescope/internal/a/a;-><init>()V

    return-void
.end method

.method public static a()Lcom/ali/telescope/internal/a/a;
    .locals 1

    .line 15
    sget-object v0, Lcom/ali/telescope/internal/a/a$a;->a:Lcom/ali/telescope/internal/a/a;

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/ali/telescope/internal/a/a;->a:Lcom/ali/telescope/internal/a/b;

    if-eqz v0, :cond_0

    .line 37
    invoke-interface {v0, p1, p2, p3}, Lcom/ali/telescope/internal/a/b;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/ali/telescope/internal/a/a;->a:Lcom/ali/telescope/internal/a/b;

    if-eqz v0, :cond_0

    .line 30
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/ali/telescope/internal/a/b;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
