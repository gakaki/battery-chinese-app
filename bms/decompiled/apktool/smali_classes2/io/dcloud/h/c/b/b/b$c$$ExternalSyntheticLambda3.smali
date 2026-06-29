.class public final synthetic Lio/dcloud/h/c/b/b/b$c$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lio/dcloud/h/c/b/b/a;


# direct methods
.method public synthetic constructor <init>(Lio/dcloud/h/c/b/b/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/dcloud/h/c/b/b/b$c$$ExternalSyntheticLambda3;->f$0:Lio/dcloud/h/c/b/b/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/b/b/b$c$$ExternalSyntheticLambda3;->f$0:Lio/dcloud/h/c/b/b/a;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
