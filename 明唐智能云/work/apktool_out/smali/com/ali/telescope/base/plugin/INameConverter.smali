.class public interface abstract Lcom/ali/telescope/base/plugin/INameConverter;
.super Ljava/lang/Object;
.source "INameConverter.java"


# static fields
.field public static final DEFAULT_CONVERTR:Lcom/ali/telescope/base/plugin/INameConverter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    new-instance v0, Lcom/ali/telescope/base/plugin/INameConverter$1;

    invoke-direct {v0}, Lcom/ali/telescope/base/plugin/INameConverter$1;-><init>()V

    sput-object v0, Lcom/ali/telescope/base/plugin/INameConverter;->DEFAULT_CONVERTR:Lcom/ali/telescope/base/plugin/INameConverter;

    return-void
.end method


# virtual methods
.method public abstract convert(Landroid/app/Activity;)Ljava/lang/String;
.end method
