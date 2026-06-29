.class Lcom/zyao89/view/zloading/ZLoadingDrawable$1;
.super Ljava/lang/Object;
.source "ZLoadingDrawable.java"

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/zyao89/view/zloading/ZLoadingDrawable;-><init>(Lcom/zyao89/view/zloading/ZLoadingBuilder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/zyao89/view/zloading/ZLoadingDrawable;


# direct methods
.method constructor <init>(Lcom/zyao89/view/zloading/ZLoadingDrawable;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable$1;->this$0:Lcom/zyao89/view/zloading/ZLoadingDrawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 29
    iget-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable$1;->this$0:Lcom/zyao89/view/zloading/ZLoadingDrawable;

    invoke-virtual {p1}, Lcom/zyao89/view/zloading/ZLoadingDrawable;->invalidateSelf()V

    return-void
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .locals 0

    .line 35
    iget-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable$1;->this$0:Lcom/zyao89/view/zloading/ZLoadingDrawable;

    invoke-virtual {p1, p2, p3, p4}, Lcom/zyao89/view/zloading/ZLoadingDrawable;->scheduleSelf(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .locals 0

    .line 41
    iget-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable$1;->this$0:Lcom/zyao89/view/zloading/ZLoadingDrawable;

    invoke-virtual {p1, p2}, Lcom/zyao89/view/zloading/ZLoadingDrawable;->unscheduleSelf(Ljava/lang/Runnable;)V

    return-void
.end method
