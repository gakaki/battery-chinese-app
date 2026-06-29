.class public Lcom/ali/telescope/interfaces/ErrReporter;
.super Ljava/lang/Object;
.source "ErrReporter.java"


# instance fields
.field public aggregationType:Ljava/lang/String;

.field public arg1:Ljava/lang/String;

.field public arg2:Ljava/lang/String;

.field public arg3:Ljava/lang/String;

.field public args:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public errorAggregationCode:Ljava/lang/String;

.field public errorDetail:Ljava/lang/String;

.field public errorId:Ljava/lang/String;

.field public errorType:Ljava/lang/String;

.field public thread:Ljava/lang/Thread;

.field public throwable:Ljava/lang/Throwable;

.field public version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
