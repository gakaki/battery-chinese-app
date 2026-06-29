.class Lio/dcloud/feature/ui/nativeui/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;
.implements Lio/dcloud/common/DHInterface/ISysEventListener;
.implements Lio/dcloud/common/util/EventDispatchManager$ActivityEventDispatchListener;


# static fields
.field public static final a:Ljava/lang/String; = "c"


# instance fields
.field private A:I

.field private B:I

.field private C:Z

.field private D:J

.field private E:Ljava/lang/String;

.field private F:I

.field private G:Ljava/lang/String;

.field private H:Landroid/graphics/drawable/AnimationDrawable;

.field private I:Landroid/graphics/Bitmap;

.field private J:I

.field private K:I

.field private L:I

.field M:Landroid/widget/LinearLayout;

.field private b:Landroid/app/Activity;

.field private c:Lio/dcloud/feature/ui/nativeui/NativeUIFeatureImpl;

.field private d:Lio/dcloud/common/DHInterface/IWebview;

.field private e:Lio/dcloud/common/DHInterface/IApp;

.field private f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Landroid/widget/PopupWindow;

.field private j:Landroid/widget/TextView;

.field private k:Landroid/view/View;

.field private l:Landroid/widget/ProgressBar;

.field private m:Landroid/widget/ImageView;

.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;

.field private p:Landroid/widget/LinearLayout;

.field private q:Ljava/lang/String;

.field private r:Ljava/lang/String;

.field private s:Z

.field private t:Ljava/lang/String;

.field private u:Ljava/lang/String;

.field private v:I

.field private w:I

.field private x:I

.field private y:Landroid/view/View;

.field private z:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Lio/dcloud/feature/ui/nativeui/NativeUIFeatureImpl;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "close"

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->h:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/feature/ui/nativeui/c;->s:Z

    const/high16 v1, -0x4e000000

    iput v1, p0, Lio/dcloud/feature/ui/nativeui/c;->x:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lio/dcloud/feature/ui/nativeui/c;->C:Z

    const/4 v2, -0x1

    iput v2, p0, Lio/dcloud/feature/ui/nativeui/c;->F:I

    const/4 v2, -0x2

    iput v2, p0, Lio/dcloud/feature/ui/nativeui/c;->K:I

    iput v2, p0, Lio/dcloud/feature/ui/nativeui/c;->L:I

    iput-object p1, p0, Lio/dcloud/feature/ui/nativeui/c;->c:Lio/dcloud/feature/ui/nativeui/NativeUIFeatureImpl;

    iput-object p2, p0, Lio/dcloud/feature/ui/nativeui/c;->d:Lio/dcloud/common/DHInterface/IWebview;

    .line 42
    invoke-interface {p2}, Lio/dcloud/common/DHInterface/IWebview;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/ui/nativeui/c;->e:Lio/dcloud/common/DHInterface/IApp;

    iput-object p5, p0, Lio/dcloud/feature/ui/nativeui/c;->f:Ljava/lang/String;

    iput-object p6, p0, Lio/dcloud/feature/ui/nativeui/c;->b:Landroid/app/Activity;

    .line 46
    instance-of p1, p6, Lio/dcloud/PandoraEntryActivity;

    if-eqz p1, :cond_0

    .line 47
    invoke-interface {p2}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object p1

    check-cast p1, Lio/dcloud/common/adapter/ui/AdaFrameItem;

    .line 48
    invoke-virtual {p1}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->obtainMainView()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/ui/nativeui/c;->y:Landroid/view/View;

    goto :goto_0

    :cond_0
    const p1, 0x1020002

    .line 50
    invoke-virtual {p6, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/ui/nativeui/c;->y:Landroid/view/View;

    :goto_0
    iget-object p1, p0, Lio/dcloud/feature/ui/nativeui/c;->e:Lio/dcloud/common/DHInterface/IApp;

    .line 52
    invoke-interface {p1, v1}, Lio/dcloud/common/DHInterface/IAppInfo;->getInt(I)I

    move-result p1

    iput p1, p0, Lio/dcloud/feature/ui/nativeui/c;->z:I

    iget-object p1, p0, Lio/dcloud/feature/ui/nativeui/c;->e:Lio/dcloud/common/DHInterface/IApp;

    .line 53
    invoke-interface {p1, v0}, Lio/dcloud/common/DHInterface/IAppInfo;->getInt(I)I

    move-result p1

    iput p1, p0, Lio/dcloud/feature/ui/nativeui/c;->A:I

    .line 54
    invoke-direct {p0, p2, p4}, Lio/dcloud/feature/ui/nativeui/c;->a(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;)V

    .line 55
    invoke-direct {p0}, Lio/dcloud/feature/ui/nativeui/c;->b()V

    iget-object p1, p0, Lio/dcloud/feature/ui/nativeui/c;->p:Landroid/widget/LinearLayout;

    .line 56
    invoke-direct {p0, p1}, Lio/dcloud/feature/ui/nativeui/c;->a(Landroid/view/View;)V

    .line 57
    invoke-direct {p0, p3}, Lio/dcloud/feature/ui/nativeui/c;->a(Ljava/lang/String;)V

    .line 58
    invoke-direct {p0}, Lio/dcloud/feature/ui/nativeui/c;->d()V

    return-void
.end method

.method private a(I)I
    .locals 2

    iget v0, p0, Lio/dcloud/feature/ui/nativeui/c;->z:I

    iget v1, p0, Lio/dcloud/feature/ui/nativeui/c;->A:I

    .line 108
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Lio/dcloud/feature/ui/nativeui/c;->v:I

    sub-int/2addr v0, v1

    sub-int/2addr v0, v1

    if-lez v0, :cond_0

    if-le p1, v0, :cond_0

    .line 110
    div-int/2addr p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    return p1
.end method

.method private a(Landroid/view/View;)V
    .locals 1

    .line 94
    sget v0, Lio/dcloud/feature/ui/nativeui/NativeUIR;->ID_TEXT_LOADING_DCLOUD:I

    .line 95
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    .line 96
    sget v0, Lio/dcloud/feature/ui/nativeui/NativeUIR;->ID_PROGRESSBAR_LOADING_DCLOUD:I

    .line 97
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->l:Landroid/widget/ProgressBar;

    .line 98
    sget v0, Lio/dcloud/feature/ui/nativeui/NativeUIR;->ID_IMAGE_LOADING_DCLOUD:I

    .line 99
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->m:Landroid/widget/ImageView;

    .line 100
    sget v0, Lio/dcloud/feature/ui/nativeui/NativeUIR;->ID_WAITING_SEPARATOR_DCLOUD:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/ui/nativeui/c;->k:Landroid/view/View;

    return-void
.end method

.method private a(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;)V
    .locals 6

    const-string v0, "background"

    .line 2
    invoke-static {p2, v0}, Lio/dcloud/common/util/JSONUtil;->isNull(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 3
    invoke-static {p2, v0}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->stringToColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lio/dcloud/feature/ui/nativeui/c;->x:I

    :cond_0
    const-string v0, "modal"

    .line 7
    invoke-static {p2, v0}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 9
    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "false"

    .line 10
    invoke-static {v1, v0}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/feature/ui/nativeui/c;->s:Z

    .line 13
    :cond_1
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getScale()F

    move-result p1

    const-string v0, "round"

    .line 15
    invoke-static {p2, v0}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p1

    float-to-int v0, v0

    iput v0, p0, Lio/dcloud/feature/ui/nativeui/c;->B:I

    const-string v0, "padlock"

    .line 17
    invoke-static {p2, v0}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 19
    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lio/dcloud/feature/ui/nativeui/c;->C:Z

    .line 20
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    or-int/2addr v0, v1

    iput-boolean v0, p0, Lio/dcloud/feature/ui/nativeui/c;->C:Z

    :cond_2
    const-string v0, "width"

    .line 24
    invoke-static {p2, v0}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lio/dcloud/feature/ui/nativeui/c;->z:I

    iget v2, p0, Lio/dcloud/feature/ui/nativeui/c;->K:I

    .line 25
    invoke-static {v0, v1, v2, p1}, Lio/dcloud/common/util/PdrUtil;->convertToScreenInt(Ljava/lang/String;IIF)I

    move-result v0

    iput v0, p0, Lio/dcloud/feature/ui/nativeui/c;->K:I

    const-string v0, "height"

    .line 29
    invoke-static {p2, v0}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lio/dcloud/feature/ui/nativeui/c;->A:I

    iget v3, p0, Lio/dcloud/feature/ui/nativeui/c;->L:I

    .line 30
    invoke-static {v1, v2, v3, p1}, Lio/dcloud/common/util/PdrUtil;->convertToScreenInt(Ljava/lang/String;IIF)I

    move-result v1

    iput v1, p0, Lio/dcloud/feature/ui/nativeui/c;->L:I

    const-string v1, "back"

    .line 34
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 36
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    iput-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->h:Ljava/lang/String;

    :cond_3
    const-string v1, "style"

    .line 39
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->t:Ljava/lang/String;

    const-string v1, "color"

    .line 42
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->isNull(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 43
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->n:Ljava/lang/String;

    :cond_4
    const-string v1, "paddin"

    .line 48
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->q:Ljava/lang/String;

    const-string v1, "padding"

    .line 50
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->isNull(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_6

    .line 51
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x25

    .line 53
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_5

    iget v2, p0, Lio/dcloud/feature/ui/nativeui/c;->z:I

    iget v4, p0, Lio/dcloud/feature/ui/nativeui/c;->v:I

    .line 54
    invoke-static {v1, v2, v4, p1}, Lio/dcloud/common/util/PdrUtil;->convertToScreenInt(Ljava/lang/String;IIF)I

    move-result v2

    iput v2, p0, Lio/dcloud/feature/ui/nativeui/c;->v:I

    iget v2, p0, Lio/dcloud/feature/ui/nativeui/c;->A:I

    iget v4, p0, Lio/dcloud/feature/ui/nativeui/c;->w:I

    .line 56
    invoke-static {v1, v2, v4, p1}, Lio/dcloud/common/util/PdrUtil;->convertToScreenInt(Ljava/lang/String;IIF)I

    move-result v1

    iput v1, p0, Lio/dcloud/feature/ui/nativeui/c;->w:I

    goto :goto_0

    :cond_5
    iget v2, p0, Lio/dcloud/feature/ui/nativeui/c;->z:I

    iget v4, p0, Lio/dcloud/feature/ui/nativeui/c;->w:I

    .line 59
    invoke-static {v1, v2, v4, p1}, Lio/dcloud/common/util/PdrUtil;->convertToScreenInt(Ljava/lang/String;IIF)I

    move-result v1

    iput v1, p0, Lio/dcloud/feature/ui/nativeui/c;->w:I

    iput v1, p0, Lio/dcloud/feature/ui/nativeui/c;->v:I

    goto :goto_0

    :cond_6
    iget v1, p0, Lio/dcloud/feature/ui/nativeui/c;->z:I

    const-string v2, "3%"

    .line 63
    invoke-static {v2, v1, v3}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;II)I

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/ui/nativeui/c;->q:Ljava/lang/String;

    iget v4, p0, Lio/dcloud/feature/ui/nativeui/c;->z:I

    .line 64
    invoke-static {v2, v4, v1}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;II)I

    move-result v1

    iput v1, p0, Lio/dcloud/feature/ui/nativeui/c;->w:I

    iput v1, p0, Lio/dcloud/feature/ui/nativeui/c;->v:I

    :goto_0
    const-string v1, "textalign"

    .line 68
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->isNull(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 69
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->o:Ljava/lang/String;

    :cond_7
    const-string v1, "loading"

    .line 75
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_8

    const-string v2, "display"

    .line 79
    invoke-static {v1, v2}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lio/dcloud/feature/ui/nativeui/c;->r:Ljava/lang/String;

    const-string v2, "interval"

    .line 81
    invoke-static {v1, v2}, Lio/dcloud/common/util/JSONUtil;->getLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, p0, Lio/dcloud/feature/ui/nativeui/c;->D:J

    const-string v2, "icon"

    .line 82
    invoke-static {v1, v2}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lio/dcloud/feature/ui/nativeui/c;->E:Ljava/lang/String;

    .line 83
    invoke-static {v1, v0}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lio/dcloud/feature/ui/nativeui/c;->z:I

    const/4 v4, -0x1

    invoke-static {v0, v2, v4, p1}, Lio/dcloud/common/util/PdrUtil;->convertToScreenInt(Ljava/lang/String;IIF)I

    move-result v0

    iput v0, p0, Lio/dcloud/feature/ui/nativeui/c;->F:I

    const-string v0, "type"

    .line 84
    invoke-static {v1, v0}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->u:Ljava/lang/String;

    :cond_8
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->E:Ljava/lang/String;

    .line 88
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->E:Ljava/lang/String;

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->G:Ljava/lang/String;

    :cond_9
    const-string v0, "size"

    .line 92
    invoke-static {p2, v0}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget v0, p0, Lio/dcloud/feature/ui/nativeui/c;->z:I

    .line 93
    invoke-static {p2, v0, v3, p1}, Lio/dcloud/common/util/PdrUtil;->convertToScreenInt(Ljava/lang/String;IIF)I

    move-result p1

    iput p1, p0, Lio/dcloud/feature/ui/nativeui/c;->J:I

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 0

    .line 101
    invoke-direct {p0}, Lio/dcloud/feature/ui/nativeui/c;->f()V

    .line 102
    invoke-direct {p0}, Lio/dcloud/feature/ui/nativeui/c;->j()V

    .line 103
    invoke-direct {p0}, Lio/dcloud/feature/ui/nativeui/c;->h()V

    .line 104
    invoke-direct {p0}, Lio/dcloud/feature/ui/nativeui/c;->g()V

    .line 105
    invoke-virtual {p0, p1}, Lio/dcloud/feature/ui/nativeui/c;->b(Ljava/lang/String;)V

    .line 106
    invoke-direct {p0}, Lio/dcloud/feature/ui/nativeui/c;->e()V

    .line 107
    invoke-direct {p0}, Lio/dcloud/feature/ui/nativeui/c;->i()V

    return-void
.end method

.method static synthetic a(Lio/dcloud/feature/ui/nativeui/c;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lio/dcloud/feature/ui/nativeui/c;->s:Z

    return p0
.end method

.method private a(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x400

    new-array v1, v1, [B

    .line 114
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    .line 115
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 117
    :cond_0
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 118
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 119
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1
.end method

.method static synthetic b(Lio/dcloud/feature/ui/nativeui/c;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lio/dcloud/feature/ui/nativeui/c;->h:Ljava/lang/String;

    return-object p0
.end method

.method private b()V
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->b:Landroid/app/Activity;

    const-string v1, "layout_inflater"

    .line 3
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 4
    sget v1, Lio/dcloud/feature/ui/nativeui/NativeUIR;->LAYOUT_DIALOG_LAYOUT_LOADING_DCLOUD:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->M:Landroid/widget/LinearLayout;

    .line 6
    sget v1, Lio/dcloud/feature/ui/nativeui/NativeUIR;->DCLOUD_LOADING_LAYOUT_ROOT:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->p:Landroid/widget/LinearLayout;

    .line 7
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iget v1, p0, Lio/dcloud/feature/ui/nativeui/c;->K:I

    .line 8
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iget v1, p0, Lio/dcloud/feature/ui/nativeui/c;->L:I

    .line 9
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->p:Landroid/widget/LinearLayout;

    .line 10
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic c(Lio/dcloud/feature/ui/nativeui/c;)Landroid/app/Activity;
    .locals 0

    .line 1
    iget-object p0, p0, Lio/dcloud/feature/ui/nativeui/c;->b:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic d(Lio/dcloud/feature/ui/nativeui/c;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 1
    iget-object p0, p0, Lio/dcloud/feature/ui/nativeui/c;->d:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method private d()V
    .locals 7

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_0

    iget-boolean v0, p0, Lio/dcloud/feature/ui/nativeui/c;->s:Z

    if-ne v0, v2, :cond_0

    iput-boolean v3, p0, Lio/dcloud/feature/ui/nativeui/c;->s:Z

    const/4 v0, -0x1

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    const/4 v0, -0x2

    const/4 v1, -0x2

    :goto_0
    iget-boolean v4, p0, Lio/dcloud/feature/ui/nativeui/c;->s:Z

    if-eqz v4, :cond_1

    iget-object v4, p0, Lio/dcloud/feature/ui/nativeui/c;->h:Ljava/lang/String;

    .line 8
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, Lio/dcloud/feature/ui/nativeui/c;->h:Ljava/lang/String;

    const-string v5, "close"

    .line 9
    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    :cond_1
    iget-object v4, p0, Lio/dcloud/feature/ui/nativeui/c;->b:Landroid/app/Activity;

    .line 10
    instance-of v4, v4, Lio/dcloud/PandoraEntryActivity;

    if-eqz v4, :cond_2

    iget-object v4, p0, Lio/dcloud/feature/ui/nativeui/c;->e:Lio/dcloud/common/DHInterface/IApp;

    .line 11
    sget-object v5, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyUp:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {v4, p0, v5}, Lio/dcloud/common/DHInterface/IApp;->registerSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    goto :goto_1

    .line 13
    :cond_2
    invoke-static {}, Lio/dcloud/common/util/EventDispatchManager;->getInstance()Lio/dcloud/common/util/EventDispatchManager;

    move-result-object v4

    invoke-virtual {v4, p0}, Lio/dcloud/common/util/EventDispatchManager;->addListener(Lio/dcloud/common/util/EventDispatchManager$ActivityEventDispatchListener;)V

    .line 17
    :cond_3
    :goto_1
    new-instance v4, Landroid/widget/PopupWindow;

    iget-object v5, p0, Lio/dcloud/feature/ui/nativeui/c;->M:Landroid/widget/LinearLayout;

    iget-boolean v6, p0, Lio/dcloud/feature/ui/nativeui/c;->s:Z

    invoke-direct {v4, v5, v0, v1, v6}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    iput-object v4, p0, Lio/dcloud/feature/ui/nativeui/c;->i:Landroid/widget/PopupWindow;

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->y:Landroid/view/View;

    const/16 v1, 0x11

    .line 18
    invoke-virtual {v4, v0, v1, v3, v3}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->i:Landroid/widget/PopupWindow;

    .line 19
    invoke-virtual {v0, p0}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->i:Landroid/widget/PopupWindow;

    .line 20
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->i:Landroid/widget/PopupWindow;

    .line 21
    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->i:Landroid/widget/PopupWindow;

    .line 22
    new-instance v1, Lio/dcloud/feature/ui/nativeui/c$a;

    invoke-direct {v1, p0}, Lio/dcloud/feature/ui/nativeui/c$a;-><init>(Lio/dcloud/feature/ui/nativeui/c;)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setTouchInterceptor(Landroid/view/View$OnTouchListener;)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->H:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_4

    .line 30
    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->H:Landroid/graphics/drawable/AnimationDrawable;

    .line 31
    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    :cond_4
    return-void
.end method

.method private e()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->p:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->p:Landroid/widget/LinearLayout;

    .line 2
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->p:Landroid/widget/LinearLayout;

    .line 3
    new-instance v1, Lio/dcloud/feature/ui/nativeui/c$b;

    invoke-direct {v1, p0}, Lio/dcloud/feature/ui/nativeui/c$b;-><init>(Lio/dcloud/feature/ui/nativeui/c;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private f()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->r:Ljava/lang/String;

    const-string v1, "block"

    .line 1
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->p:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 2
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->r:Ljava/lang/String;

    const-string v1, "inline"

    .line 3
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->p:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 4
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->r:Ljava/lang/String;

    const-string v1, "none"

    .line 5
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->k:Landroid/view/View;

    const/16 v1, 0x8

    .line 6
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->l:Landroid/widget/ProgressBar;

    .line 7
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method private g()V
    .locals 10

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->G:Ljava/lang/String;

    .line 1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4
    :cond_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 5
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->e:Lio/dcloud/common/DHInterface/IApp;

    iget-object v2, p0, Lio/dcloud/feature/ui/nativeui/c;->d:Lio/dcloud/common/DHInterface/IWebview;

    .line 8
    invoke-interface {v2}, Lio/dcloud/common/DHInterface/IWebview;->obtainFullUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lio/dcloud/feature/ui/nativeui/c;->G:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Lio/dcloud/common/DHInterface/IApp;->obtainResInStream(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [B

    .line 11
    :try_start_0
    invoke-direct {p0, v1}, Lio/dcloud/feature/ui/nativeui/c;->a(Ljava/io/InputStream;)[B

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 13
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 16
    :goto_0
    array-length v1, v3

    invoke-static {v3, v2, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 18
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 19
    iget v4, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-eqz v1, :cond_8

    if-nez v4, :cond_1

    goto/16 :goto_2

    .line 23
    :cond_1
    invoke-direct {p0, v4}, Lio/dcloud/feature/ui/nativeui/c;->a(I)I

    move-result v5

    iput v5, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 24
    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 25
    array-length v5, v3

    invoke-static {v3, v2, v5, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->I:Landroid/graphics/Bitmap;

    .line 26
    rem-int/2addr v1, v4

    const/16 v3, 0x8

    if-eqz v1, :cond_3

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->l:Landroid/widget/ProgressBar;

    .line 28
    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->m:Landroid/widget/ImageView;

    .line 29
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->m:Landroid/widget/ImageView;

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->I:Landroid/graphics/Bitmap;

    .line 30
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_2
    return-void

    :cond_3
    if-eqz v0, :cond_8

    .line 36
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->I:Landroid/graphics/Bitmap;

    .line 37
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 39
    div-int/2addr v0, v1

    iget-wide v4, p0, Lio/dcloud/feature/ui/nativeui/c;->D:J

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-gtz v8, :cond_4

    const-wide/16 v4, 0x64

    iput-wide v4, p0, Lio/dcloud/feature/ui/nativeui/c;->D:J

    .line 45
    :cond_4
    new-instance v4, Landroid/graphics/drawable/AnimationDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/AnimationDrawable;-><init>()V

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v0, :cond_5

    iget-object v6, p0, Lio/dcloud/feature/ui/nativeui/c;->I:Landroid/graphics/Bitmap;

    mul-int v7, v5, v1

    .line 47
    invoke-static {v6, v7, v2, v1, v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 49
    new-instance v7, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v7, v6}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    iget-wide v8, p0, Lio/dcloud/feature/ui/nativeui/c;->D:J

    long-to-int v6, v8

    invoke-virtual {v4, v7, v6}, Landroid/graphics/drawable/AnimationDrawable;->addFrame(Landroid/graphics/drawable/Drawable;I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 52
    :cond_5
    invoke-virtual {v4, v2}, Landroid/graphics/drawable/AnimationDrawable;->setOneShot(Z)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->m:Landroid/widget/ImageView;

    .line 53
    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_7

    iget v5, p0, Lio/dcloud/feature/ui/nativeui/c;->F:I

    if-lez v5, :cond_6

    move v1, v5

    .line 58
    :cond_6
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 59
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->m:Landroid/widget/ImageView;

    .line 60
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->l:Landroid/widget/ProgressBar;

    .line 62
    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->m:Landroid/widget/ImageView;

    .line 63
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->m:Landroid/widget/ImageView;

    .line 64
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->m:Landroid/widget/ImageView;

    .line 65
    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->H:Landroid/graphics/drawable/AnimationDrawable;

    :cond_8
    :goto_2
    return-void
.end method

.method private h()V
    .locals 5

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->u:Ljava/lang/String;

    const-string v1, "snow"

    .line 1
    invoke-static {v0, v1}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "black"

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->t:Ljava/lang/String;

    .line 2
    invoke-static {v0, v1}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->b:Landroid/app/Activity;

    .line 3
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/dcloud/PdrR;->DRAWBLE_PROGRESSBAR_BLACK_SNOW:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->b:Landroid/app/Activity;

    .line 6
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/dcloud/PdrR;->DRAWBLE_PROGRESSBAR_WHITE_SNOW:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->t:Ljava/lang/String;

    .line 10
    invoke-static {v0, v1}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->b:Landroid/app/Activity;

    .line 11
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/dcloud/PdrR;->DRAWBLE_PROGRESSBAR_BLACK_CIRCLE:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->b:Landroid/app/Activity;

    .line 14
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/dcloud/PdrR;->DRAWBLE_PROGRESSBAR_WHITE_CIRCLE:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :goto_0
    iget v1, p0, Lio/dcloud/feature/ui/nativeui/c;->F:I

    if-lez v1, :cond_3

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->l:Landroid/widget/ProgressBar;

    .line 19
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v3, p0, Lio/dcloud/feature/ui/nativeui/c;->F:I

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 21
    :cond_3
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    int-to-double v1, v1

    const-wide v3, 0x3fd3333333333333L    # 0.3

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v3

    double-to-int v1, v1

    iget-object v2, p0, Lio/dcloud/feature/ui/nativeui/c;->l:Landroid/widget/ProgressBar;

    .line 22
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_1
    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->l:Landroid/widget/ProgressBar;

    .line 24
    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setIndeterminateDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private i()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->p:Landroid/widget/LinearLayout;

    iget v1, p0, Lio/dcloud/feature/ui/nativeui/c;->v:I

    iget v2, p0, Lio/dcloud/feature/ui/nativeui/c;->w:I

    .line 1
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->p:Landroid/widget/LinearLayout;

    .line 3
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lio/dcloud/feature/ui/nativeui/c;->B:I

    if-lez v1, :cond_0

    int-to-float v1, v1

    .line 5
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    :cond_0
    iget v1, p0, Lio/dcloud/feature/ui/nativeui/c;->x:I

    .line 7
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget-boolean v0, p0, Lio/dcloud/feature/ui/nativeui/c;->C:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->p:Landroid/widget/LinearLayout;

    .line 10
    new-instance v1, Lio/dcloud/feature/ui/nativeui/c$c;

    invoke-direct {v1, p0}, Lio/dcloud/feature/ui/nativeui/c$c;-><init>(Lio/dcloud/feature/ui/nativeui/c;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    return-void
.end method

.method private j()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->n:Ljava/lang/String;

    .line 1
    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->n:Ljava/lang/String;

    .line 2
    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->stringToColor(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    .line 4
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->o:Ljava/lang/String;

    .line 6
    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x11

    if-nez v0, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->o:Ljava/lang/String;

    const-string v2, "left"

    .line 7
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    const/4 v1, 0x3

    .line 8
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->o:Ljava/lang/String;

    const-string v2, "right"

    .line 9
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    const/4 v1, 0x5

    .line 10
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    .line 12
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    .line 15
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    :goto_1
    iget v0, p0, Lio/dcloud/feature/ui/nativeui/c;->J:I

    if-lez v0, :cond_4

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    int-to-float v0, v0

    const/4 v2, 0x0

    .line 19
    invoke-virtual {v1, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_4
    return-void
.end method


# virtual methods
.method a()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->i:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    .line 120
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->i:Landroid/widget/PopupWindow;

    .line 122
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 124
    :catch_0
    invoke-virtual {p0}, Lio/dcloud/feature/ui/nativeui/c;->onDismiss()V

    :cond_0
    :goto_0
    return-void
.end method

.method b(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    .line 11
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 12
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 13
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    .line 14
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 16
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    .line 17
    invoke-virtual {v1}, Landroid/widget/TextView;->getWidth()I

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getHeight()I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    .line 18
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 21
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    .line 24
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 27
    :cond_1
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p0, Lio/dcloud/feature/ui/nativeui/c;->k:Landroid/view/View;

    const/16 v0, 0x8

    .line 28
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    .line 29
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->j:Landroid/widget/TextView;

    .line 31
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method public c()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->c:Lio/dcloud/feature/ui/nativeui/NativeUIFeatureImpl;

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->g:Ljava/lang/String;

    .line 2
    invoke-virtual {v0, v1}, Lio/dcloud/feature/ui/nativeui/NativeUIFeatureImpl;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->e:Lio/dcloud/common/DHInterface/IApp;

    .line 3
    sget-object v1, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyUp:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {v0, p0, v1}, Lio/dcloud/common/DHInterface/IApp;->unregisterSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    .line 4
    invoke-static {}, Lio/dcloud/common/util/EventDispatchManager;->getInstance()Lio/dcloud/common/util/EventDispatchManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/dcloud/common/util/EventDispatchManager;->removeListener(Lio/dcloud/common/util/EventDispatchManager$ActivityEventDispatchListener;)V

    return-void
.end method

.method public onDismiss()V
    .locals 6

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->d:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/c;->f:Ljava/lang/String;

    .line 1
    sget v3, Lio/dcloud/common/util/JSUtil;->OK:I

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->i:Landroid/widget/PopupWindow;

    iget-boolean v0, p0, Lio/dcloud/feature/ui/nativeui/c;->s:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->h:Ljava/lang/String;

    .line 5
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->h:Ljava/lang/String;

    const-string v1, "close"

    .line 6
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->e:Lio/dcloud/common/DHInterface/IApp;

    .line 8
    sget-object v1, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyUp:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {v0, p0, v1}, Lio/dcloud/common/DHInterface/IApp;->unregisterSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    .line 9
    invoke-static {}, Lio/dcloud/common/util/EventDispatchManager;->getInstance()Lio/dcloud/common/util/EventDispatchManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/dcloud/common/util/EventDispatchManager;->removeListener(Lio/dcloud/common/util/EventDispatchManager$ActivityEventDispatchListener;)V

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->I:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 12
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/c;->I:Landroid/graphics/Bitmap;

    .line 13
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 14
    invoke-static {}, Ljava/lang/System;->gc()V

    :cond_2
    return-void
.end method

.method public onExecute(Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/Object;)Z
    .locals 2

    .line 1
    sget-object v0, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onKeyUp:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_2

    .line 2
    check-cast p2, [Ljava/lang/Object;

    .line 3
    aget-object p1, p2, v1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 p2, 0x4

    if-ne p1, p2, :cond_2

    iget-object p1, p0, Lio/dcloud/feature/ui/nativeui/c;->h:Ljava/lang/String;

    const-string p2, "none"

    .line 5
    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    return p2

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/ui/nativeui/c;->h:Ljava/lang/String;

    const-string v0, "transmit"

    .line 7
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v1

    .line 10
    :cond_1
    invoke-virtual {p0}, Lio/dcloud/feature/ui/nativeui/c;->a()V

    .line 11
    invoke-virtual {p0}, Lio/dcloud/feature/ui/nativeui/c;->c()V

    return p2

    :cond_2
    return v1
.end method
