.class public Lcom/kaizo/lol/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kaizo/lol/MainActivity$Tab;,
        Lcom/kaizo/lol/MainActivity$Tool;
    }
.end annotation


# static fields
.field private static final TOOLS:[Lcom/kaizo/lol/MainActivity$Tool;


# instance fields
.field private appList:Landroid/widget/LinearLayout;

.field private apps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/kaizo/lol/Sys$App;",
            ">;"
        }
    .end annotation
.end field

.field private appsCount:Landroid/widget/TextView;

.field private final appsReload:Ljava/lang/Runnable;

.field private autoRootPending:Z

.field private bootAsk:Z

.field private bootPromptShown:Z

.field private connBusy:Z

.field private connWatchOn:Z

.field private content:Landroid/widget/FrameLayout;

.field private hideChecking:Z

.field private hideEngineActive:Z

.field private hideEngineArmed:Z

.field private hideRaw:Ljava/lang/String;

.field private hideState:Ljava/lang/String;

.field private final icons:Ljava/util/concurrent/ExecutorService;

.field private inSetup:Z

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private mainStarted:Z

.field private nav:Landroid/widget/LinearLayout;

.field private notice:Landroid/widget/TextView;

.field private noticeHide:Ljava/lang/Runnable;

.field private root:Landroid/widget/FrameLayout;

.field private onlySuperuser:Z

.field private page:Ljava/lang/String;

.field private pairBusy:Z

.field private pairCode:Ljava/lang/String;

.field private pairDone:Z

.field private pairManual:Z

.field private pairNote:Ljava/lang/String;

.field private pairPaint:Ljava/lang/Runnable;

.field private pairPortLine:Landroid/widget/TextView;

.field private pairPortText:Ljava/lang/String;

.field private pairSearchError:Ljava/lang/String;

.field private pairWatchOn:Z

.field private policy:Lcom/kaizo/lol/Policy;

.field private rootBusy:Z

.field private rootHeadline:Ljava/lang/String;

.field private final rootLog:Ljava/lang/StringBuilder;

.field private rootLogScroll:Landroid/widget/ScrollView;

.field private rootLogView:Landroid/widget/TextView;

.field private rootState:Ljava/lang/String;

.field private rooted:Z

.field private search:Ljava/lang/String;

.field private setupAt:I

.field private shellRoot:Z

.field private soundIcon:Landroid/widget/ImageView;

.field kzSw:Lcom/kaizo/lol/Ui$Switch;

.field kzCrumb:Landroid/widget/TextView;

.field kzTag:Landroid/widget/TextView;

.field private soundLabel:Landroid/widget/TextView;

.field private sounds:Z

.field private final tabs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/kaizo/lol/MainActivity$Tab;",
            ">;"
        }
    .end annotation
.end field

.field private termAt:I

.field private final termHistory:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final termOut:Ljava/lang/StringBuilder;

.field private termScroll:Landroid/widget/ScrollView;

.field private termView:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;

.field private watcher:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$swzZazksd4ArXLB3vYFUvvwvc2Q(Lcom/kaizo/lol/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->refreshRootStatus()V

    return-void
.end method

.method public static synthetic $r8$lambda$x1i-hEAGN4Polp4CHyry8a5CxPo(Lcom/kaizo/lol/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->loadApps()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetappsReload(Lcom/kaizo/lol/MainActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/kaizo/lol/MainActivity;->appsReload:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetinSetup(Lcom/kaizo/lol/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/kaizo/lol/MainActivity;->inSetup:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetio(Lcom/kaizo/lol/MainActivity;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpairDone(Lcom/kaizo/lol/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpairPortLine(Lcom/kaizo/lol/MainActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpairWatchOn(Lcom/kaizo/lol/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpolicy(Lcom/kaizo/lol/MainActivity;)Lcom/kaizo/lol/Policy;
    .locals 0

    iget-object p0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsetupAt(Lcom/kaizo/lol/MainActivity;)I
    .locals 0

    iget p0, p0, Lcom/kaizo/lol/MainActivity;->setupAt:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lcom/kaizo/lol/MainActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputconnBusy(Lcom/kaizo/lol/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->connBusy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpairCode(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->pairCode:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpairDone(Lcom/kaizo/lol/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpairNote(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->pairNote:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpairPortText(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->pairPortText:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpairSearchError(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->pairSearchError:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpairWatchOn(Lcom/kaizo/lol/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsearch(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->search:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckRoot(Lcom/kaizo/lol/MainActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->checkRoot(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfillAppList(Lcom/kaizo/lol/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->fillAppList()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgrantStartPermissions(Lcom/kaizo/lol/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->grantStartPermissions()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmaybeAutoRoot(Lcom/kaizo/lol/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->maybeAutoRoot()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpaintPairLine(Lcom/kaizo/lol/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->paintPairLine()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpairChanged(Lcom/kaizo/lol/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->pairChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mretryPairWatch(Lcom/kaizo/lol/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->retryPairWatch()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetupStep(Lcom/kaizo/lol/MainActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->setupStep(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 1322
    const/16 v0, 0xb

    new-array v0, v0, [Lcom/kaizo/lol/MainActivity$Tool;

    new-instance v1, Lcom/kaizo/lol/MainActivity$Tool;

    const-string v2, "Browse the headset storage"

    const v3, 0x7f020008

    const-string v4, "files"

    const-string v5, "Files"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/kaizo/lol/MainActivity$Tool;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/MainActivity$Tool;

    const-string v2, "See what is running"

    const v3, 0x7f020012

    const-string v4, "procs"

    const-string v5, "Processes"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/kaizo/lol/MainActivity$Tool;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/MainActivity$Tool;

    const-string v2, "Read the system log"

    const v3, 0x7f02000e

    const-string v4, "logs"

    const-string v5, "Live logs"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/kaizo/lol/MainActivity$Tool;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/MainActivity$Tool;

    const-string v2, "Memory, storage and uptime"

    const v3, 0x7f020007

    const-string v4, "device"

    const-string v5, "Device"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/kaizo/lol/MainActivity$Tool;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/MainActivity$Tool;

    const-string v2, "Turn an app off without uninstalling"

    const v3, 0x7f02000a

    const-string v4, "freeze"

    const-string v5, "Freeze apps"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/kaizo/lol/MainActivity$Tool;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/MainActivity$Tool;

    const-string v2, "Commands that run when you take root"

    const v3, 0x7f02000f

    const-string v4, "onroot"

    const-string v5, "On root"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/kaizo/lol/MainActivity$Tool;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/MainActivity$Tool;

    const-string v2, "Keep root away from other apps"

    const v3, 0x7f02000b

    const-string v4, "hide"

    const-string v5, "Root hiding"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/kaizo/lol/MainActivity$Tool;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/MainActivity$Tool;

    const-string v2, "All 20 Tiramisu tweaks"

    const v3, 0x7f020018

    const-string v4, "tweaks"

    const-string v5, "Bypasses"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/kaizo/lol/MainActivity$Tool;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/MainActivity$Tool;

    const-string v2, "Use adb from your computer"

    const v3, 0x7f020010

    const-string v4, "pc"

    const-string v5, "PC connection"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/kaizo/lol/MainActivity$Tool;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/MainActivity$Tool;

    const-string v2, "What Kaizoku did and allowed"

    const v3, 0x7f02000c

    const-string v4, "history"

    const-string v5, "Root history"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/kaizo/lol/MainActivity$Tool;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/MainActivity$Tool;

    const-string v2, "Restart, recovery or bootloader"

    const v3, 0x7f020011

    const-string v4, "power"

    const-string v5, "Restart"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/kaizo/lol/MainActivity$Tool;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    sput-object v0, Lcom/kaizo/lol/MainActivity;->TOOLS:[Lcom/kaizo/lol/MainActivity$Tool;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 44
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    .line 46
    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda3;-><init>()V

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->icons:Ljava/util/concurrent/ExecutorService;

    .line 51
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->tabs:Ljava/util/List;

    .line 59
    const-string v0, "home"

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->page:Ljava/lang/String;

    .line 74
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->sounds:Z

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->apps:Ljava/util/List;

    .line 77
    const-string v0, ""

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->search:Ljava/lang/String;

    .line 80
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->termOut:Ljava/lang/StringBuilder;

    .line 81
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->termHistory:Ljava/util/List;

    .line 86
    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/kaizo/lol/MainActivity;)V

    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->appsReload:Ljava/lang/Runnable;

    .line 92
    const/4 v1, -0x1

    iput v1, p0, Lcom/kaizo/lol/MainActivity;->setupAt:I

    .line 98
    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairNote:Ljava/lang/String;

    .line 99
    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairCode:Ljava/lang/String;

    .line 100
    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortText:Ljava/lang/String;

    .line 105
    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairSearchError:Ljava/lang/String;

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->rootLog:Ljava/lang/StringBuilder;

    .line 112
    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootHeadline:Ljava/lang/String;

    .line 113
    const-string v1, "Checking\u2026"

    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->rootState:Ljava/lang/String;

    .line 114
    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->hideState:Ljava/lang/String;

    .line 115
    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->hideRaw:Ljava/lang/String;

    return-void
.end method

.method private addRule(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 500
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rule(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    .line 501
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 502
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 503
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 504
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 505
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 506
    return-void
.end method

.method private addTab(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 5

    new-instance v0, Lcom/kaizo/lol/MainActivity$Tab;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/kaizo/lol/MainActivity$Tab;-><init>(Lcom/kaizo/lol/MainActivity$Tab-IA;)V

    iput-object p1, v0, Lcom/kaizo/lol/MainActivity$Tab;->id:Ljava/lang/String;

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x42200000    # 40.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v2, 0x14

    sget v3, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {p0, p3, v2, v3}, Lcom/kaizo/lol/Ui;->icon(Landroid/content/Context;III)Landroid/widget/ImageView;

    move-result-object p3

    iput-object p3, v0, Lcom/kaizo/lol/MainActivity$Tab;->icon:Landroid/widget/ImageView;

    iget-object p3, v0, Lcom/kaizo/lol/MainActivity$Tab;->icon:Landroid/widget/ImageView;

    invoke-virtual {v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 p3, 0xb

    sget v2, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-static {p0, p2, p3, v2}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, v0, Lcom/kaizo/lol/MainActivity$Tab;->label:Landroid/widget/TextView;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setMaxLines(I)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v3, v0, Lcom/kaizo/lol/MainActivity$Tab;->label:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/kaizo/lol/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda33;

    invoke-direct {v2, p0, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda33;-><init>(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->tabs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-instance p2, Lcom/kaizo/lol/Kz$Hover;

    invoke-direct {p2, p0, p1}, Lcom/kaizo/lol/Kz$Hover;-><init>(Lcom/kaizo/lol/MainActivity;I)V

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    iput-object v1, v0, Lcom/kaizo/lol/MainActivity$Tab;->view:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->tabs:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object p2, p0, Lcom/kaizo/lol/MainActivity;->nav:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, p1}, Lcom/kaizo/lol/MainActivity;->paintTab(Lcom/kaizo/lol/MainActivity$Tab;Z)V

    return-void
.end method

.method private addTop(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 1

    .line 510
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 511
    int-to-float p3, p3

    invoke-static {p0, p3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 512
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 513
    return-void
.end method

.method private appendRootLog(Ljava/lang/String;)V
    .locals 1

    .line 985
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootLog:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 986
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->rootLogView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 987
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->rootLogView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootLog:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 989
    :cond_0
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->rootLogScroll:Landroid/widget/ScrollView;

    if-eqz p1, :cond_1

    .line 990
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->rootLogScroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda53;

    invoke-direct {v0, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda53;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 992
    :cond_1
    return-void
.end method

.method private appsPage()Landroid/view/View;
    .locals 11

    .line 1015
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->pageBox()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1016
    const-string v1, "Apps"

    const-string v2, "Choose which apps may use superuser. New installs show up by themselves."

    invoke-direct {p0, v1, v2}, Lcom/kaizo/lol/MainActivity;->pageHead(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1018
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1019
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v2, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1020
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1021
    sget v4, Lcom/kaizo/lol/Ui;->SURFACE:I

    sget v6, Lcom/kaizo/lol/Ui;->LINE2:I

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v4, v6, v7}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1022
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {p0, v6}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {p0, v8}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v6}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v2, v4, v7, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1023
    const/16 v4, 0x14

    sget v7, Lcom/kaizo/lol/Ui;->FAINT:I

    const v9, 0x7f020013

    invoke-static {p0, v9, v4, v7}, Lcom/kaizo/lol/Ui;->icon(Landroid/content/Context;III)Landroid/widget/ImageView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1024
    const-string v4, "Search apps"

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->field(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    .line 1025
    const/4 v7, 0x0

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1026
    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v4, v7, v9, v5, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1027
    new-instance v3, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda54;

    invoke-direct {v3, p0, v2}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda54;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1029
    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->search:Ljava/lang/String;

    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1030
    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->search:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setSelection(I)V

    .line 1031
    new-instance v3, Lcom/kaizo/lol/MainActivity$3;

    invoke-direct {v3, p0}, Lcom/kaizo/lol/MainActivity$3;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v4, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1043
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v3, v5, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1045
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1047
    const-string v2, "All"

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v2

    .line 1048
    const-string v3, "Superuser"

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v3

    .line 1049
    iget-boolean v4, p0, Lcom/kaizo/lol/MainActivity;->onlySuperuser:Z

    xor-int/lit8 v4, v4, 0x1

    invoke-static {p0, v2, v4}, Lcom/kaizo/lol/Ui;->pill(Landroid/content/Context;Landroid/widget/Button;Z)V

    .line 1050
    iget-boolean v4, p0, Lcom/kaizo/lol/MainActivity;->onlySuperuser:Z

    invoke-static {p0, v3, v4}, Lcom/kaizo/lol/Ui;->pill(Landroid/content/Context;Landroid/widget/Button;Z)V

    .line 1051
    new-instance v4, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda55;

    invoke-direct {v4, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda55;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1056
    new-instance v4, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda56;

    invoke-direct {v4, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda56;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1061
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1063
    invoke-static {p0, v8}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1064
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1065
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1066
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1068
    const/16 v1, 0xd

    sget v2, Lcom/kaizo/lol/Ui;->MUTED:I

    const-string v3, ""

    invoke-static {p0, v3, v1, v2}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->appsCount:Landroid/widget/TextView;

    .line 1069
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->appsCount:Landroid/widget/TextView;

    invoke-static {p0, v6}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v8}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v5, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1070
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->appsCount:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1072
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->appList:Landroid/widget/LinearLayout;

    .line 1073
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1074
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->appList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1075
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1076
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->fillAppList()V

    .line 1077
    return-object v0
.end method

.method private askWirelessAtBoot()V
    .locals 7

    .line 814
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->bootAsk:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->bootPromptShown:Z

    if-eqz v0, :cond_0

    goto :goto_2

    .line 817
    :cond_0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v0}, Lcom/kaizo/lol/Policy;->setupDone()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz v0, :cond_1

    goto :goto_1

    .line 821
    :cond_1
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 822
    return-void

    .line 824
    :cond_2
    nop

    .line 826
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "adb_wifi_enabled"

    invoke-static {v2, v3, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 828
    goto :goto_0

    .line 827
    :catch_0
    move-exception v2

    move v2, v0

    .line 829
    :goto_0
    if-ne v2, v1, :cond_3

    .line 830
    return-void

    .line 832
    :cond_3
    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {p0, v2}, Lcom/kaizo/lol/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_4

    move v0, v1

    .line 834
    :cond_4
    if-eqz v0, :cond_5

    invoke-static {p0}, Lcom/kaizo/lol/Sys;->enableWirelessDebugging(Landroid/content/Context;)I

    move-result v0

    if-ltz v0, :cond_5

    .line 836
    iput-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->bootPromptShown:Z

    .line 837
    return-void

    .line 839
    :cond_5
    iput-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->bootPromptShown:Z

    move-object v0, p0

    const-string v1, "Turn on Wireless debugging"

    const-string v2, "Kaizoku opened at headset start. Turn on Wireless debugging so Kaizoku can connect and take root."

    const-string v3, "Open Wireless debugging"

    const-string v4, "Later"

    new-instance v6, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v6, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/kaizo/lol/MainActivity;)V

    new-instance v5, Lcom/kaizo/lol/Kz$RunClick;

    invoke-direct {v5, v6}, Lcom/kaizo/lol/Kz$RunClick;-><init>(Landroid/content/DialogInterface$OnClickListener;)V

    invoke-static/range {v0 .. v5}, Lcom/kaizo/lol/Ui;->confirm(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)V

    return-void

    .line 818
    :cond_6
    :goto_1
    iput-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->bootPromptShown:Z

    .line 819
    return-void

    .line 815
    :cond_7
    :goto_2
    return-void
.end method

.method private brandHeader()Landroid/view/View;
    .locals 6

    .line 387
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 388
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 389
    const/16 v1, 0x2a

    invoke-direct {p0, v1}, Lcom/kaizo/lol/MainActivity;->logoMark(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 390
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 391
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 393
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 394
    const/16 v3, 0x13

    sget v4, Lcom/kaizo/lol/Ui;->TEXT:I

    const-string v5, "Kaizoku"

    invoke-static {p0, v5, v3, v4}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v3

    .line 395
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 396
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    const/16 v3, 0xb

    sget v4, Lcom/kaizo/lol/Ui;->MUTED:I

    const-string v5, "Quest root manager"

    invoke-static {p0, v5, v3, v4}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    return-object v0
.end method

.method private checkRoot(Z)V
    .locals 2

    .line 686
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda41;-><init>(Lcom/kaizo/lol/MainActivity;Z)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 725
    return-void
.end method

.method private click(Landroid/view/View;)V
    .locals 1

    .line 441
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->sounds:Z

    if-eqz v0, :cond_0

    .line 442
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->playSoundEffect(I)V

    .line 444
    :cond_0
    return-void
.end method

.method private developerButton()Landroid/widget/Button;
    .locals 2

    .line 762
    const-string v0, "Developer settings"

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v0

    .line 763
    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda79;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda79;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 769
    return-object v0
.end method

.method private deviceTool(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 1540
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->codePanel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1541
    const/16 v1, 0xc

    sget v2, Lcom/kaizo/lol/Ui;->CODE_TEXT:I

    const-string v3, "Reading\u2026"

    invoke-static {p0, v3, v1, v2}, Lcom/kaizo/lol/Ui;->mono(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1542
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1543
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1544
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda95;

    invoke-direct {v0, p0, v1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda95;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/TextView;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1554
    return-void
.end method

.method private filesTool(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 8

    .line 1457
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1458
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1459
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1460
    const/16 v1, 0x12

    sget v2, Lcom/kaizo/lol/Ui;->LEAF:I

    const v3, 0x7f020009

    invoke-static {p0, v3, v1, v2}, Lcom/kaizo/lol/Ui;->icon(Landroid/content/Context;III)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1461
    const/16 v1, 0xd

    sget v2, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {p0, p2, v1, v2}, Lcom/kaizo/lol/Ui;->mono(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1462
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1464
    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1465
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1466
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1468
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1469
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1470
    const/16 v0, 0xe

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    const-string v2, "Reading\u2026"

    invoke-static {p0, v2, v0, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1471
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1472
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1473
    iget-boolean v4, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    .line 1474
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda7;

    move-object v2, v1

    move-object v3, p0

    move-object v5, p2

    move-object v7, p1

    invoke-direct/range {v2 .. v7}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/kaizo/lol/MainActivity;ZLjava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1527
    return-void
.end method

.method private fillAppList()V
    .locals 12

    .line 1084
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->appList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 1085
    return-void

    .line 1087
    :cond_0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->appList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1088
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->search:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1089
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1090
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->apps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/kaizo/lol/Sys$App;

    .line 1091
    iget-object v4, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    iget-object v5, v3, Lcom/kaizo/lol/Sys$App;->pkg:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/kaizo/lol/Policy;->has(Ljava/lang/String;)Z

    move-result v4

    .line 1092
    iget-boolean v5, p0, Lcom/kaizo/lol/MainActivity;->onlySuperuser:Z

    if-eqz v5, :cond_1

    if-nez v4, :cond_1

    .line 1093
    goto :goto_0

    .line 1095
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, v3, Lcom/kaizo/lol/Sys$App;->name:Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1096
    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, v3, Lcom/kaizo/lol/Sys$App;->pkg:Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1097
    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 1098
    goto :goto_0

    .line 1100
    :cond_2
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1101
    goto :goto_0

    .line 1102
    :cond_3
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->appsCount:Landroid/widget/TextView;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_8

    .line 1103
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->apps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1104
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->appsCount:Landroid/widget/TextView;

    const-string v5, ""

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 1106
    :cond_4
    nop

    .line 1107
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v5, v3

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/kaizo/lol/Sys$App;

    .line 1108
    iget-object v7, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    iget-object v6, v6, Lcom/kaizo/lol/Sys$App;->pkg:Ljava/lang/String;

    invoke-virtual {v7, v6}, Lcom/kaizo/lol/Policy;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 1109
    add-int/lit8 v5, v5, 0x1

    .line 1111
    :cond_5
    goto :goto_1

    .line 1112
    :cond_6
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->appsCount:Landroid/widget/TextView;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ne v7, v4, :cond_7

    const-string v7, " app"

    goto :goto_2

    :cond_7
    const-string v7, " apps"

    :goto_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00b7 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " with superuser"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1116
    :cond_8
    :goto_3
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 1117
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->apps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v0, "Reading the app list\u2026"

    goto :goto_4

    .line 1118
    :cond_9
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "No app has superuser yet."

    goto :goto_4

    :cond_a
    const-string v0, "No app matches that."

    .line 1119
    :goto_4
    const/16 v1, 0xe

    sget v2, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {p0, v0, v1, v2}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1120
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1121
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->appList:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1122
    return-void

    .line 1124
    :cond_b
    nop

    .line 1125
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v3

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/kaizo/lol/Sys$App;

    .line 1126
    iget-object v6, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    iget-object v7, v5, Lcom/kaizo/lol/Sys$App;->pkg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lcom/kaizo/lol/Policy;->has(Ljava/lang/String;)Z

    move-result v6

    .line 1127
    new-instance v7, Lcom/kaizo/lol/Ui$Switch;

    invoke-direct {v7, p0, v6}, Lcom/kaizo/lol/Ui$Switch;-><init>(Landroid/content/Context;Z)V

    .line 1128
    iget-object v6, v5, Lcom/kaizo/lol/Sys$App;->name:Ljava/lang/String;

    iget-object v8, v5, Lcom/kaizo/lol/Sys$App;->pkg:Ljava/lang/String;

    const/4 v9, 0x0

    invoke-static {p0, v9, v6, v8, v7}, Lcom/kaizo/lol/Ui;->listRow(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1131
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1132
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 1133
    const/high16 v10, 0x42100000    # 36.0f

    invoke-static {p0, v10}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {p0, v10}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1134
    const/high16 v10, 0x41500000    # 13.0f

    invoke-static {p0, v10}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1135
    iget-object v10, v5, Lcom/kaizo/lol/Sys$App;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1136
    invoke-virtual {v6, v8, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1137
    nop

    .line 1138
    iget-object v9, v5, Lcom/kaizo/lol/Sys$App;->icon:Landroid/graphics/drawable/Drawable;

    if-nez v9, :cond_c

    iget-object v9, p0, Lcom/kaizo/lol/MainActivity;->icons:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v9}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v9

    if-nez v9, :cond_c

    .line 1139
    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    .line 1140
    iget-object v10, p0, Lcom/kaizo/lol/MainActivity;->icons:Ljava/util/concurrent/ExecutorService;

    new-instance v11, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda92;

    invoke-direct {v11, p0, v9, v5, v8}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda92;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/content/Context;Lcom/kaizo/lol/Sys$App;Landroid/widget/ImageView;)V

    invoke-interface {v10, v11}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1150
    :cond_c
    new-instance v8, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda93;

    invoke-direct {v8, p0, v5, v7}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda93;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Sys$App;Lcom/kaizo/lol/Ui$Switch;)V

    .line 1167
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1168
    invoke-virtual {v7, v8}, Lcom/kaizo/lol/Ui$Switch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1169
    invoke-static {v6}, Lcom/kaizo/lol/Ui;->ripple(Landroid/view/View;)V

    .line 1170
    iget-object v5, p0, Lcom/kaizo/lol/MainActivity;->appList:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1171
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v4

    if-ge v2, v5, :cond_d

    .line 1172
    iget-object v5, p0, Lcom/kaizo/lol/MainActivity;->appList:Landroid/widget/LinearLayout;

    invoke-direct {p0, v5}, Lcom/kaizo/lol/MainActivity;->addRule(Landroid/widget/LinearLayout;)V

    .line 1174
    :cond_d
    add-int/lit8 v2, v2, 0x1

    .line 1175
    goto/16 :goto_5

    .line 1176
    :cond_e
    return-void
.end method

.method private freezeTool(Landroid/widget/LinearLayout;)V
    .locals 7

    .line 1557
    nop

    .line 1558
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz v0, :cond_0

    const-string v0, "A frozen app stays installed but cannot run."

    goto :goto_0

    .line 1559
    :cond_0
    const-string v0, "Take root on the Home screen first."

    :goto_0
    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    .line 1557
    const/16 v2, 0xd

    invoke-static {p0, v0, v2, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1560
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1561
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1562
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1563
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1564
    nop

    .line 1565
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->apps:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kaizo/lol/Sys$App;

    .line 1566
    iget-boolean v2, v1, Lcom/kaizo/lol/Sys$App;->system:Z

    if-eqz v2, :cond_1

    .line 1567
    goto :goto_1

    .line 1569
    :cond_1
    if-lez v3, :cond_2

    .line 1570
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->addRule(Landroid/widget/LinearLayout;)V

    .line 1572
    :cond_2
    const-string v2, "Freeze"

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v2

    .line 1573
    iget-object v4, v1, Lcom/kaizo/lol/Sys$App;->icon:Landroid/graphics/drawable/Drawable;

    iget-object v5, v1, Lcom/kaizo/lol/Sys$App;->name:Ljava/lang/String;

    iget-object v6, v1, Lcom/kaizo/lol/Sys$App;->pkg:Ljava/lang/String;

    invoke-static {p0, v4, v5, v6, v2}, Lcom/kaizo/lol/Ui;->listRow(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1574
    new-instance v5, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda43;

    invoke-direct {v5, v2}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda43;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1575
    new-instance v5, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda44;

    invoke-direct {v5, p0, v2, v1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda44;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/Button;Lcom/kaizo/lol/Sys$App;)V

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1591
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1592
    add-int/lit8 v3, v3, 0x1

    .line 1593
    goto :goto_1

    .line 1594
    :cond_3
    if-nez v3, :cond_4

    .line 1595
    const/16 p1, 0xe

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    const-string v2, "No third-party apps yet."

    invoke-static {p0, v2, p1, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p1

    .line 1596
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1597
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1599
    :cond_4
    return-void
.end method

.method private gap()Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 2461
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2463
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2464
    return-object v0
.end method

.method private grantStartPermissions()V
    .locals 5

    .line 777
    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 778
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v1

    const-string v2, " android.permission.WRITE_SECURE_SETTINGS"

    const-string v3, "appops set "

    if-eqz v1, :cond_0

    .line 780
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " SYSTEM_ALERT_WINDOW allow; pm grant "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x2710

    invoke-static {v1, v4}, Lcom/kaizo/lol/Adb;->shell(Ljava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbShellResult;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 783
    goto :goto_0

    .line 782
    :catch_0
    move-exception v1

    .line 785
    :cond_0
    :goto_0
    invoke-static {}, Lcom/kaizo/lol/Shell;->haveRoot()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 786
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " SYSTEM_ALERT_WINDOW allow"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v3, v1}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    .line 787
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pm grant "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    .line 789
    :cond_1
    return-void
.end method

.method private help(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 2455
    const/16 v0, 0xe

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {p0, p1, v0, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p1

    .line 2456
    const/4 v0, 0x0

    const v1, 0x3f99999a    # 1.2f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2457
    return-object p1
.end method

.method private hideTool(Landroid/widget/LinearLayout;)V
    .locals 8

    .line 1674
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1675
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    const/16 v1, 0xd

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 1676
    const-string v0, "Take root on the Home screen first. Root hiding uses Kaizoku\'s built-in KumperHide engine and hide list, so it needs root."

    sget v3, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {p0, v0, v1, v3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1679
    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v3, v2, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1680
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1682
    :cond_0
    new-instance v0, Lcom/kaizo/lol/Ui$Switch;

    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v3}, Lcom/kaizo/lol/Policy;->hideOn()Z

    move-result v3

    invoke-direct {v0, p0, v3}, Lcom/kaizo/lol/Ui$Switch;-><init>(Landroid/content/Context;Z)V

    .line 1683
    const-string v3, "Hide root from apps"

    const-string v4, "Apps without superuser go on the hide list"

    const/4 v5, 0x0

    invoke-static {p0, v5, v3, v4, v0}, Lcom/kaizo/lol/Ui;->listRow(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1685
    new-instance v4, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda63;

    invoke-direct {v4, p0, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda63;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Ui$Switch;)V

    invoke-virtual {v0, v4}, Lcom/kaizo/lol/Ui$Switch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1700
    new-instance v4, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda64;

    invoke-direct {v4, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda64;-><init>(Lcom/kaizo/lol/Ui$Switch;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1701
    invoke-static {v3}, Lcom/kaizo/lol/Ui;->ripple(Landroid/view/View;)V

    .line 1702
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1703
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1704
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1706
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1707
    iget-boolean v3, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    const-string v4, "Off"

    const-string v5, "Root hiding"

    if-eqz v3, :cond_7

    .line 1708
    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->hideState:Ljava/lang/String;

    const-string v6, "On"

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    .line 1709
    iget-object v6, p0, Lcom/kaizo/lol/MainActivity;->hideState:Ljava/lang/String;

    if-eqz v3, :cond_1

    sget v7, Lcom/kaizo/lol/Ui;->LEAF:I

    goto :goto_0

    :cond_1
    sget v7, Lcom/kaizo/lol/Ui;->MUTED:I

    :goto_0
    invoke-direct {p0, v5, v6, v7}, Lcom/kaizo/lol/MainActivity;->statusRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v5

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1710
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->addRule(Landroid/widget/LinearLayout;)V

    .line 1711
    iget-boolean v5, p0, Lcom/kaizo/lol/MainActivity;->hideEngineActive:Z

    if-eqz v5, :cond_2

    const-string v5, "Active"

    goto :goto_1

    .line 1712
    :cond_2
    iget-boolean v5, p0, Lcom/kaizo/lol/MainActivity;->hideEngineArmed:Z

    if-eqz v5, :cond_3

    const-string v5, "Armed, needs app reload"

    goto :goto_1

    :cond_3
    const-string v5, "Not active"

    .line 1713
    :goto_1
    iget-boolean v6, p0, Lcom/kaizo/lol/MainActivity;->hideEngineActive:Z

    if-eqz v6, :cond_4

    sget v6, Lcom/kaizo/lol/Ui;->LEAF:I

    goto :goto_2

    :cond_4
    sget v6, Lcom/kaizo/lol/Ui;->MUTED:I

    .line 1711
    :goto_2
    const-string v7, "KumperHide"

    invoke-direct {p0, v7, v5, v6}, Lcom/kaizo/lol/MainActivity;->statusRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v5

    .line 1713
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 1711
    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1714
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->addRule(Landroid/widget/LinearLayout;)V

    .line 1715
    if-eqz v3, :cond_5

    const-string v4, "Enforced"

    .line 1716
    :cond_5
    if-eqz v3, :cond_6

    sget v3, Lcom/kaizo/lol/Ui;->LEAF:I

    goto :goto_3

    :cond_6
    sget v3, Lcom/kaizo/lol/Ui;->MUTED:I

    .line 1715
    :goto_3
    const-string v5, "Hide list"

    invoke-direct {p0, v5, v4, v3}, Lcom/kaizo/lol/MainActivity;->statusRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v3

    .line 1716
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 1715
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1717
    goto :goto_5

    .line 1718
    :cond_7
    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v3}, Lcom/kaizo/lol/Policy;->hideOn()Z

    move-result v3

    if-eqz v3, :cond_8

    const-string v4, "On with root"

    .line 1719
    :cond_8
    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v3}, Lcom/kaizo/lol/Policy;->hideOn()Z

    move-result v3

    if-eqz v3, :cond_9

    sget v3, Lcom/kaizo/lol/Ui;->LEAF:I

    goto :goto_4

    :cond_9
    sget v3, Lcom/kaizo/lol/Ui;->MUTED:I

    .line 1718
    :goto_4
    invoke-direct {p0, v5, v4, v3}, Lcom/kaizo/lol/MainActivity;->statusRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v3

    .line 1719
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 1718
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1721
    :goto_5
    const/16 v3, 0xc

    invoke-direct {p0, p1, v0, v3}, Lcom/kaizo/lol/MainActivity;->addTop(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1723
    const-string v0, "An app with superuser is taken off the hide list and its root calls are allowed. An app without superuser is hidden from root and its root calls are refused. Kaizoku itself and Stripes Bypass always keep superuser. Meta App Safety is hidden too, so games that ask it (Gilla, Animal Company and others) see no root. Kaizoku runs on the stock kernel: it does not change the kernel or the boot partition."

    sget v3, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {p0, v0, v1, v3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1730
    const/4 v1, 0x0

    const v3, 0x3f933333    # 1.15f

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1731
    const/16 v1, 0xe

    invoke-direct {p0, p1, v0, v1}, Lcom/kaizo/lol/MainActivity;->addTop(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1733
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz v0, :cond_b

    .line 1734
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1735
    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v3, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1736
    const-string v2, "Apply now"

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v2

    .line 1737
    new-instance v3, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda65;

    invoke-direct {v3, p0, v2}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda65;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/Button;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1749
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1750
    iget-boolean v2, p0, Lcom/kaizo/lol/MainActivity;->hideEngineActive:Z

    if-nez v2, :cond_a

    .line 1751
    const-string v2, "Reload apps to turn KumperHide on"

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v2

    .line 1752
    new-instance v3, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda66;

    invoke-direct {v3, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda66;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1771
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1773
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1774
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1776
    :cond_a
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1777
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->hideRaw:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 1778
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->codePanel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1779
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->hideRaw:Ljava/lang/String;

    const/16 v3, 0xb

    sget v4, Lcom/kaizo/lol/Ui;->CODE_TEXT:I

    invoke-static {p0, v2, v3, v4}, Lcom/kaizo/lol/Ui;->mono(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v2

    .line 1780
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 1781
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1782
    invoke-direct {p0, p1, v0, v1}, Lcom/kaizo/lol/MainActivity;->addTop(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1785
    :cond_b
    return-void
.end method

.method private historyTool(Landroid/widget/LinearLayout;)V
    .locals 7

    .line 1974
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v0}, Lcom/kaizo/lol/Policy;->history()Ljava/util/List;

    move-result-object v0

    .line 1975
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1976
    const/16 v0, 0xd

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    const-string v3, "Nothing yet. Root actions and app changes show up here."

    invoke-static {p0, v3, v0, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1978
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1979
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1980
    return-void

    .line 1982
    :cond_0
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1983
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1984
    move p1, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge p1, v3, :cond_2

    .line 1985
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 1986
    if-lez p1, :cond_1

    .line 1987
    invoke-direct {p0, v1}, Lcom/kaizo/lol/MainActivity;->addRule(Landroid/widget/LinearLayout;)V

    .line 1989
    :cond_1
    const/4 v4, 0x1

    aget-object v4, v3, v4

    aget-object v3, v3, v2

    const/4 v5, 0x0

    const v6, 0x7f02000c

    invoke-static {p0, v6, v4, v3, v5}, Lcom/kaizo/lol/Ui;->iconRow(Landroid/content/Context;ILjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1984
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 1991
    :cond_2
    return-void
.end method

.method private homePage()Landroid/view/View;
    .locals 4

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->pageBox()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "home"

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x4

    const/16 v3, 0x10

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/kaizo/lol/MainActivity;->kzAdd(Landroid/widget/LinearLayout;Landroid/view/View;II)V

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->kzHero()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x10

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/kaizo/lol/MainActivity;->kzAdd(Landroid/widget/LinearLayout;Landroid/view/View;II)V

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->kzModeRow()Landroid/view/View;

    move-result-object v1

    const/16 v3, 0x12

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/kaizo/lol/MainActivity;->kzAdd(Landroid/widget/LinearLayout;Landroid/view/View;II)V

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->kzStatus()Landroid/view/View;

    move-result-object v1

    const/16 v3, 0x10

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/kaizo/lol/MainActivity;->kzAdd(Landroid/widget/LinearLayout;Landroid/view/View;II)V

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->kzFooter()Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/kaizo/lol/MainActivity;->kzAdd(Landroid/widget/LinearLayout;Landroid/view/View;II)V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private kzSync(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->kzCrumb:Landroid/widget/TextView;

    if-eqz v0, :cond_tag

    const-string v1, "tool:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    move-object v1, p1

    if-eqz v2, :cond_a

    const/4 v2, 0x5

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :cond_a
    const-string v2, "term"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    const-string v1, "shell"

    :cond_b
    const-string v2, "hide"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const-string v1, "hiding"

    :cond_c
    const-string v2, "kaizoku / "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_tag
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->kzTag:Landroid/widget/TextView;

    if-eqz v0, :cond_end

    iget-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    const-string v2, "quest \u00b7 root off"

    if-eqz v1, :cond_d

    const-string v2, "quest \u00b7 root on"

    :cond_d
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_end
    return-void
.end method

.method private kzTopline()Landroid/view/View;
    .locals 6

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41f00000
    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1
    const/high16 v2, 0x41a00000
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v2, "kaizoku / home"

    sget v3, Lcom/kaizo/lol/Ui;->FAINT:I

    const/16 v4, 0xc

    invoke-static {p0, v2, v4, v3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/kaizo/lol/MainActivity;->kzCrumb:Landroid/widget/TextView;

    const/4 v5, 0x0

    const/4 v1, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private kzAdd(Landroid/widget/LinearLayout;Landroid/view/View;II)V
    .locals 3

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    int-to-float v1, p3

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    int-to-float v1, p4

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private kzHero()Landroid/view/View;
    .locals 9

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v2, 0x7f02001b

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    const/high16 v3, 0x42380000
    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41800000
    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "kaizoku"

    const/16 v3, 0x11

    sget v4, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-static {p0, v2, v3, v4}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v2

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Kaizo (Japanese: \u6539\u9020, Hepburn: kaiz\u014d; meaning \"modification\", \"rebuild\", \"remodel\" or \"reconfiguration\")."

    new-instance v3, Landroid/text/SpannableString;

    invoke-direct {v3, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    new-instance v4, Landroid/text/style/StyleSpan;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/4 v6, 0x0

    const/4 v7, 0x5

    const/16 v8, 0x21

    invoke-virtual {v3, v4, v6, v7, v8}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    sget v5, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-direct {v4, v5}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3, v4, v6, v7, v8}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->subtitle(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41500000
    const/4 v5, 0x2

    invoke-virtual {v2, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v4, 0x40400000
    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4
    invoke-virtual {v2, v6, v4, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v4, 0x0

    const v5, 0x3fa66666
    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private kzSegPaint(Landroid/widget/TextView;Z)V
    .locals 3

    if-eqz p2, :cond_off

    const v0, -14013907

    const/4 v1, 0x0

    const/high16 v2, 0x41000000
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2
    invoke-static {v0, v1, v2}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    sget v0, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void

    :cond_off
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    sget v0, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method private kzSegItem(Landroid/widget/LinearLayout;Ljava/lang/String;II)V
    .locals 5

    const/16 v1, 0xc

    sget v2, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {p0, p2, v1, v2}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x41480000
    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v1, 0x41800000
    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1
    const/high16 v2, 0x40e00000
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v3, 0x0

    if-ne p3, p4, :cond_unsel

    const/4 v3, 0x1

    :cond_unsel
    invoke-direct {p0, v0, v3}, Lcom/kaizo/lol/MainActivity;->kzSegPaint(Landroid/widget/TextView;Z)V

    new-instance v1, Lcom/kaizo/lol/Kz$Click;

    add-int/lit8 v2, p3, 0x2

    invoke-direct {v1, p0, v2}, Lcom/kaizo/lol/Kz$Click;-><init>(Lcom/kaizo/lol/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez p3, :cond_first

    const/high16 v2, 0x40000000
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_first
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private kzSegment()Landroid/view/View;
    .locals 6

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "root mode"

    const/16 v2, 0xd

    sget v3, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-static {p0, v1, v2, v3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x41200000
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2
    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    sget v2, Lcom/kaizo/lol/Ui;->SURFACE:I

    const/4 v3, 0x0

    const/high16 v4, 0x41300000
    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4
    invoke-static {v2, v3, v4}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x40400000
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v2}, Lcom/kaizo/lol/Policy;->rootMode()I

    move-result v2

    const-string v3, "auto"

    const/4 v4, 0x0

    invoke-direct {p0, v1, v3, v4, v2}, Lcom/kaizo/lol/MainActivity;->kzSegItem(Landroid/widget/LinearLayout;Ljava/lang/String;II)V

    const-string v3, "always on"

    const/4 v4, 0x1

    invoke-direct {p0, v1, v3, v4, v2}, Lcom/kaizo/lol/MainActivity;->kzSegItem(Landroid/widget/LinearLayout;Ljava/lang/String;II)V

    const-string v3, "manual"

    const/4 v4, 0x2

    invoke-direct {p0, v1, v3, v4, v2}, Lcom/kaizo/lol/MainActivity;->kzSegItem(Landroid/widget/LinearLayout;Ljava/lang/String;II)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private kzRootDesc()Ljava/lang/String;
    .locals 2

    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rootBusy:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootHeadline:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_hl

    const-string v0, "rooting the headset\u2026"

    :cond_hl
    return-object v0

    :cond_a
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz v0, :cond_b

    const-string v0, "stays on until the headset restarts"

    return-object v0

    :cond_b
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "connected to the headset \u00b7 press root to start"

    return-object v0

    :cond_c
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v0}, Lcom/kaizo/lol/Policy;->paired()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {}, Lcom/kaizo/lol/Adb;->hasIdentity()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "waiting for wireless debugging to connect\u2026"

    return-object v0

    :cond_d
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v0}, Lcom/kaizo/lol/Policy;->setupDone()Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, "not paired yet \u00b7 press root to pair"

    return-object v0

    :cond_e
    const-string v0, "finish setup to pair with the headset"

    return-object v0
.end method

.method private kzTrail(Ljava/lang/String;I)Landroid/view/View;
    .locals 5

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz p2, :cond_nodot

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    const/high16 v3, 0x40400000
    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3
    invoke-static {p2, v2, v3}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x40c00000
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41000000
    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_nodot
    sget v1, Lcom/kaizo/lol/Ui;->TEXT:I

    const/16 v2, 0xd

    invoke-static {p0, p1, v2, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x41480000
    const/4 v3, 0x2

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private kzStatus()Landroid/view/View;
    .locals 8

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "status"

    const/16 v2, 0xd

    sget v3, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-static {p0, v1, v2, v3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x41200000
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2
    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v1, 0x7f020011

    const-string v2, "root"

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->kzRootDesc()Ljava/lang/String;

    move-result-object v3

    const-string v5, "off"

    const/4 v6, 0x0

    iget-boolean v4, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz v4, :cond_r1

    const-string v5, "on"

    sget v6, Lcom/kaizo/lol/Ui;->C_GREEN:I

    goto :goto_r

    :cond_r1
    iget-boolean v4, p0, Lcom/kaizo/lol/MainActivity;->rootBusy:Z

    if-eqz v4, :goto_r

    const-string v5, "rooting"

    sget v6, Lcom/kaizo/lol/Ui;->C_ORANGE:I

    :goto_r
    invoke-direct {p0, v5, v6}, Lcom/kaizo/lol/MainActivity;->kzTrail(Ljava/lang/String;I)Landroid/view/View;

    move-result-object v4

    invoke-static {p0, v1, v2, v3, v4}, Lcom/kaizo/lol/Ui;->iconRow(Landroid/content/Context;ILjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v1, 0x7f020007

    const-string v2, "daemon"

    const-string v3, "KumperSU"

    const-string v5, "stopped"

    const/4 v6, 0x0

    iget-boolean v4, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz v4, :goto_d

    iget-object v4, p0, Lcom/kaizo/lol/MainActivity;->rootState:Ljava/lang/String;

    if-eqz v4, :goto_d

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v7, "Running"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :goto_d

    sget v6, Lcom/kaizo/lol/Ui;->C_GREEN:I

    :goto_d
    invoke-direct {p0, v5, v6}, Lcom/kaizo/lol/MainActivity;->kzTrail(Ljava/lang/String;I)Landroid/view/View;

    move-result-object v4

    invoke-static {p0, v1, v2, v3, v4}, Lcom/kaizo/lol/Ui;->iconRow(Landroid/content/Context;ILjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v1, 0x7f02000b

    const-string v2, "superuser apps"

    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v3}, Lcom/kaizo/lol/Policy;->hideOn()Z

    move-result v4

    const-string v3, "KumperHide off"

    if-eqz v4, :cond_h

    const-string v3, "KumperHide active"

    :cond_h
    iget-object v4, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v4}, Lcom/kaizo/lol/Policy;->count()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, " granted"

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-direct {p0, v5, v6}, Lcom/kaizo/lol/MainActivity;->kzTrail(Ljava/lang/String;I)Landroid/view/View;

    move-result-object v4

    invoke-static {p0, v1, v2, v3, v4}, Lcom/kaizo/lol/Ui;->iconRow(Landroid/content/Context;ILjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v1, 0x7f020013

    const-string v2, "root hiding"

    const-string v3, "needs root"

    const-string v5, "off"

    const/4 v6, 0x0

    iget-boolean v4, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz v4, :goto_g

    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->hideState:Ljava/lang/String;

    const-string v4, "On"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :goto_g

    const-string v5, "on"

    sget v6, Lcom/kaizo/lol/Ui;->C_GREEN:I

    :goto_g
    invoke-direct {p0, v5, v6}, Lcom/kaizo/lol/MainActivity;->kzTrail(Ljava/lang/String;I)Landroid/view/View;

    move-result-object v4

    invoke-static {p0, v1, v2, v3, v4}, Lcom/kaizo/lol/Ui;->iconRow(Landroid/content/Context;ILjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private kzModeRow()Landroid/view/View;
    .locals 7

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->kzRootAction()Landroid/view/View;

    move-result-object v1

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->kzSegment()Landroid/view/View;

    move-result-object v2

    if-eqz v1, :cond_nobtn

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41800000

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0

    :cond_nobtn
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private kzRootAction()Landroid/view/View;
    .locals 6

    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rootBusy:Z

    if-eqz v0, :cond_idle

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->codePanel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->rootLog:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xc

    sget v3, Lcom/kaizo/lol/Ui;->CODE_TEXT:I

    invoke-static {p0, v1, v2, v3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->rootLogView:Landroid/widget/TextView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->rootLogScroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->rootLogView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    const/high16 v2, 0x43340000
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0

    :cond_idle
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz v0, :cond_btn

    const/4 v0, 0x0

    return-object v0

    :cond_btn
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "root"

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->primary(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v1

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda97;

    invoke-direct {v2, p0, v1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda97;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/Button;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v2, 0x43200000
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2
    const/high16 v3, 0x42380000
    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private kzFooter()Landroid/view/View;
    .locals 8

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "setup guide"

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v1

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda100;

    invoke-direct {v2, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda100;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->developerButton()Landroid/widget/Button;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v3, 0x41200000
    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3
    iput v3, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method static synthetic lambda$deviceTool$54(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 1552
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$fillAppList$37(Lcom/kaizo/lol/Sys$App;Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView;)V
    .locals 0

    .line 1144
    iput-object p1, p0, Lcom/kaizo/lol/Sys$App;->icon:Landroid/graphics/drawable/Drawable;

    .line 1145
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1146
    return-void
.end method

.method static synthetic lambda$freezeTool$56(Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    .line 1574
    invoke-virtual {p0}, Landroid/widget/Button;->performClick()Z

    return-void
.end method

.method static synthetic lambda$hideTool$65(Lcom/kaizo/lol/Ui$Switch;Landroid/view/View;)V
    .locals 0

    .line 1700
    invoke-virtual {p0}, Lcom/kaizo/lol/Ui$Switch;->performClick()Z

    return-void
.end method

.method static synthetic lambda$homePage$9(Lcom/kaizo/lol/Ui$Switch;Landroid/view/View;)V
    .locals 0

    .line 640
    invoke-virtual {p0}, Lcom/kaizo/lol/Ui$Switch;->performClick()Z

    return-void
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 47
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "groot-icons"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 48
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 49
    return-object v0
.end method

.method static synthetic lambda$outputTool$48(Landroid/widget/TextView;Lcom/kaizo/lol/Shell$Out;)V
    .locals 1

    .line 1452
    iget-object v0, p1, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "(nothing)"

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$powerTool$83([Ljava/lang/String;)V
    .locals 1

    .line 2020
    const/4 v0, 0x1

    aget-object p0, p0, v0

    invoke-static {v0, p0}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    return-void
.end method

.method static synthetic lambda$powerTool$86(Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    .line 2023
    invoke-virtual {p0}, Landroid/widget/Button;->performClick()Z

    return-void
.end method

.method static synthetic lambda$tweaksTool$75(Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    .line 1851
    invoke-virtual {p0}, Landroid/widget/Button;->performClick()Z

    return-void
.end method

.method static synthetic lambda$tweaksTool$79(Lcom/kaizo/lol/Ui$Switch;Landroid/view/View;)V
    .locals 0

    .line 1884
    invoke-virtual {p0}, Lcom/kaizo/lol/Ui$Switch;->performClick()Z

    return-void
.end method

.method private loadApps()V
    .locals 2

    .line 997
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 998
    return-void

    .line 1000
    :cond_0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda80;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda80;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1012
    return-void
.end method

.method private kzStyleNav()V
    .locals 5

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->nav:Landroid/widget/LinearLayout;

    sget v1, Lcom/kaizo/lol/Ui;->SIDE:I

    sget v2, Lcom/kaizo/lol/Ui;->LINE2:I

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-void
.end method

.method private kzDivider()V
    .locals 5

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/kaizo/lol/Ui;->LINE2:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, -0x1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v4, v1, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->nav:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private kzBuildNav()V
    .locals 6

    const-string v0, "home"

    const v1, 0x7f02000d

    const-string v2, "home"

    invoke-direct {p0, v2, v0, v1}, Lcom/kaizo/lol/MainActivity;->addTab(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v0, "tweaks"

    const v1, 0x7f020018

    const-string v2, "tool:tweaks"

    invoke-direct {p0, v2, v0, v1}, Lcom/kaizo/lol/MainActivity;->addTab(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v0, "shell"

    const v1, 0x7f020016

    const-string v2, "term"

    invoke-direct {p0, v2, v0, v1}, Lcom/kaizo/lol/MainActivity;->addTab(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v0, "apps"

    const v1, 0x7f020003

    const-string v2, "apps"

    invoke-direct {p0, v2, v0, v1}, Lcom/kaizo/lol/MainActivity;->addTab(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->kzDivider()V

    const-string v0, "hiding"

    const v1, 0x7f02000b

    const-string v2, "tool:hide"

    invoke-direct {p0, v2, v0, v1}, Lcom/kaizo/lol/MainActivity;->addTab(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v0, "tools"

    const v1, 0x7f020017

    const-string v2, "tools"

    invoke-direct {p0, v2, v0, v1}, Lcom/kaizo/lol/MainActivity;->addTab(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v0, "logs"

    const v1, 0x7f02000e

    const-string v2, "tool:logs"

    invoke-direct {p0, v2, v0, v1}, Lcom/kaizo/lol/MainActivity;->addTab(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v0, "power"

    const v1, 0x7f020011

    const-string v2, "tool:power"

    invoke-direct {p0, v2, v0, v1}, Lcom/kaizo/lol/MainActivity;->addTab(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private kzSoundViews()V
    .locals 3

    const/16 v0, 0x14

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    const v2, 0x7f020015

    invoke-static {p0, v2, v0, v1}, Lcom/kaizo/lol/Ui;->icon(Landroid/content/Context;III)Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->soundIcon:Landroid/widget/ImageView;

    const/16 v0, 0xe

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    const-string v2, "Sounds on"

    invoke-static {p0, v2, v0, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->soundLabel:Landroid/widget/TextView;

    return-void
.end method

.method private kzFallback(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    const-string v0, "tools"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_no

    const-string v0, "tool:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_no

    const-string v0, "tool:tweaks"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_no

    const-string v0, "tool:hide"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_no

    const-string v0, "tool:logs"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_no

    const-string v0, "tool:power"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_no

    const/4 v0, 0x1

    return v0

    :cond_no
    const/4 v0, 0x0

    return v0
.end method

.method private kzSoundRow(Landroid/widget/LinearLayout;)V
    .locals 6

    new-instance v0, Lcom/kaizo/lol/Ui$Switch;

    iget-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->sounds:Z

    invoke-direct {v0, p0, v1}, Lcom/kaizo/lol/Ui$Switch;-><init>(Landroid/content/Context;Z)V

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->kzSw:Lcom/kaizo/lol/Ui$Switch;

    const v1, 0x7f020015

    const-string v2, "sounds"

    const-string v3, "plays a tone when root toggles"

    invoke-static {p0, v1, v2, v3, v0}, Lcom/kaizo/lol/Ui;->iconRow(Landroid/content/Context;ILjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Lcom/kaizo/lol/Kz$Click;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lcom/kaizo/lol/Kz$Click;-><init>(Lcom/kaizo/lol/MainActivity;I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public kzClick(ILandroid/view/View;)V
    .locals 4

    const/4 v0, 0x1

    if-ne p1, v0, :cond_seg

    invoke-virtual {p0, p2}, Lcom/kaizo/lol/MainActivity;->lambda$startMain$2$lol-stripes-groot-MainActivity(Landroid/view/View;)V

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->kzSw:Lcom/kaizo/lol/Ui$Switch;

    iget-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->sounds:Z

    invoke-virtual {v0, v1}, Lcom/kaizo/lol/Ui$Switch;->setOn(Z)V

    return-void

    :cond_seg
    const/4 v0, 0x2

    if-lt p1, v0, :cond_end

    const/4 v0, 0x4

    if-gt p1, v0, :cond_end

    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    add-int/lit8 v0, p1, -0x2

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v1, v0}, Lcom/kaizo/lol/Policy;->rootMode(I)V

    const/4 v1, 0x2

    if-eq v0, v1, :cond_paint

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->prepareAutoRoot()V

    :cond_paint
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    :goto_loop
    const/4 v3, 0x3

    if-ge v2, v3, :cond_end

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const/4 p1, 0x0

    if-ne v2, v0, :cond_notsel

    const/4 p1, 0x1

    :cond_notsel
    invoke-direct {p0, v3, p1}, Lcom/kaizo/lol/MainActivity;->kzSegPaint(Landroid/widget/TextView;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_loop

    :cond_end
    return-void
.end method

.method private logoMark(I)Landroid/view/View;
    .locals 5

    .line 374
    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 375
    const/high16 v0, 0x40400000    # 3.0f

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v1, p1

    const v2, 0x3de147ae    # 0.11f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 376
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 377
    sget v2, Lcom/kaizo/lol/Ui;->LOGO_BG:I

    div-int/lit8 v3, p1, 0x4

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 378
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 379
    const/high16 v3, 0x7f020000

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 380
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    const/16 v0, 0x11

    invoke-direct {v3, p1, p1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 382
    return-object v1
.end method

.method private manualPort()Ljava/lang/Integer;
    .locals 4

    .line 2084
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairManual:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2085
    return-object v1

    .line 2087
    :cond_0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2088
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x5

    if-le v2, v3, :cond_1

    goto :goto_0

    .line 2092
    :cond_1
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 2093
    const/4 v2, 0x1

    if-lt v0, v2, :cond_2

    const v2, 0xffff

    if-gt v0, v2, :cond_2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-object v1

    .line 2094
    :catch_0
    move-exception v0

    .line 2095
    return-object v1

    .line 2089
    :cond_3
    :goto_0
    return-object v1
.end method

.method private maybeAutoRoot()V
    .locals 2

    .line 855
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->autoRootPending:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v0}, Lcom/kaizo/lol/Policy;->autoRoot()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v0}, Lcom/kaizo/lol/Policy;->setupDone()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v0}, Lcom/kaizo/lol/Policy;->paired()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 856
    invoke-static {}, Lcom/kaizo/lol/Adb;->hasIdentity()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 859
    :cond_0
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rootBusy:Z

    if-eqz v0, :cond_1

    goto :goto_0

    .line 863
    :cond_1
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v0

    if-nez v0, :cond_2

    .line 864
    return-void

    .line 866
    :cond_2
    iput-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->autoRootPending:Z

    .line 867
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    const-string v1, "Rooting at headset start"

    invoke-virtual {v0, v1}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 868
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->startRootFlow()V

    .line 869
    return-void

    .line 860
    :cond_3
    :goto_0
    iput-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->autoRootPending:Z

    .line 861
    return-void

    .line 857
    :cond_4
    :goto_1
    return-void
.end method

.method private onRootTool(Landroid/widget/LinearLayout;)V
    .locals 10

    .line 1602
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1603
    const/16 v0, 0xd

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    const-string v2, "Root goes away when the headset restarts, so these run each time you take root. Hold a command to remove it."

    invoke-static {p0, v2, v0, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1606
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1607
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1608
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1609
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1610
    nop

    .line 1611
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v1}, Lcom/kaizo/lol/Policy;->scripts()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v3, v4

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1612
    const-string v6, "\\|"

    const/4 v7, 0x3

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    .line 1613
    array-length v8, v6

    if-eq v8, v7, :cond_0

    .line 1614
    goto :goto_0

    .line 1616
    :cond_0
    if-lez v3, :cond_1

    .line 1617
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->addRule(Landroid/widget/LinearLayout;)V

    .line 1619
    :cond_1
    new-instance v7, Lcom/kaizo/lol/Ui$Switch;

    aget-object v8, v6, v4

    const-string v9, "1"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    invoke-direct {v7, p0, v8}, Lcom/kaizo/lol/Ui$Switch;-><init>(Landroid/content/Context;Z)V

    .line 1620
    const/4 v8, 0x1

    aget-object v8, v6, v8

    const/4 v9, 0x2

    aget-object v6, v6, v9

    const v9, 0x7f02000f

    invoke-static {p0, v9, v8, v6, v7}, Lcom/kaizo/lol/Ui;->iconRow(Landroid/content/Context;ILjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1621
    new-instance v8, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda88;

    invoke-direct {v8, p0, v7, v5}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda88;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Ui$Switch;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Lcom/kaizo/lol/Ui$Switch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1627
    new-instance v7, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda89;

    invoke-direct {v7, p0, v5, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda89;-><init>(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1633
    invoke-static {v6}, Lcom/kaizo/lol/Ui;->ripple(Landroid/view/View;)V

    .line 1634
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1635
    add-int/lit8 v3, v3, 0x1

    .line 1636
    goto :goto_0

    .line 1637
    :cond_2
    const/16 v1, 0xe

    if-nez v3, :cond_3

    .line 1638
    const-string v3, "No commands yet. Add one below."

    sget v5, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {p0, v3, v1, v5}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v3

    .line 1639
    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41900000    # 18.0f

    invoke-static {p0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v3, v6, v8, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1640
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1642
    :cond_3
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->panel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1643
    invoke-direct {p0, p1, v0, v1}, Lcom/kaizo/lol/MainActivity;->addTop(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1644
    const-string v3, "Add a command"

    sget v5, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-static {p0, v3, v1, v5}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1645
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1646
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1647
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1648
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v4, v2, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1649
    const-string v2, "Name"

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->field(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 1650
    const-string v3, "Command"

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->field(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    .line 1651
    const-string v5, "Add"

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v5

    .line 1652
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42f00000    # 120.0f

    invoke-static {p0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1654
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1656
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1657
    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1658
    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1659
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1660
    new-instance v4, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda90;

    invoke-direct {v4, p0, v2, v3, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda90;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/LinearLayout;)V

    invoke-virtual {v5, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1669
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1670
    return-void
.end method

.method private openVault()V
    .locals 3

    .line 316
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->mainStarted:Z

    if-eqz v0, :cond_0

    .line 317
    return-void

    .line 319
    :cond_0
    const-string v0, "Starting\u2026"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/kaizo/lol/MainActivity;->startScreen(Ljava/lang/String;Z)V

    .line 320
    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 321
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda46;

    invoke-direct {v2, p0, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda46;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/content/Context;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 334
    return-void
.end method

.method private outputTool(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V
    .locals 4

    .line 1444
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->codePanel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1445
    const/16 v1, 0xc

    sget v2, Lcom/kaizo/lol/Ui;->CODE_TEXT:I

    const-string v3, "Reading\u2026"

    invoke-static {p0, v3, v1, v2}, Lcom/kaizo/lol/Ui;->mono(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1446
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 1447
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1448
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1449
    if-eqz p3, :cond_0

    iget-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1450
    :goto_0
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda40;

    invoke-direct {p3, p0, v2, p2, v1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda40;-><init>(Lcom/kaizo/lol/MainActivity;ZLjava/lang/String;Landroid/widget/TextView;)V

    invoke-interface {p1, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1454
    return-void
.end method

.method private pageBox()Landroid/widget/LinearLayout;
    .locals 6

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41f00000
    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1
    const/high16 v2, 0x41600000
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2
    const/high16 v3, 0x42e00000
    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3
    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v5, 0x442f0000
    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5
    sub-int/2addr v4, v5

    const/4 v5, 0x0

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/2addr v4, v1

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private pageHead(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 2

    .line 488
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 489
    invoke-static {p0, p1}, Lcom/kaizo/lol/Ui;->title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 490
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 491
    invoke-static {p0, p2}, Lcom/kaizo/lol/Ui;->subtitle(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    .line 492
    const/high16 p2, 0x40400000    # 3.0f

    invoke-static {p0, p2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 493
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 495
    :cond_0
    return-object v0
.end method

.method private paintPairLine()V
    .locals 4

    .line 2039
    invoke-static {}, Lcom/kaizo/lol/Adb;->supported()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2040
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    const-string v1, "Wireless debugging pairing needs Android 12 or later."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2041
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2042
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPaint:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 2043
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPaint:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 2045
    :cond_0
    return-void

    .line 2047
    :cond_1
    invoke-static {}, Lcom/kaizo/lol/Adb;->pairingPort()Ljava/lang/Integer;

    move-result-object v0

    .line 2048
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->manualPort()Ljava/lang/Integer;

    move-result-object v1

    .line 2049
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2050
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    const-string v1, "Connected to the headset\'s ADB shell."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2051
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    sget v1, Lcom/kaizo/lol/Ui;->LEAF:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_0

    .line 2052
    :cond_2
    iget-boolean v2, p0, Lcom/kaizo/lol/MainActivity;->connBusy:Z

    if-eqz v2, :cond_3

    .line 2053
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    const-string v1, "Paired. Looking for the ADB connection port\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2054
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_0

    .line 2055
    :cond_3
    if-eqz v0, :cond_4

    .line 2056
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Pairing port "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " found. Type the six digits."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2057
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    sget v1, Lcom/kaizo/lol/Ui;->LEAF:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_0

    .line 2058
    :cond_4
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    if-eqz v0, :cond_5

    .line 2059
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    const-string v1, "Paired. Turn Wireless debugging on and wait for the connection port\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2060
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_0

    .line 2061
    :cond_5
    if-eqz v1, :cond_6

    .line 2062
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Using port "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " from Android\'s pairing window. Type the six digits."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2063
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    sget v1, Lcom/kaizo/lol/Ui;->LEAF:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 2064
    :cond_6
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairSearchError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    .line 2065
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->pairSearchError:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Pairing port search failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". Trying again\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2066
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 2067
    :cond_7
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairManual:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    .line 2068
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    const-string v1, "Type a port number from 1 to 65535."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2069
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 2070
    :cond_8
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairManual:Z

    if-eqz v0, :cond_9

    .line 2071
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    const-string v1, "Pairing port not found. Type the port from Android\'s pairing window."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2072
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    sget v1, Lcom/kaizo/lol/Ui;->FAINT:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 2074
    :cond_9
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    const-string v1, "Looking for the pairing port\u2026 Keep Android\'s pairing window open."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2075
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    sget v1, Lcom/kaizo/lol/Ui;->FAINT:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2077
    :goto_0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPaint:Ljava/lang/Runnable;

    if-eqz v0, :cond_a

    .line 2078
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPaint:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 2080
    :cond_a
    return-void
.end method

.method public kzHover(ILandroid/view/MotionEvent;)V
    .locals 4

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->tabs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_end

    if-ltz p1, :cond_end

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->tabs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/kaizo/lol/MainActivity$Tab;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/16 v2, 0x9

    if-ne v1, v2, :cond_exit

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->tipShow(Lcom/kaizo/lol/MainActivity$Tab;)V

    return-void

    :cond_exit
    const/16 v2, 0xa

    if-ne v1, v2, :cond_end

    iget-boolean v1, v0, Lcom/kaizo/lol/MainActivity$Tab;->sel:Z

    if-nez v1, :cond_end

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->tipHide(Lcom/kaizo/lol/MainActivity$Tab;)V

    :cond_end
    return-void
.end method

.method private paintTab(Lcom/kaizo/lol/MainActivity$Tab;Z)V
    .locals 3

    iput-boolean p2, p1, Lcom/kaizo/lol/MainActivity$Tab;->sel:Z

    if-eqz p2, :cond_hide

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->tipShow(Lcom/kaizo/lol/MainActivity$Tab;)V

    goto :goto_vis

    :cond_hide
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->tipHide(Lcom/kaizo/lol/MainActivity$Tab;)V

    :goto_vis

    iget-object v0, p1, Lcom/kaizo/lol/MainActivity$Tab;->label:Landroid/widget/TextView;

    if-eqz p2, :cond_1

    sget v1, Lcom/kaizo/lol/Ui;->TEXT:I

    goto :goto_1

    :cond_1
    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p1, Lcom/kaizo/lol/MainActivity$Tab;->label:Landroid/widget/TextView;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object v0, p1, Lcom/kaizo/lol/MainActivity$Tab;->icon:Landroid/widget/ImageView;

    if-eqz p2, :cond_2

    sget v1, Lcom/kaizo/lol/Ui;->TEXT:I

    goto :goto_2

    :cond_2
    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    :goto_2
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    iget-object p1, p1, Lcom/kaizo/lol/MainActivity$Tab;->view:Landroid/widget/LinearLayout;

    invoke-static {p0, p2}, Lcom/kaizo/lol/Ui;->tabBg(Landroid/content/Context;Z)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private tipShow(Lcom/kaizo/lol/MainActivity$Tab;)V
    .locals 10

    iget-object v0, p1, Lcom/kaizo/lol/MainActivity$Tab;->label:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2}, Landroid/widget/TextView;->measure(II)V

    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v2

    int-to-float v3, v2

    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v2

    int-to-float v4, v2

    iget-object v1, p1, Lcom/kaizo/lol/MainActivity$Tab;->view:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/View;->getX()F

    move-result v5

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v6, v2

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->nav:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/View;->getX()F

    move-result v7

    add-float v5, v5, v7

    const/high16 v7, 0x40000000    # 2.0f

    div-float v6, v6, v7

    add-float v5, v5, v6

    div-float v6, v3, v7

    sub-float v5, v5, v6

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {p0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v7, v2

    sub-float v6, v6, v4

    sub-float v6, v6, v7

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {p0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v7, v2

    invoke-virtual {v0, v5}, Landroid/view/View;->setX(F)V

    invoke-virtual {v0, v6}, Landroid/view/View;->setY(F)V

    invoke-virtual {v0, v7}, Landroid/view/View;->setTranslationY(F)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v8, 0x8c

    invoke-virtual {v1, v8, v9}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private tipHide(Lcom/kaizo/lol/MainActivity$Tab;)V
    .locals 6

    iget-object v0, p1, Lcom/kaizo/lol/MainActivity$Tab;->label:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v3, 0x64

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v5, Lcom/kaizo/lol/Kz$HideLabel;

    invoke-direct {v5, v0}, Lcom/kaizo/lol/Kz$HideLabel;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v1, v5}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private paintTerm(Landroid/widget/TextView;)V
    .locals 2

    .line 1295
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->termView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 1296
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->termView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->termOut:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1298
    :cond_0
    if-eqz p1, :cond_2

    .line 1299
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->shellRoot:Z

    if-eqz v0, :cond_1

    const-string v0, "#"

    goto :goto_0

    :cond_1
    const-string v0, "$"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1301
    :cond_2
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->termScroll:Landroid/widget/ScrollView;

    if-eqz p1, :cond_3

    .line 1302
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->termScroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda48;

    invoke-direct {v0, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda48;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 1304
    :cond_3
    return-void
.end method

.method private pairChanged()V
    .locals 2

    .line 2033
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->inSetup:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/kaizo/lol/MainActivity;->setupAt:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 2034
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->paintPairLine()V

    .line 2036
    :cond_0
    return-void
.end method

.method private pairPortNow()Ljava/lang/Integer;
    .locals 1

    .line 2101
    invoke-static {}, Lcom/kaizo/lol/Adb;->pairingPort()Ljava/lang/Integer;

    move-result-object v0

    .line 2102
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->manualPort()Ljava/lang/Integer;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private static parent(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1530
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1531
    :cond_0
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 1532
    if-gtz v1, :cond_1

    goto :goto_0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private pcTool(Landroid/widget/LinearLayout;)V
    .locals 5

    .line 1936
    sget v0, Lcom/kaizo/lol/Ui;->MUTED:I

    const-string v1, "Turns on wireless adb so your computer can connect. Needs root."

    const/16 v2, 0xd

    invoke-static {p0, v1, v2, v0}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1938
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1939
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1940
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->panel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1941
    const-string v1, "Off"

    sget v3, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-static {p0, v1, v2, v3}, Lcom/kaizo/lol/Ui;->mono(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1942
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1943
    const-string v2, "Turn on, port 5555"

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v2

    .line 1944
    new-instance v3, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda42;

    invoke-direct {v3, p0, v1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda42;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1966
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1968
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1969
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1970
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1971
    return-void
.end method

.method private powerTool(Landroid/widget/LinearLayout;)V
    .locals 10

    .line 1994
    const-string v0, "Restart"

    const-string v1, "reboot"

    const-string v2, "Root goes away"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "Recovery"

    const-string v3, "reboot recovery"

    const-string v8, "Puts the device into recovery mode. The device will show \"No command\", this does NOT mean your headset is bricked, it simply means the recovery mode menu is hidden and it is waiting for your input. You can fix this by holding the power button."

    filled-new-array {v1, v3, v8}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "Bootloader"

    const-string v4, "reboot bootloader"

    const-string v9, "Sends your meta quest into the android bootloader, which allows you to factory reset your device. Only use if absolutely necessary."

    filled-new-array {v3, v4, v9}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    .line 1999
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 2000
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2001
    const/4 p1, 0x0

    move v2, p1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 2002
    aget-object v3, v0, v2

    .line 2003
    if-lez v2, :cond_0

    .line 2004
    invoke-direct {p0, v1}, Lcom/kaizo/lol/MainActivity;->addRule(Landroid/widget/LinearLayout;)V

    .line 2006
    :cond_0
    aget-object v4, v3, p1

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v4

    .line 2007
    aget-object v5, v3, p1

    const/4 v6, 0x2

    aget-object v6, v3, v6

    const v7, 0x7f020011

    invoke-static {p0, v7, v5, v6, v4}, Lcom/kaizo/lol/Ui;->iconRow(Landroid/content/Context;ILjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 2008
    new-instance v6, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda25;

    invoke-direct {v6, p0, v3}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda25;-><init>(Lcom/kaizo/lol/MainActivity;[Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2023
    new-instance v3, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v3, v4}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda26;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2024
    invoke-static {v5}, Lcom/kaizo/lol/Ui;->ripple(Landroid/view/View;)V

    .line 2025
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2001
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2027
    :cond_1
    return-void
.end method

.method private prepareAutoRoot()V
    .locals 2

    .line 792
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda45;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda45;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 806
    return-void
.end method

.method private static quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1536
    const-string v0, "\'\\\'\'"

    const-string v1, "\'"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private refreshRootStatus()V
    .locals 2

    .line 729
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->hideChecking:Z

    if-eqz v0, :cond_0

    .line 730
    return-void

    .line 732
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->hideChecking:Z

    .line 733
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda39;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 759
    return-void
.end method

.method private retryPairWatch()V
    .locals 2

    .line 2107
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->inSetup:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/kaizo/lol/MainActivity;->setupAt:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    if-nez v0, :cond_0

    .line 2109
    const-string v0, ""

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairSearchError:Ljava/lang/String;

    .line 2110
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    .line 2111
    invoke-static {}, Lcom/kaizo/lol/Adb;->startPairingWatch()V

    .line 2112
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->paintPairLine()V

    .line 2114
    :cond_0
    return-void
.end method

.method private runLine(Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 8

    .line 1255
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->termOut:Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->shellRoot:Z

    if-eqz v1, :cond_0

    const-string v1, "# "

    goto :goto_0

    :cond_0
    const-string v1, "$ "

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1256
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1257
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->termHistory:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1258
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->termHistory:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/kaizo/lol/MainActivity;->termAt:I

    .line 1260
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, "clear"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 1261
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->termOut:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1262
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->paintTerm(Landroid/widget/TextView;)V

    .line 1263
    return-void

    .line 1267
    :cond_2
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->shellRoot:Z

    iget-boolean v3, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    invoke-static {v0, p1, v3}, Llol/stripes/groot/Native;->shellRun(ZLjava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 1268
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x2

    if-ge v3, v4, :cond_3

    goto :goto_2

    .line 1272
    :cond_3
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v5, 0x31

    const/4 v6, 0x1

    if-ne v3, v5, :cond_4

    move v3, v6

    goto :goto_1

    :cond_4
    move v3, v2

    .line 1273
    :goto_1
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v5, :cond_5

    move v2, v6

    .line 1274
    :cond_5
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1275
    iput-boolean v3, p0, Lcom/kaizo/lol/MainActivity;->shellRoot:Z

    .line 1276
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    .line 1277
    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->termOut:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1279
    :cond_6
    if-nez v2, :cond_7

    .line 1280
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->paintTerm(Landroid/widget/TextView;)V

    .line 1281
    return-void

    .line 1283
    :cond_7
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->shellRoot:Z

    .line 1284
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->paintTerm(Landroid/widget/TextView;)V

    .line 1285
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda47;

    invoke-direct {v2, p0, v0, p1, p2}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda47;-><init>(Lcom/kaizo/lol/MainActivity;ZLjava/lang/String;Landroid/widget/TextView;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1292
    return-void

    .line 1269
    :cond_8
    :goto_2
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->paintTerm(Landroid/widget/TextView;)V

    .line 1270
    return-void
.end method

.method private setupStep(I)V
    .locals 17

    .line 2117
    move-object/from16 v0, p0

    move/from16 v1, p1

    iput v1, v0, Lcom/kaizo/lol/MainActivity;->setupAt:I

    .line 2118
    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/kaizo/lol/MainActivity;->inSetup:Z

    .line 2119
    const/4 v3, 0x0

    iput-object v3, v0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    .line 2120
    iput-object v3, v0, Lcom/kaizo/lol/MainActivity;->pairPaint:Ljava/lang/Runnable;

    .line 2121
    iget-object v3, v0, Lcom/kaizo/lol/MainActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 2122
    iget-object v3, v0, Lcom/kaizo/lol/MainActivity;->tabs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/kaizo/lol/MainActivity$Tab;

    .line 2123
    invoke-direct {v0, v4, v5}, Lcom/kaizo/lol/MainActivity;->paintTab(Lcom/kaizo/lol/MainActivity$Tab;Z)V

    .line 2124
    goto :goto_0

    .line 2125
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->pageBox()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 2126
    const/high16 v4, 0x42100000    # 36.0f

    invoke-static {v0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41d00000    # 26.0f

    invoke-static {v0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v8, 0x41b00000    # 22.0f

    invoke-static {v0, v8}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v3, v6, v7, v4, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2128
    const-string v4, "Developer mode"

    const-string v6, "Wireless debugging"

    const-string v7, "Pair"

    filled-new-array {v4, v6, v7}, [Ljava/lang/String;

    move-result-object v4

    .line 2129
    invoke-static/range {p0 .. p0}, Lcom/kaizo/lol/Ui;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 2130
    invoke-static/range {p0 .. p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 2131
    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v0, v9}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v9}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v9}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v9}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v8, v10, v11, v12, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2132
    move v10, v5

    :goto_1
    const/16 v12, 0xe

    const/4 v14, 0x3

    if-ge v10, v14, :cond_9

    .line 2133
    if-ne v10, v1, :cond_1

    move v14, v2

    goto :goto_2

    :cond_1
    move v14, v5

    .line 2134
    :goto_2
    if-ge v10, v1, :cond_2

    move v15, v2

    goto :goto_3

    :cond_2
    move v15, v5

    .line 2135
    :goto_3
    invoke-static/range {p0 .. p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 2136
    const/16 v2, 0x10

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2137
    if-eqz v14, :cond_3

    sget v2, Lcom/kaizo/lol/Ui;->LEAF_SOFT:I

    goto :goto_4

    :cond_3
    move v2, v5

    :goto_4
    if-eqz v14, :cond_4

    sget v16, Lcom/kaizo/lol/Ui;->LEAF:I

    goto :goto_5

    :cond_4
    sget v16, Lcom/kaizo/lol/Ui;->LINE:I

    :goto_5
    move/from16 v11, v16

    .line 2138
    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 2137
    invoke-static {v2, v11, v5}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2139
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v9, v5, v11, v13, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2140
    const/16 v2, 0xb

    if-eqz v15, :cond_5

    .line 2141
    const v5, 0x7f020005

    sget v11, Lcom/kaizo/lol/Ui;->LEAF:I

    invoke-static {v0, v5, v12, v11}, Lcom/kaizo/lol/Ui;->icon(Landroid/content/Context;III)Landroid/widget/ImageView;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_7

    .line 2143
    :cond_5
    add-int/lit8 v5, v10, 0x1

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    if-eqz v14, :cond_6

    sget v11, Lcom/kaizo/lol/Ui;->LEAF:I

    goto :goto_6

    :cond_6
    sget v11, Lcom/kaizo/lol/Ui;->FAINT:I

    :goto_6
    invoke-static {v0, v5, v2, v11}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v5

    .line 2144
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2145
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2147
    :goto_7
    aget-object v5, v4, v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v14, :cond_7

    sget v11, Lcom/kaizo/lol/Ui;->LEAF:I

    goto :goto_8

    :cond_7
    sget v11, Lcom/kaizo/lol/Ui;->MUTED:I

    :goto_8
    invoke-static {v0, v5, v2, v11}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v2

    .line 2148
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2149
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2150
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    const/4 v12, 0x0

    invoke-direct {v2, v12, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2152
    if-lez v10, :cond_8

    .line 2153
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2155
    :cond_8
    invoke-virtual {v8, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2132
    add-int/lit8 v10, v10, 0x1

    const/4 v2, 0x1

    const/4 v5, 0x0

    const/high16 v9, 0x41200000    # 10.0f

    goto/16 :goto_1

    .line 2157
    :cond_9
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2158
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v3, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2160
    invoke-static/range {p0 .. p0}, Lcom/kaizo/lol/Ui;->panel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 2161
    invoke-static/range {p0 .. p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 2162
    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2163
    if-nez v1, :cond_a

    .line 2164
    const-string v1, "Turn on developer mode"

    invoke-static {v0, v1}, Lcom/kaizo/lol/Ui;->title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2165
    const-string v1, "1.  On your phone, open the Meta Horizon app, go to Devices, your headset, Headset settings, and switch Developer Mode on.\n\n2.  Back here, press Open Android Settings. That is Android\'s own settings, never the Quest panel. Under About, tap Build number seven times."

    invoke-direct {v0, v1}, Lcom/kaizo/lol/MainActivity;->help(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 2169
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 2165
    invoke-virtual {v2, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2170
    invoke-static/range {p0 .. p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 2171
    const-string v5, "Open Android Settings"

    invoke-static {v0, v5}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v5

    .line 2172
    new-instance v6, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v6, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2178
    const-string v6, "Next"

    invoke-static {v0, v6}, Lcom/kaizo/lol/Ui;->primary(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v6

    .line 2179
    new-instance v7, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v7, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2183
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2184
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->gap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2185
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2186
    goto/16 :goto_e

    :cond_a
    const-string v5, "Back"

    const-string v6, "Open Wireless debugging"

    const/4 v8, 0x1

    if-ne v1, v8, :cond_b

    .line 2187
    const-string v1, "Turn on wireless debugging"

    invoke-static {v0, v1}, Lcom/kaizo/lol/Ui;->title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2188
    const-string v1, "1.  Press Open Wireless debugging. Android\'s developer options open.\n\n2.  Tap the words Wireless debugging, not only the switch, turn it on and allow your Wi\u2011Fi.\n\n3.  Tap Pair device with pairing code and leave that window open."

    invoke-direct {v0, v1}, Lcom/kaizo/lol/MainActivity;->help(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 2192
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    .line 2188
    invoke-virtual {v2, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2193
    invoke-static {v0, v6}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v1

    .line 2194
    new-instance v6, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v6, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v1, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2200
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2202
    invoke-static/range {p0 .. p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 2203
    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v0, v6}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v6, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2204
    invoke-static {v0, v5}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v5

    .line 2205
    new-instance v6, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v6, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2209
    const-string v6, "I see the code"

    invoke-static {v0, v6}, Lcom/kaizo/lol/Ui;->primary(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v6

    .line 2210
    new-instance v7, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v7, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2214
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2215
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->gap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2216
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2217
    goto/16 :goto_e

    .line 2218
    :cond_b
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 2219
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    .line 2221
    :cond_c
    iget-boolean v1, v0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    const-string v8, ""

    if-nez v1, :cond_e

    .line 2224
    iget-object v1, v0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v1}, Lcom/kaizo/lol/Policy;->paired()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-static {}, Lcom/kaizo/lol/Adb;->hasIdentity()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 2225
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    goto :goto_9

    .line 2226
    :cond_d
    iget-boolean v1, v0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    if-nez v1, :cond_e

    .line 2227
    iput-object v8, v0, Lcom/kaizo/lol/MainActivity;->pairSearchError:Ljava/lang/String;

    .line 2228
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    .line 2229
    invoke-static {}, Lcom/kaizo/lol/Adb;->startPairingWatch()V

    .line 2232
    :cond_e
    :goto_9
    iget-boolean v1, v0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    if-eqz v1, :cond_f

    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v1

    if-nez v1, :cond_f

    iget-boolean v1, v0, Lcom/kaizo/lol/MainActivity;->connWatchOn:Z

    if-nez v1, :cond_f

    .line 2233
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/kaizo/lol/MainActivity;->connWatchOn:Z

    .line 2234
    iput-boolean v1, v0, Lcom/kaizo/lol/MainActivity;->connBusy:Z

    .line 2235
    invoke-static {}, Lcom/kaizo/lol/Adb;->startConnectionWatch()V

    .line 2237
    :cond_f
    const-string v1, "Pair Kaizoku with the headset"

    invoke-static {v0, v1}, Lcom/kaizo/lol/Ui;->title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v2, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2238
    const-string v1, "1.  Press Open Wireless debugging. Android\'s developer options open.\n\n2.  Tap the words Wireless debugging, turn it on, then tap Pair device with pairing code. Keep that window open.\n\n3.  Kaizoku finds the pairing port itself. Type the six digits here and press Pair.\n\nGroot uses this headset\'s own ADB shell to root it. It pairs once, then reconnects by itself while Wireless debugging is on."

    invoke-direct {v0, v1}, Lcom/kaizo/lol/MainActivity;->help(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 2244
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 2238
    invoke-virtual {v2, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2246
    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    const/16 v9, 0xd

    invoke-static {v0, v8, v9, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    .line 2247
    iget-object v1, v0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v0, v8}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {v1, v11, v10, v11, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2248
    iget-object v1, v0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v4, v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2249
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->paintPairLine()V

    .line 2251
    iget-boolean v1, v0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    if-nez v1, :cond_11

    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v1

    if-nez v1, :cond_11

    .line 2252
    invoke-static/range {p0 .. p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 2253
    invoke-static {v0, v8}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {v1, v11, v10, v11, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2254
    const-string v10, "6-digit code"

    invoke-static {v0, v10}, Lcom/kaizo/lol/Ui;->field(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v10

    .line 2255
    iget-object v11, v0, Lcom/kaizo/lol/MainActivity;->pairCode:Ljava/lang/String;

    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2256
    iget-object v11, v0, Lcom/kaizo/lol/MainActivity;->pairCode:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setSelection(I)V

    .line 2257
    const/4 v11, 0x2

    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setInputType(I)V

    .line 2258
    sget-object v13, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v10, v13}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2259
    const/high16 v13, 0x41a00000    # 20.0f

    invoke-virtual {v10, v11, v13}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 2260
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x43340000    # 180.0f

    invoke-static {v0, v14}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    const/4 v15, -0x2

    invoke-direct {v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2262
    invoke-static {v0, v7}, Lcom/kaizo/lol/Ui;->primary(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v7

    .line 2264
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->gap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v1, v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2266
    const-string v13, "Port"

    invoke-static {v0, v13}, Lcom/kaizo/lol/Ui;->field(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v13

    .line 2267
    iget-object v14, v0, Lcom/kaizo/lol/MainActivity;->pairPortText:Ljava/lang/String;

    invoke-virtual {v13, v14}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2268
    iget-object v14, v0, Lcom/kaizo/lol/MainActivity;->pairPortText:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/EditText;->setSelection(I)V

    .line 2269
    invoke-virtual {v13, v11}, Landroid/widget/EditText;->setInputType(I)V

    .line 2270
    sget-object v11, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v13, v11}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2271
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42dc0000    # 110.0f

    invoke-static {v0, v14}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    const/4 v15, -0x2

    invoke-direct {v11, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2273
    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v0, v14}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2274
    invoke-virtual {v1, v13, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2275
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v4, v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2276
    iget-object v1, v0, Lcom/kaizo/lol/MainActivity;->pairNote:Ljava/lang/String;

    sget v11, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {v0, v1, v9, v11}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    .line 2277
    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v0, v11}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    const/4 v14, 0x0

    invoke-virtual {v1, v14, v11, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2278
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v4, v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2281
    new-instance v11, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v11, v0, v13, v7, v1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/EditText;Landroid/widget/Button;Landroid/widget/TextView;)V

    .line 2301
    iput-object v11, v0, Lcom/kaizo/lol/MainActivity;->pairPaint:Ljava/lang/Runnable;

    .line 2302
    invoke-interface {v11}, Ljava/lang/Runnable;->run()V

    .line 2303
    new-instance v1, Lcom/kaizo/lol/MainActivity$4;

    invoke-direct {v1, v0, v11}, Lcom/kaizo/lol/MainActivity$4;-><init>(Lcom/kaizo/lol/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v10, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2315
    new-instance v1, Lcom/kaizo/lol/MainActivity$5;

    invoke-direct {v1, v0}, Lcom/kaizo/lol/MainActivity$5;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v13, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2327
    iget-boolean v1, v0, Lcom/kaizo/lol/MainActivity;->pairManual:Z

    if-nez v1, :cond_10

    .line 2329
    iget-object v1, v0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v10, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v10, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/kaizo/lol/MainActivity;)V

    const-wide/16 v13, 0x1770

    invoke-virtual {v1, v10, v13, v14}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2337
    :cond_10
    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda21;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2366
    invoke-static/range {p0 .. p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 2367
    invoke-static {v0, v8}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v10, 0x0

    invoke-virtual {v1, v10, v7, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2368
    invoke-static {v0, v6}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v6

    .line 2369
    new-instance v7, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v7, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2375
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2376
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_a

    .line 2377
    :cond_11
    iget-boolean v1, v0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    if-eqz v1, :cond_12

    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v1

    if-nez v1, :cond_12

    .line 2378
    invoke-static/range {p0 .. p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 2379
    invoke-static {v0, v8}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v10, 0x0

    invoke-virtual {v1, v10, v7, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2380
    invoke-static {v0, v6}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v6

    .line 2381
    new-instance v7, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v7, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda23;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2387
    const-string v7, "Pair again"

    invoke-static {v0, v7}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v7

    .line 2388
    new-instance v10, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v10, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v7, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2409
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2410
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->gap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2411
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_b

    .line 2377
    :cond_12
    :goto_a
    nop

    .line 2413
    :goto_b
    iget-object v1, v0, Lcom/kaizo/lol/MainActivity;->pairNote:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    .line 2414
    iget-object v1, v0, Lcom/kaizo/lol/MainActivity;->pairNote:Ljava/lang/String;

    .line 2415
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v6

    if-eqz v6, :cond_13

    sget v6, Lcom/kaizo/lol/Ui;->LEAF:I

    goto :goto_c

    :cond_13
    iget-boolean v6, v0, Lcom/kaizo/lol/MainActivity;->pairBusy:Z

    if-eqz v6, :cond_14

    sget v6, Lcom/kaizo/lol/Ui;->MUTED:I

    goto :goto_c

    :cond_14
    sget v6, Lcom/kaizo/lol/Ui;->TEXT:I

    .line 2414
    :goto_c
    invoke-static {v0, v1, v9, v6}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    .line 2416
    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v0, v6}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v6, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2417
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_d

    .line 2413
    :cond_15
    const/4 v7, 0x0

    .line 2420
    :goto_d
    invoke-static/range {p0 .. p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 2421
    invoke-static {v0, v8}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v1, v7, v6, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2422
    invoke-static {v0, v5}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v5

    .line 2423
    new-instance v6, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v6, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2427
    const-string v6, "Finish"

    invoke-static {v0, v6}, Lcom/kaizo/lol/Ui;->primary(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v6

    .line 2428
    new-instance v7, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v7, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2438
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2439
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->gap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2440
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2442
    :goto_e
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2443
    invoke-direct {v0, v3, v2, v12}, Lcom/kaizo/lol/MainActivity;->addTop(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 2445
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2446
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 2447
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2449
    iget-object v0, v0, Lcom/kaizo/lol/MainActivity;->content:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2451
    return-void
.end method

.method private show(Ljava/lang/String;)V
    .locals 6

    .line 451
    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->page:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->kzSync(Ljava/lang/String;)V

    .line 452
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->inSetup:Z

    .line 453
    iget-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    if-eqz v1, :cond_0

    .line 454
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    .line 455
    invoke-static {}, Lcom/kaizo/lol/Adb;->stopPairingWatch()V

    .line 457
    :cond_0
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->tabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "tools"

    const-string v4, "tool:"

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/kaizo/lol/MainActivity$Tab;

    .line 458
    iget-object v5, v2, Lcom/kaizo/lol/MainActivity$Tab;->id:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v4, v2, Lcom/kaizo/lol/MainActivity$Tab;->id:Ljava/lang/String;

    invoke-direct {p0, p1, v4}, Lcom/kaizo/lol/MainActivity;->kzFallback(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v3, 0x1

    .line 459
    :goto_2
    invoke-direct {p0, v2, v3}, Lcom/kaizo/lol/MainActivity;->paintTab(Lcom/kaizo/lol/MainActivity$Tab;Z)V

    .line 460
    goto :goto_0

    .line 461
    :cond_3
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 463
    const-string v0, "home"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 464
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->homePage()Landroid/view/View;

    move-result-object p1

    goto :goto_3

    .line 465
    :cond_4
    const-string v0, "apps"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 466
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->appsPage()Landroid/view/View;

    move-result-object p1

    goto :goto_3

    .line 467
    :cond_5
    const-string v0, "term"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 468
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->termPage()Landroid/view/View;

    move-result-object p1

    goto :goto_3

    .line 469
    :cond_6
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 470
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->toolsPage()Landroid/view/View;

    move-result-object p1

    goto :goto_3

    .line 471
    :cond_7
    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 472
    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toolPage(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    goto :goto_3

    .line 474
    :cond_8
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->homePage()Landroid/view/View;

    move-result-object p1

    .line 476
    :goto_3
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->content:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v3, 0x8c

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 478
    return-void
.end method

.method private startMain()V
    .locals 13

    .line 134
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->mainStarted:Z

    if-eqz v0, :cond_0

    .line 135
    return-void

    .line 137
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->mainStarted:Z

    .line 138
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda101;

    invoke-direct {v2, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda101;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 140
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 141
    sget v2, Lcom/kaizo/lol/Ui;->BG:I

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->root:Landroid/widget/FrameLayout;

    .line 143
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 144
    sget v3, Lcom/kaizo/lol/Ui;->APP:I

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 146
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lcom/kaizo/lol/MainActivity;->nav:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->kzStyleNav()V

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->kzBuildNav()V

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->kzSoundViews()V

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->kzTopline()Landroid/view/View;

    move-result-object v4

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/kaizo/lol/MainActivity;->content:Landroid/widget/FrameLayout;

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->nav:Landroid/widget/LinearLayout;

    const/4 v8, -0x2

    const/16 v7, 0x51

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v8, v8, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {p0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 195
    invoke-virtual {p0, v1}, Lcom/kaizo/lol/MainActivity;->setContentView(Landroid/view/View;)V

    .line 197
    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/kaizo/lol/Adb;->init(Landroid/content/Context;)V

    .line 198
    new-instance v1, Lcom/kaizo/lol/MainActivity$1;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$1;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-static {v1}, Lcom/kaizo/lol/Adb;->setWatcher(Lcom/kaizo/lol/Adb$Watcher;)V

    .line 252
    invoke-static {}, Lcom/kaizo/lol/Adb;->hasIdentity()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 253
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->connWatchOn:Z

    .line 254
    invoke-static {}, Lcom/kaizo/lol/Adb;->startConnectionWatch()V

    .line 257
    :cond_1
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->termOut:Ljava/lang/StringBuilder;

    const-string v1, "Kaizoku shell. Type help.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->loadApps()V

    .line 259
    invoke-direct {p0, v9}, Lcom/kaizo/lol/MainActivity;->checkRoot(Z)V

    .line 261
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v0}, Lcom/kaizo/lol/Policy;->setupDone()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 262
    const-string v6, "home"

    invoke-direct {p0, v6}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    goto :goto_0

    .line 264
    :cond_2
    invoke-direct {p0, v9}, Lcom/kaizo/lol/MainActivity;->setupStep(I)V

    .line 266
    :goto_0
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->maybeAutoRoot()V

    .line 267
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->askWirelessAtBoot()V

    .line 269
    new-instance v0, Lcom/kaizo/lol/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/kaizo/lol/MainActivity$2;-><init>(Lcom/kaizo/lol/MainActivity;)V

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->watcher:Landroid/content/BroadcastReceiver;

    .line 277
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 278
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 279
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 280
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 281
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 282
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_3

    .line 283
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->watcher:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v0, v2}, Lcom/kaizo/lol/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_1

    .line 285
    :cond_3
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->watcher:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/kaizo/lol/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 287
    :goto_1
    return-void
.end method

.method private startRootFlow()V
    .locals 2

    .line 873
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rootBusy:Z

    if-eqz v0, :cond_0

    .line 874
    return-void

    .line 876
    :cond_0
    invoke-static {}, Lcom/kaizo/lol/Adb;->hasIdentity()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v0}, Lcom/kaizo/lol/Policy;->paired()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 882
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rootBusy:Z

    .line 883
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootLog:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 884
    const-string v0, "Rooting the headset\u2026"

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootHeadline:Ljava/lang/String;

    .line 885
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootLog:Ljava/lang/StringBuilder;

    const-string v1, "Starting. Keep Kaizoku open.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 886
    const-string v0, "home"

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    .line 887
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda38;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 982
    return-void

    .line 877
    :cond_2
    :goto_0
    const-string v0, "Pair Kaizoku first: Setup, Wireless debugging, six-digit code."

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 878
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v0, v1}, Lcom/kaizo/lol/Policy;->setupDone(Z)V

    .line 879
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->setupStep(I)V

    .line 880
    return-void
.end method

.method private startScreen(Ljava/lang/String;Z)V
    .locals 7

    .line 338
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 339
    sget v1, Lcom/kaizo/lol/Ui;->BG:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 340
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 341
    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 342
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42c00000    # 96.0f

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 343
    const/4 v4, 0x1

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 344
    const/16 v5, 0x60

    invoke-direct {p0, v5}, Lcom/kaizo/lol/MainActivity;->logoMark(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v0, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    const-string v3, "Kaizoku"

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v3

    .line 346
    const/4 v5, 0x2

    invoke-virtual {v3, v5, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 347
    sget v2, Lcom/kaizo/lol/Ui;->LEAF:I

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 348
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 349
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v5, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 350
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    if-eqz p2, :cond_0

    sget v3, Lcom/kaizo/lol/Ui;->TEXT:I

    goto :goto_0

    :cond_0
    sget v3, Lcom/kaizo/lol/Ui;->MUTED:I

    :goto_0
    const/16 v5, 0xf

    invoke-static {p0, p1, v5, v3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p1

    .line 352
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 353
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p1, v6, v1, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 354
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    if-eqz p2, :cond_1

    .line 356
    const-string p1, "Try again"

    invoke-static {p0, p1}, Lcom/kaizo/lol/Ui;->primary(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object p1

    .line 357
    new-instance p2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda35;

    invoke-direct {p2, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda35;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 361
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 363
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 364
    iput v4, p2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 365
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 367
    :cond_1
    invoke-virtual {p0, v0}, Lcom/kaizo/lol/MainActivity;->setContentView(Landroid/view/View;)V

    .line 368
    return-void
.end method

.method private statusRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    .locals 6

    .line 674
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 675
    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 676
    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    const/16 v2, 0xe

    invoke-static {p0, p1, v2, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p1

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v1, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 678
    invoke-static {p0, p2, v2, p3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p1

    .line 679
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 680
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 681
    return-object v0
.end method

.method private termPage()Landroid/view/View;
    .locals 13

    .line 1184
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->pageBox()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1185
    const-string v1, "Terminal"

    const-string v2, "Run commands on the headset. Type help for the command list."

    invoke-direct {p0, v1, v2}, Lcom/kaizo/lol/MainActivity;->pageHead(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1187
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->codePanel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1188
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p0, v6}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v1, v3, v4, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1190
    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->termOut:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xd

    sget v5, Lcom/kaizo/lol/Ui;->CODE_TEXT:I

    invoke-static {p0, v3, v4, v5}, Lcom/kaizo/lol/Ui;->mono(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/kaizo/lol/MainActivity;->termView:Landroid/widget/TextView;

    .line 1191
    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->termView:Landroid/widget/TextView;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 1192
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/kaizo/lol/MainActivity;->termScroll:Landroid/widget/ScrollView;

    .line 1193
    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->termScroll:Landroid/widget/ScrollView;

    iget-object v5, p0, Lcom/kaizo/lol/MainActivity;->termView:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1194
    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->termScroll:Landroid/widget/ScrollView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1196
    invoke-direct {p0, v1}, Lcom/kaizo/lol/MainActivity;->addRule(Landroid/widget/LinearLayout;)V

    .line 1198
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1199
    const/high16 v5, 0x41100000    # 9.0f

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x40800000    # 4.0f

    invoke-static {p0, v11}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v3, v8, v10, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1200
    iget-boolean v10, p0, Lcom/kaizo/lol/MainActivity;->shellRoot:Z

    if-eqz v10, :cond_0

    const-string v10, "#"

    goto :goto_0

    :cond_0
    const-string v10, "$"

    :goto_0
    const/16 v11, 0xe

    sget v12, Lcom/kaizo/lol/Ui;->LEAF:I

    invoke-static {p0, v10, v11, v12}, Lcom/kaizo/lol/Ui;->mono(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v10

    .line 1201
    sget-object v11, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v10, v11, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1202
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1203
    new-instance v11, Landroid/widget/EditText;

    invoke-direct {v11, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1204
    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1205
    const/4 v4, 0x0

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1206
    const-string v4, "Type a command"

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1207
    sget v4, Lcom/kaizo/lol/Ui;->FAINT:I

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1208
    sget v4, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1209
    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1210
    const/4 v4, 0x2

    invoke-virtual {v11, v4, v2}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 1211
    const v4, 0x10000006

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1212
    new-instance v4, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda36;

    invoke-direct {v4, p0, v11, v10}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda36;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/EditText;Landroid/widget/TextView;)V

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 1218
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v4, v8, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1220
    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1221
    invoke-virtual {v3, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1222
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1224
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1226
    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1227
    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1229
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1230
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v8, v2, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1231
    const-string v2, "\u2191"

    const-string v3, "clear"

    const-string v4, "su"

    const-string v5, "exit"

    const-string v7, "id"

    filled-new-array {v4, v5, v7, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    :goto_1
    const/4 v3, 0x5

    if-ge v8, v3, :cond_1

    aget-object v3, v2, v8

    .line 1232
    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v4

    .line 1233
    new-instance v5, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda37;

    invoke-direct {v5, p0, v3, v11, v10}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda37;-><init>(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/TextView;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1245
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1247
    invoke-static {p0, v6}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1248
    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1231
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 1250
    :cond_1
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1251
    return-object v0
.end method

.method private toast(Ljava/lang/String;)V
    .locals 7

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->notice:Landroid/widget/TextView;

    if-nez v0, :cond_have

    const-string v1, ""

    const/16 v2, 0xd

    sget v3, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-static {p0, v1, v2, v3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    sget v1, Lcom/kaizo/lol/Ui;->APP:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const/16 v3, 0x31

    invoke-direct {v1, v2, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->notice:Landroid/widget/TextView;

    :cond_have
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->noticeHide:Ljava/lang/Runnable;

    if-eqz v1, :cond_nopending

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_nopending
    const/high16 v2, 0x42200000    # 40.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    neg-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v5, 0xb4

    invoke-virtual {v1, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    new-instance v1, Lcom/kaizo/lol/Kz$HideNotice;

    invoke-direct {v1, v0}, Lcom/kaizo/lol/Kz$HideNotice;-><init>(Landroid/widget/TextView;)V

    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->noticeHide:Ljava/lang/Runnable;

    const-wide/16 v5, 0x898

    invoke-virtual {v0, v1, v5, v6}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private toolPage(Ljava/lang/String;)Landroid/view/View;
    .locals 10

    .line 1364
    nop

    .line 1365
    sget-object v0, Lcom/kaizo/lol/MainActivity;->TOOLS:[Lcom/kaizo/lol/MainActivity$Tool;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_1

    aget-object v5, v0, v4

    .line 1366
    iget-object v6, v5, Lcom/kaizo/lol/MainActivity$Tool;->id:Ljava/lang/String;

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1367
    move-object v2, v5

    .line 1365
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1370
    :cond_1
    if-nez v2, :cond_2

    move-object v0, p1

    goto :goto_1

    :cond_2
    iget-object v0, v2, Lcom/kaizo/lol/MainActivity$Tool;->label:Ljava/lang/String;

    .line 1371
    :goto_1
    if-nez v2, :cond_3

    const-string v1, ""

    goto :goto_2

    :cond_3
    iget-object v1, v2, Lcom/kaizo/lol/MainActivity$Tool;->desc:Ljava/lang/String;

    .line 1373
    :goto_2
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->pageBox()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1374
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1375
    const-string v5, "\u2039  Back"

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v5

    .line 1376
    new-instance v6, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda78;

    invoke-direct {v6, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda78;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1380
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1381
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1382
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1384
    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {p0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1385
    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1386
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1387
    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->subtitle(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1389
    :cond_4
    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1390
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1392
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1393
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1394
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1395
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1397
    invoke-static {p0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1398
    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1400
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v4, 0x1

    sparse-switch v1, :sswitch_data_0

    :cond_5
    goto/16 :goto_3

    :sswitch_0
    const-string v1, "history"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/16 v5, 0x9

    goto/16 :goto_3

    :sswitch_1
    const-string v1, "procs"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    move v5, v4

    goto :goto_3

    :sswitch_2
    const-string v1, "power"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/16 v5, 0xa

    goto :goto_3

    :sswitch_3
    const-string v1, "files"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    move v5, v3

    goto :goto_3

    :sswitch_4
    const-string v1, "logs"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v5, 0x2

    goto :goto_3

    :sswitch_5
    const-string v1, "hide"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v5, 0x6

    goto :goto_3

    :sswitch_6
    const-string v1, "pc"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/16 v5, 0x8

    goto :goto_3

    :sswitch_7
    const-string v1, "tweaks"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v5, 0x7

    goto :goto_3

    :sswitch_8
    const-string v1, "onroot"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v5, 0x5

    goto :goto_3

    :sswitch_9
    const-string v1, "freeze"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v5, 0x4

    goto :goto_3

    :sswitch_a
    const-string v1, "device"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 v5, 0x3

    :goto_3
    packed-switch v5, :pswitch_data_0

    .line 1437
    const/16 p1, 0xd

    sget v1, Lcom/kaizo/lol/Ui;->FAINT:I

    const-string v3, "Nothing here."

    invoke-static {p0, v3, p1, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_5

    .line 1434
    :pswitch_0
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->powerTool(Landroid/widget/LinearLayout;)V

    .line 1435
    goto :goto_5

    .line 1431
    :pswitch_1
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->historyTool(Landroid/widget/LinearLayout;)V

    .line 1432
    goto :goto_5

    .line 1428
    :pswitch_2
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->pcTool(Landroid/widget/LinearLayout;)V

    .line 1429
    goto :goto_5

    .line 1425
    :pswitch_3
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->tweaksTool(Landroid/widget/LinearLayout;)V

    .line 1426
    goto :goto_5

    .line 1422
    :pswitch_4
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->hideTool(Landroid/widget/LinearLayout;)V

    .line 1423
    goto :goto_5

    .line 1419
    :pswitch_5
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->onRootTool(Landroid/widget/LinearLayout;)V

    .line 1420
    goto :goto_5

    .line 1416
    :pswitch_6
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->freezeTool(Landroid/widget/LinearLayout;)V

    .line 1417
    goto :goto_5

    .line 1413
    :pswitch_7
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->deviceTool(Landroid/widget/LinearLayout;)V

    .line 1414
    goto :goto_5

    .line 1410
    :pswitch_8
    const-string p1, "logcat -d -v brief -t 300"

    invoke-direct {p0, v0, p1, v4}, Lcom/kaizo/lol/MainActivity;->outputTool(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V

    .line 1411
    goto :goto_5

    .line 1407
    :pswitch_9
    const-string p1, "ps -A -o PID,RSS,NAME 2>/dev/null || ps"

    invoke-direct {p0, v0, p1, v3}, Lcom/kaizo/lol/MainActivity;->outputTool(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V

    .line 1408
    goto :goto_5

    .line 1404
    :pswitch_a
    iget-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz p1, :cond_6

    const-string p1, "/"

    goto :goto_4

    :cond_6
    const-string p1, "/sdcard/"

    :goto_4
    invoke-direct {p0, v0, p1}, Lcom/kaizo/lol/MainActivity;->filesTool(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 1405
    nop

    .line 1439
    :goto_5
    return-object v2

    :sswitch_data_0
    .sparse-switch
        -0x4f94e1aa -> :sswitch_a
        -0x4b7bc569 -> :sswitch_9
        -0x3c5278bf -> :sswitch_8
        -0x335187f9 -> :sswitch_7
        0xdf3 -> :sswitch_6
        0x30dd42 -> :sswitch_5
        0x32c5af -> :sswitch_4
        0x5ceba77 -> :sswitch_3
        0x65e8905 -> :sswitch_2
        0x65fc7dd -> :sswitch_1
        0x373fe494 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private toolsPage()Landroid/view/View;
    .locals 11

    .line 1337
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->pageBox()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1338
    const-string v1, "Tools"

    const-string v2, "Headset controls, root hiding and bypasses."

    invoke-direct {p0, v1, v2}, Lcom/kaizo/lol/MainActivity;->pageHead(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1339
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1340
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    sget-object v4, Lcom/kaizo/lol/MainActivity;->TOOLS:[Lcom/kaizo/lol/MainActivity$Tool;

    array-length v4, v4

    if-ge v3, v4, :cond_1

    .line 1341
    sget-object v4, Lcom/kaizo/lol/MainActivity;->TOOLS:[Lcom/kaizo/lol/MainActivity$Tool;

    aget-object v4, v4, v3

    .line 1342
    iget v5, v4, Lcom/kaizo/lol/MainActivity$Tool;->icon:I

    iget-object v6, v4, Lcom/kaizo/lol/MainActivity$Tool;->label:Ljava/lang/String;

    iget-object v7, v4, Lcom/kaizo/lol/MainActivity$Tool;->desc:Ljava/lang/String;

    sget v8, Lcom/kaizo/lol/Ui;->FAINT:I

    .line 1343
    const v9, 0x7f020006

    const/16 v10, 0x12

    invoke-static {p0, v9, v10, v8}, Lcom/kaizo/lol/Ui;->icon(Landroid/content/Context;III)Landroid/widget/ImageView;

    move-result-object v8

    .line 1342
    invoke-static {p0, v5, v6, v7, v8}, Lcom/kaizo/lol/Ui;->iconRow(Landroid/content/Context;ILjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1344
    new-instance v6, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v6, p0, v4}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/MainActivity$Tool;)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1348
    invoke-static {v5}, Lcom/kaizo/lol/Ui;->ripple(Landroid/view/View;)V

    .line 1349
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1350
    sget-object v4, Lcom/kaizo/lol/MainActivity;->TOOLS:[Lcom/kaizo/lol/MainActivity$Tool;

    array-length v4, v4

    add-int/lit8 v4, v4, -0x1

    if-ge v3, v4, :cond_0

    .line 1351
    invoke-direct {p0, v1}, Lcom/kaizo/lol/MainActivity;->addRule(Landroid/widget/LinearLayout;)V

    .line 1340
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1354
    :cond_1
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1355
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1356
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1358
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1359
    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1360
    return-object v0
.end method

.method private tweakFailed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 1924
    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1927
    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const-string p2, "The command did not finish."

    .line 1928
    :cond_2
    move-object v3, p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v0, " failed"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v5, p2

    const-string v6, "OK"

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lcom/kaizo/lol/Ui;->confirm(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)V

    return-void

    .line 1925
    :cond_3
    :goto_0
    return-void
.end method

.method private static tweakLine(Lcom/kaizo/lol/Tweaks$Tweak;Lcom/kaizo/lol/Tweaks$Result;Z)Ljava/lang/String;
    .locals 1

    .line 1913
    iget-boolean v0, p0, Lcom/kaizo/lol/Tweaks$Tweak;->action:Z

    iget-object p0, p0, Lcom/kaizo/lol/Tweaks$Tweak;->label:Ljava/lang/String;

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_1

    const-string p2, " on"

    goto :goto_0

    :cond_1
    const-string p2, " off"

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1914
    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1915
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-boolean v0, p1, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    if-eqz v0, :cond_2

    const-string v0, ": done"

    goto :goto_2

    :cond_2
    const-string v0, ": failed"

    :goto_2
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1916
    iget-object p0, p1, Lcom/kaizo/lol/Tweaks$Result;->text:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    .line 1917
    const/16 p0, 0xa

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p1, Lcom/kaizo/lol/Tweaks$Result;->text:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1919
    :cond_3
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private tweakRow(Lcom/kaizo/lol/Tweaks$Tweak;Landroid/view/View;)Landroid/widget/LinearLayout;
    .locals 6

    .line 1892
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1893
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1894
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1895
    iget-object v3, p1, Lcom/kaizo/lol/Tweaks$Tweak;->label:Ljava/lang/String;

    const/16 v4, 0xe

    sget v5, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-static {p0, v3, v4, v5}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v3

    .line 1896
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1897
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1898
    iget-object p1, p1, Lcom/kaizo/lol/Tweaks$Tweak;->desc:Ljava/lang/String;

    const-string v3, "\n"

    const-string v4, " "

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const/16 v3, 0xc

    sget v4, Lcom/kaizo/lol/Ui;->FAINT:I

    invoke-static {p0, p1, v3, v4}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p1

    .line 1899
    const/4 v3, 0x0

    const v4, 0x3f8ccccd    # 1.1f

    invoke-virtual {p1, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1900
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1901
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v5, -0x2

    invoke-direct {p1, v4, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1903
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1904
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1906
    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1907
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1908
    return-object v0
.end method

.method private tweaksTool(Landroid/widget/LinearLayout;)V
    .locals 12

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->kzSoundRow(Landroid/widget/LinearLayout;)V

    .line 1789
    sget v0, Lcom/kaizo/lol/Ui;->MUTED:I

    const-string v1, "All 20 bypasses from Tiramisu. Every switch starts on and runs each time you take root, and the two Run buttons run at root too. Some changes last until the headset restarts; settings, controllers, USB and disabled packages stay until you switch them off. Internet Kill Switch starts off because it cuts all internet and Kaizoku\'s own ADB link."

    const/16 v2, 0xd

    invoke-static {p0, v1, v2, v0}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1795
    const/4 v1, 0x0

    const v3, 0x3f933333    # 1.15f

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1796
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1798
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->codePanel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1799
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1800
    sget v1, Lcom/kaizo/lol/Ui;->CODE_TEXT:I

    const-string v3, "Nothing ran yet."

    const/16 v4, 0xc

    invoke-static {p0, v3, v4, v1}, Lcom/kaizo/lol/Ui;->mono(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1801
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 1802
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1803
    invoke-direct {p0, p1, v0, v4}, Lcom/kaizo/lol/MainActivity;->addTop(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1805
    nop

    .line 1806
    nop

    .line 1807
    nop

    .line 1808
    nop

    .line 1809
    sget-object v0, Lcom/kaizo/lol/Tweaks;->ALL:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v4, ""

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/kaizo/lol/Tweaks$Tweak;

    .line 1810
    iget-object v9, v8, Lcom/kaizo/lol/Tweaks$Tweak;->group:Ljava/lang/String;

    .line 1811
    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1

    .line 1812
    nop

    .line 1813
    sget v4, Lcom/kaizo/lol/Ui;->LEAF:I

    invoke-static {p0, v9, v2, v4}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v4

    .line 1814
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1815
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 1816
    if-eqz v3, :cond_0

    const/high16 v3, 0x41800000    # 16.0f

    goto :goto_1

    :cond_0
    const/high16 v3, 0x41a00000    # 20.0f

    :goto_1
    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1817
    invoke-virtual {p1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1818
    nop

    .line 1819
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1820
    const/4 v4, 0x6

    invoke-direct {p0, p1, v3, v4}, Lcom/kaizo/lol/MainActivity;->addTop(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 1821
    move-object v5, v3

    move v3, v6

    move v7, v3

    move-object v4, v9

    .line 1823
    :cond_1
    if-lez v7, :cond_2

    .line 1824
    invoke-direct {p0, v5}, Lcom/kaizo/lol/MainActivity;->addRule(Landroid/widget/LinearLayout;)V

    .line 1826
    :cond_2
    add-int/lit8 v7, v7, 0x1

    .line 1827
    iget-boolean v9, v8, Lcom/kaizo/lol/Tweaks$Tweak;->action:Z

    if-eqz v9, :cond_3

    .line 1828
    const-string v9, "Run"

    invoke-static {p0, v9}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v9

    .line 1829
    invoke-direct {p0, v8, v9}, Lcom/kaizo/lol/MainActivity;->tweakRow(Lcom/kaizo/lol/Tweaks$Tweak;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 1830
    new-instance v11, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda49;

    invoke-direct {v11, p0, v9, v1, v8}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda49;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/Button;Landroid/widget/TextView;Lcom/kaizo/lol/Tweaks$Tweak;)V

    invoke-virtual {v9, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1851
    new-instance v8, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda50;

    invoke-direct {v8, v9}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda50;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1852
    invoke-static {v10}, Lcom/kaizo/lol/Ui;->ripple(Landroid/view/View;)V

    .line 1853
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1854
    goto :goto_0

    .line 1856
    :cond_3
    new-instance v9, Lcom/kaizo/lol/Ui$Switch;

    iget-object v10, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-static {v10, v8}, Lcom/kaizo/lol/Tweaks;->isOn(Lcom/kaizo/lol/Policy;Lcom/kaizo/lol/Tweaks$Tweak;)Z

    move-result v10

    invoke-direct {v9, p0, v10}, Lcom/kaizo/lol/Ui$Switch;-><init>(Landroid/content/Context;Z)V

    .line 1857
    invoke-direct {p0, v8, v9}, Lcom/kaizo/lol/MainActivity;->tweakRow(Lcom/kaizo/lol/Tweaks$Tweak;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 1858
    new-instance v11, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda51;

    invoke-direct {v11, p0, v9, v8, v1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda51;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Ui$Switch;Lcom/kaizo/lol/Tweaks$Tweak;Landroid/widget/TextView;)V

    invoke-virtual {v9, v11}, Lcom/kaizo/lol/Ui$Switch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1884
    new-instance v8, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda52;

    invoke-direct {v8, v9}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda52;-><init>(Lcom/kaizo/lol/Ui$Switch;)V

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1885
    invoke-static {v10}, Lcom/kaizo/lol/Ui;->ripple(Landroid/view/View;)V

    .line 1886
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1887
    goto/16 :goto_0

    .line 1888
    :cond_4
    return-void
.end method

.method private wide()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 669
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$addTab$6$lol-stripes-groot-MainActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 419
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 420
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    .line 421
    return-void
.end method

.method synthetic lambda$appendRootLog$31$lol-stripes-groot-MainActivity()V
    .locals 2

    .line 990
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootLogScroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method synthetic lambda$appsPage$34$lol-stripes-groot-MainActivity(Landroid/widget/LinearLayout;Landroid/view/View;Z)V
    .locals 2

    .line 1027
    sget p2, Lcom/kaizo/lol/Ui;->SURFACE:I

    .line 1028
    if-eqz p3, :cond_0

    sget v0, Lcom/kaizo/lol/Ui;->LEAF:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/kaizo/lol/Ui;->LINE2:I

    :goto_0
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    if-eqz p3, :cond_1

    const/high16 p3, 0x40000000    # 2.0f

    invoke-static {p0, p3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p3

    goto :goto_1

    :cond_1
    const/4 p3, 0x0

    .line 1027
    :goto_1
    invoke-static {p2, v0, v1, p3}, Lcom/kaizo/lol/Ui;->box(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method synthetic lambda$appsPage$35$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1052
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1053
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->onlySuperuser:Z

    .line 1054
    const-string p1, "apps"

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    .line 1055
    return-void
.end method

.method synthetic lambda$appsPage$36$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1057
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1058
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->onlySuperuser:Z

    .line 1059
    const-string p1, "apps"

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    .line 1060
    return-void
.end method

.method synthetic lambda$askWirelessAtBoot$18$lol-stripes-groot-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 846
    invoke-static {p0}, Lcom/kaizo/lol/Sys;->openWirelessDebugging(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 847
    const-string p1, "That page would not open. Settings, Developer options, Wireless debugging."

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 849
    :cond_0
    return-void
.end method

.method synthetic lambda$checkRoot$11$lol-stripes-groot-MainActivity(ZZLjava/util/List;)V
    .locals 4

    .line 699
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    .line 700
    iput-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    .line 701
    const/4 v1, 0x1

    if-eqz p1, :cond_0

    if-nez v0, :cond_0

    .line 703
    iput-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->shellRoot:Z

    .line 705
    :cond_0
    if-eqz p2, :cond_2

    if-eqz p1, :cond_2

    .line 706
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    const-string v3, "Kaizoku took root"

    invoke-virtual {v2, v3}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 707
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 708
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ne p3, v1, :cond_1

    const-string p3, " script"

    goto :goto_0

    :cond_1
    const-string p3, " scripts"

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Ran "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 711
    :cond_2
    if-eqz p1, :cond_3

    .line 712
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->refreshRootStatus()V

    goto :goto_1

    .line 713
    :cond_3
    if-eqz p2, :cond_4

    .line 714
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->startRootFlow()V

    .line 715
    return-void

    .line 717
    :cond_4
    :goto_1
    iget-boolean p3, p0, Lcom/kaizo/lol/MainActivity;->inSetup:Z

    if-eqz p3, :cond_5

    .line 718
    return-void

    .line 720
    :cond_5
    iget-object p3, p0, Lcom/kaizo/lol/MainActivity;->page:Ljava/lang/String;

    const-string v1, "home"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_7

    if-nez p2, :cond_6

    if-eq v0, p1, :cond_7

    .line 721
    :cond_6
    invoke-direct {p0, v1}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    .line 723
    :cond_7
    return-void
.end method

.method synthetic lambda$checkRoot$12$lol-stripes-groot-MainActivity(Z)V
    .locals 6

    .line 687
    invoke-static {}, Lcom/kaizo/lol/Shell;->haveRoot()Z

    move-result v0

    .line 688
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 689
    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 690
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v2}, Lcom/kaizo/lol/Policy;->scripts()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 691
    const-string v4, "\\|"

    const/4 v5, 0x3

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 692
    array-length v4, v3

    if-ne v4, v5, :cond_0

    const/4 v4, 0x0

    aget-object v4, v3, v4

    const-string v5, "1"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 693
    const/4 v4, 0x2

    aget-object v4, v3, v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    .line 694
    aget-object v3, v3, v5

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 696
    :cond_0
    goto :goto_0

    .line 698
    :cond_1
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v3, p0, v0, p1, v1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda27;-><init>(Lcom/kaizo/lol/MainActivity;ZZLjava/util/List;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 724
    return-void
.end method

.method synthetic lambda$developerButton$15$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 764
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 765
    invoke-static {p0}, Lcom/kaizo/lol/Sys;->openDeveloperSettings(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 766
    const-string p1, "Developer settings would not open. Open Settings, System, Developer options."

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 768
    :cond_0
    return-void
.end method

.method synthetic lambda$deviceTool$55$lol-stripes-groot-MainActivity(Landroid/widget/TextView;)V
    .locals 7

    .line 1545
    const-string v0, "cat /proc/meminfo | head -3"

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object v0

    .line 1546
    const-string v2, "df -h /data | tail -1"

    invoke-static {v1, v2}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object v2

    .line 1547
    const-string v3, "uptime"

    invoke-static {v1, v3}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object v3

    .line 1548
    const-string v4, "getprop ro.product.model"

    invoke-static {v1, v4}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object v1

    .line 1549
    iget-object v1, v1, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    iget-object v0, v0, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    iget-object v2, v2, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    iget-object v3, v3, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Model     "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "\nAndroid   "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\n\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1552
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda96;

    invoke-direct {v2, p1, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda96;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1553
    return-void
.end method

.method synthetic lambda$filesTool$50$lol-stripes-groot-MainActivity(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1492
    invoke-direct {p0, p3}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1493
    invoke-static {p2}, Lcom/kaizo/lol/MainActivity;->parent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/kaizo/lol/MainActivity;->filesTool(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 1494
    return-void
.end method

.method synthetic lambda$filesTool$51$lol-stripes-groot-MainActivity(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1512
    invoke-direct {p0, p4}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1513
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/kaizo/lol/MainActivity;->filesTool(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 1514
    return-void
.end method

.method synthetic lambda$filesTool$52$lol-stripes-groot-MainActivity(Landroid/widget/LinearLayout;Lcom/kaizo/lol/Shell$Out;Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 18

    .line 1477
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1478
    invoke-virtual/range {p2 .. p2}, Lcom/kaizo/lol/Shell$Out;->ok()Z

    move-result v5

    const/16 v6, 0xe

    const/high16 v7, 0x41900000    # 18.0f

    const/high16 v8, 0x41600000    # 14.0f

    if-nez v5, :cond_2

    .line 1479
    iget-object v2, v2, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    const-string v3, "Permission denied"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1480
    iget-boolean v2, v0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz v2, :cond_0

    const-string v2, "Kaizoku may not read that folder."

    goto :goto_0

    .line 1481
    :cond_0
    const-string v2, "Take root on the Home screen to read this one."

    goto :goto_0

    .line 1482
    :cond_1
    const-string v2, "Could not read that folder."

    .line 1483
    :goto_0
    sget v3, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {v0, v2, v6, v3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v2

    .line 1484
    invoke-static {v0, v8}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v8}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1485
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1486
    return-void

    .line 1488
    :cond_2
    nop

    .line 1489
    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const v10, 0x7f020009

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-nez v9, :cond_3

    .line 1490
    const-string v9, ".."

    const-string v14, "Up one folder"

    invoke-static {v0, v10, v9, v14, v11}, Lcom/kaizo/lol/Ui;->iconRow(Landroid/content/Context;ILjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 1491
    new-instance v14, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda81;

    invoke-direct {v14, v0, v4, v3}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda81;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    invoke-virtual {v9, v14}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1495
    invoke-static {v9}, Lcom/kaizo/lol/Ui;->ripple(Landroid/view/View;)V

    .line 1496
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v1, v9, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1497
    move v9, v13

    goto :goto_1

    .line 1489
    :cond_3
    move v9, v12

    .line 1499
    :goto_1
    iget-object v2, v2, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    const-string v14, "\n"

    invoke-virtual {v2, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v14, v2

    move v15, v12

    :goto_2
    if-ge v15, v14, :cond_9

    aget-object v16, v2, v15

    .line 1500
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 1501
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_4

    .line 1502
    goto :goto_5

    .line 1504
    :cond_4
    invoke-virtual {v10, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v16

    .line 1505
    if-lez v9, :cond_5

    .line 1506
    invoke-direct/range {p0 .. p1}, Lcom/kaizo/lol/MainActivity;->addRule(Landroid/widget/LinearLayout;)V

    .line 1508
    :cond_5
    if-eqz v16, :cond_6

    const v7, 0x7f020009

    goto :goto_3

    :cond_6
    const v17, 0x7f020008

    move/from16 v7, v17

    .line 1509
    :goto_3
    if-eqz v16, :cond_7

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v17

    add-int/lit8 v8, v17, -0x1

    invoke-virtual {v10, v12, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :cond_7
    move-object v8, v10

    .line 1508
    :goto_4
    invoke-static {v0, v7, v8, v11, v11}, Lcom/kaizo/lol/Ui;->iconRow(Landroid/content/Context;ILjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 1510
    if-eqz v16, :cond_8

    .line 1511
    new-instance v8, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda82;

    invoke-direct {v8, v0, v4, v3, v10}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda82;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1515
    invoke-static {v7}, Lcom/kaizo/lol/Ui;->ripple(Landroid/view/View;)V

    .line 1517
    :cond_8
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1518
    add-int/lit8 v9, v9, 0x1

    .line 1499
    :goto_5
    add-int/lit8 v15, v15, 0x1

    const/high16 v7, 0x41900000    # 18.0f

    const/high16 v8, 0x41600000    # 14.0f

    const v10, 0x7f020009

    goto :goto_2

    .line 1520
    :cond_9
    if-nez v9, :cond_a

    .line 1521
    const-string v2, "This folder is empty."

    sget v3, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {v0, v2, v6, v3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object v2

    .line 1522
    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v4, v6, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1523
    invoke-direct/range {p0 .. p0}, Lcom/kaizo/lol/MainActivity;->wide()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1525
    :cond_a
    return-void
.end method

.method synthetic lambda$filesTool$53$lol-stripes-groot-MainActivity(ZLjava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    .locals 7

    .line 1475
    invoke-static {p2}, Lcom/kaizo/lol/MainActivity;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ls -1Ap "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object v4

    .line 1476
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda59;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p3

    move-object v5, p2

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda59;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/LinearLayout;Lcom/kaizo/lol/Shell$Out;Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1526
    return-void
.end method

.method synthetic lambda$fillAppList$38$lol-stripes-groot-MainActivity(Landroid/content/Context;Lcom/kaizo/lol/Sys$App;Landroid/widget/ImageView;)V
    .locals 2

    .line 1141
    iget-object v0, p2, Lcom/kaizo/lol/Sys$App;->pkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/kaizo/lol/Sys;->iconFor(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1142
    if-eqz p1, :cond_0

    .line 1143
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda67;

    invoke-direct {v1, p2, p1, p3}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda67;-><init>(Lcom/kaizo/lol/Sys$App;Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1148
    :cond_0
    return-void
.end method

.method synthetic lambda$fillAppList$39$lol-stripes-groot-MainActivity()V
    .locals 2

    .line 1162
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-static {p0, v0}, Lcom/kaizo/lol/Hider;->sync(Landroid/content/Context;Lcom/kaizo/lol/Policy;)Lcom/kaizo/lol/Hider$Status;

    .line 1163
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda30;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1164
    return-void
.end method

.method synthetic lambda$fillAppList$40$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Sys$App;Lcom/kaizo/lol/Ui$Switch;Landroid/view/View;)V
    .locals 3

    .line 1151
    invoke-direct {p0, p3}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1152
    iget-object p3, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    iget-object v0, p1, Lcom/kaizo/lol/Sys$App;->pkg:Ljava/lang/String;

    invoke-virtual {p3, v0}, Lcom/kaizo/lol/Policy;->has(Ljava/lang/String;)Z

    move-result p3

    .line 1153
    xor-int/lit8 p3, p3, 0x1

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    iget-object v1, p1, Lcom/kaizo/lol/Sys$App;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1, p3}, Lcom/kaizo/lol/Policy;->set(Ljava/lang/String;Z)V

    .line 1154
    invoke-virtual {p2, p3}, Lcom/kaizo/lol/Ui$Switch;->setOn(Z)V

    .line 1155
    iget-object p2, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    if-eqz p3, :cond_0

    const-string v0, "Gave superuser to "

    goto :goto_0

    :cond_0
    const-string v0, "Took superuser from "

    :goto_0
    iget-object v1, p1, Lcom/kaizo/lol/Sys$App;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 1156
    iget-object p1, p1, Lcom/kaizo/lol/Sys$App;->name:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    if-eqz p3, :cond_1

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " was given superuser"

    goto :goto_1

    :cond_1
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " lost superuser"

    :goto_1
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1157
    iget-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->onlySuperuser:Z

    if-eqz p1, :cond_2

    if-nez p3, :cond_2

    .line 1158
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->fillAppList()V

    .line 1160
    :cond_2
    iget-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz p1, :cond_3

    .line 1161
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda61;

    invoke-direct {p2, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda61;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1166
    :cond_3
    return-void
.end method

.method synthetic lambda$freezeTool$57$lol-stripes-groot-MainActivity(Landroid/widget/Button;Lcom/kaizo/lol/Shell$Out;Lcom/kaizo/lol/Sys$App;)V
    .locals 2

    .line 1585
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1586
    invoke-virtual {p2}, Lcom/kaizo/lol/Shell$Out;->ok()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p3, Lcom/kaizo/lol/Sys$App;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " frozen"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object p1, p3, Lcom/kaizo/lol/Sys$App;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Could not freeze "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1587
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {p2}, Lcom/kaizo/lol/Shell$Out;->ok()Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "Froze "

    goto :goto_1

    :cond_1
    const-string p2, "Failed to freeze "

    :goto_1
    iget-object p3, p3, Lcom/kaizo/lol/Sys$App;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 1588
    return-void
.end method

.method synthetic lambda$freezeTool$58$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Sys$App;Landroid/widget/Button;)V
    .locals 3

    .line 1583
    iget-object v0, p1, Lcom/kaizo/lol/Sys$App;->pkg:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pm disable-user --user 0 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object v0

    .line 1584
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {v2, p0, p2, v0, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda24;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/Button;Lcom/kaizo/lol/Shell$Out;Lcom/kaizo/lol/Sys$App;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1589
    return-void
.end method

.method synthetic lambda$freezeTool$59$lol-stripes-groot-MainActivity(Landroid/widget/Button;Lcom/kaizo/lol/Sys$App;Landroid/view/View;)V
    .locals 1

    .line 1576
    invoke-direct {p0, p3}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1577
    iget-boolean p3, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-nez p3, :cond_0

    .line 1578
    const-string p1, "Take root first"

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1579
    return-void

    .line 1581
    :cond_0
    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1582
    iget-object p3, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p2, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Sys$App;Landroid/widget/Button;)V

    invoke-interface {p3, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1590
    return-void
.end method

.method synthetic lambda$hideTool$63$lol-stripes-groot-MainActivity()V
    .locals 2

    .line 1693
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-static {p0, v0}, Lcom/kaizo/lol/Hider;->sync(Landroid/content/Context;Lcom/kaizo/lol/Policy;)Lcom/kaizo/lol/Hider$Status;

    .line 1694
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda30;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1695
    return-void
.end method

.method synthetic lambda$hideTool$64$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Ui$Switch;Landroid/view/View;)V
    .locals 0

    .line 1686
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1687
    invoke-virtual {p1}, Lcom/kaizo/lol/Ui$Switch;->isOn()Z

    move-result p2

    .line 1688
    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Lcom/kaizo/lol/Ui$Switch;->setOn(Z)V

    .line 1689
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {p1, p2}, Lcom/kaizo/lol/Policy;->hideOn(Z)V

    .line 1690
    iget-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-eqz p1, :cond_1

    .line 1691
    if-eqz p2, :cond_0

    const-string p1, "Root hiding is on"

    goto :goto_0

    :cond_0
    const-string p1, "Root hiding is off"

    :goto_0
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1692
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {p2, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda28;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_2

    .line 1697
    :cond_1
    if-eqz p2, :cond_2

    const-string p1, "Saved. It turns on with root."

    goto :goto_1

    :cond_2
    const-string p1, "Saved"

    :goto_1
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1699
    :goto_2
    return-void
.end method

.method synthetic lambda$hideTool$66$lol-stripes-groot-MainActivity(Landroid/widget/Button;)V
    .locals 1

    .line 1743
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1744
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->refreshRootStatus()V

    .line 1745
    const-string p1, "Root hiding is up to date"

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1746
    return-void
.end method

.method synthetic lambda$hideTool$67$lol-stripes-groot-MainActivity(Landroid/widget/Button;)V
    .locals 2

    .line 1741
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-static {p0, v0}, Lcom/kaizo/lol/Hider;->sync(Landroid/content/Context;Lcom/kaizo/lol/Policy;)Lcom/kaizo/lol/Hider$Status;

    .line 1742
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda83;

    invoke-direct {v1, p0, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda83;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1747
    return-void
.end method

.method synthetic lambda$hideTool$68$lol-stripes-groot-MainActivity(Landroid/widget/Button;Landroid/view/View;)V
    .locals 1

    .line 1738
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1739
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1740
    iget-object p2, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda58;

    invoke-direct {v0, p0, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda58;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/Button;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1748
    return-void
.end method

.method synthetic lambda$hideTool$69$lol-stripes-groot-MainActivity()V
    .locals 1

    .line 1763
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v0}, Lcom/kaizo/lol/Policy;->hideOn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1764
    invoke-static {}, Lcom/kaizo/lol/Hider;->stealth()Ljava/lang/String;

    .line 1766
    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/kaizo/lol/Hider;->reload(Z)Ljava/lang/String;

    .line 1767
    return-void
.end method

.method synthetic lambda$hideTool$70$lol-stripes-groot-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1761
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    const-string p2, "Restarted the apps to turn KumperHide on"

    invoke-virtual {p1, p2}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 1762
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda87;

    invoke-direct {p2, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda87;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1768
    return-void
.end method

.method synthetic lambda$hideTool$71$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 8

    .line 1753
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    move-object v2, p0

    const-string v3, "Restart the apps and VR shell?"

    const-string v4, "This restarts the headset\'s app framework: all apps and the VR shell close and reopen, about 30 seconds. Root stays on and KumperHide turns on."

    const-string v5, "Restart apps"

    const-string v6, "No"

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/kaizo/lol/MainActivity;)V

    new-instance v7, Lcom/kaizo/lol/Kz$RunClick;

    invoke-direct {v7, v0}, Lcom/kaizo/lol/Kz$RunClick;-><init>(Landroid/content/DialogInterface$OnClickListener;)V

    invoke-static/range {v2 .. v7}, Lcom/kaizo/lol/Ui;->confirm(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$homePage$10$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 650
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 651
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->setupStep(I)V

    .line 652
    return-void
.end method

.method synthetic lambda$homePage$7$lol-stripes-groot-MainActivity(Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    .line 583
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 584
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 585
    const-string p2, "Starting\u2026"

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 586
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->startRootFlow()V

    .line 587
    return-void
.end method

.method synthetic lambda$homePage$8$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Ui$Switch;Landroid/view/View;)V
    .locals 0

    .line 632
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 633
    invoke-virtual {p1}, Lcom/kaizo/lol/Ui$Switch;->isOn()Z

    move-result p2

    .line 634
    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Lcom/kaizo/lol/Ui$Switch;->setOn(Z)V

    .line 635
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {p1, p2}, Lcom/kaizo/lol/Policy;->autoRoot(Z)V

    .line 636
    if-eqz p2, :cond_0

    .line 637
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->prepareAutoRoot()V

    .line 639
    :cond_0
    return-void
.end method

.method synthetic lambda$loadApps$32$lol-stripes-groot-MainActivity(Ljava/util/List;)V
    .locals 1

    .line 1005
    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->apps:Ljava/util/List;

    .line 1006
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->page:Ljava/lang/String;

    const-string v0, "apps"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1008
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->fillAppList()V

    .line 1010
    :cond_0
    return-void
.end method

.method synthetic lambda$loadApps$33$lol-stripes-groot-MainActivity()V
    .locals 3

    .line 1003
    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/kaizo/lol/Sys;->apps(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 1004
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda57;

    invoke-direct {v2, p0, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda57;-><init>(Lcom/kaizo/lol/MainActivity;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1011
    return-void
.end method

.method synthetic lambda$onRootTool$60$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Ui$Switch;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1622
    invoke-direct {p0, p3}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1623
    invoke-virtual {p1}, Lcom/kaizo/lol/Ui$Switch;->isOn()Z

    move-result p3

    .line 1624
    xor-int/lit8 p3, p3, 0x1

    invoke-virtual {p1, p3}, Lcom/kaizo/lol/Ui$Switch;->setOn(Z)V

    .line 1625
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {p1, p2, p3}, Lcom/kaizo/lol/Policy;->setScript(Ljava/lang/String;Z)V

    .line 1626
    return-void
.end method

.method synthetic lambda$onRootTool$61$lol-stripes-groot-MainActivity(Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)Z
    .locals 0

    .line 1628
    iget-object p3, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {p3, p1}, Lcom/kaizo/lol/Policy;->removeScript(Ljava/lang/String;)V

    .line 1629
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->onRootTool(Landroid/widget/LinearLayout;)V

    .line 1630
    const-string p1, "Removed"

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1631
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$onRootTool$62$lol-stripes-groot-MainActivity(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 0

    .line 1661
    invoke-direct {p0, p4}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1662
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-interface {p4}, Landroid/text/Editable;->length()I

    move-result p4

    if-eqz p4, :cond_1

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-interface {p4}, Landroid/text/Editable;->length()I

    move-result p4

    if-nez p4, :cond_0

    goto :goto_0

    .line 1666
    :cond_0
    iget-object p4, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p1, p2}, Lcom/kaizo/lol/Policy;->addScript(Ljava/lang/String;Ljava/lang/String;)V

    .line 1667
    invoke-direct {p0, p3}, Lcom/kaizo/lol/MainActivity;->onRootTool(Landroid/widget/LinearLayout;)V

    .line 1668
    return-void

    .line 1663
    :cond_1
    :goto_0
    const-string p1, "Give it a name and a command"

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1664
    return-void
.end method

.method synthetic lambda$openVault$3$lol-stripes-groot-MainActivity(Z)V
    .locals 1

    .line 324
    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 327
    :cond_0
    if-eqz p1, :cond_1

    .line 328
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->startMain()V

    goto :goto_0

    .line 330
    :cond_1
    const-string p1, "Kaizoku\'s protected files could not be opened. Install the original APK again."

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/kaizo/lol/MainActivity;->startScreen(Ljava/lang/String;Z)V

    .line 332
    :goto_0
    return-void

    .line 325
    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$openVault$4$lol-stripes-groot-MainActivity(Landroid/content/Context;)V
    .locals 2

    .line 322
    invoke-static {p1}, Lcom/kaizo/lol/Vault;->open(Landroid/content/Context;)Z

    move-result p1

    .line 323
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda91;

    invoke-direct {v1, p0, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda91;-><init>(Lcom/kaizo/lol/MainActivity;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 333
    return-void
.end method

.method synthetic lambda$outputTool$49$lol-stripes-groot-MainActivity(ZLjava/lang/String;Landroid/widget/TextView;)V
    .locals 1

    .line 1451
    invoke-static {p1, p2}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object p1

    .line 1452
    iget-object p2, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda86;

    invoke-direct {v0, p3, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda86;-><init>(Landroid/widget/TextView;Lcom/kaizo/lol/Shell$Out;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1453
    return-void
.end method

.method synthetic lambda$paintTerm$45$lol-stripes-groot-MainActivity()V
    .locals 2

    .line 1302
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->termScroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method synthetic lambda$pcTool$80$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Shell$Out;Landroid/widget/TextView;Lcom/kaizo/lol/Shell$Out;)V
    .locals 1

    .line 1957
    iget-object p1, p1, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1958
    invoke-virtual {p3}, Lcom/kaizo/lol/Shell$Out;->ok()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 1960
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_0

    const-string p1, "<headset ip>"

    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "On. From your computer:\nadb connect "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ":5555"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1961
    :cond_1
    const-string p1, "Could not turn it on."

    .line 1958
    :goto_0
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1962
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    const-string p2, "Turned on wireless adb for a computer"

    invoke-virtual {p1, p2}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 1963
    return-void
.end method

.method synthetic lambda$pcTool$81$lol-stripes-groot-MainActivity(Landroid/widget/TextView;)V
    .locals 4

    .line 1951
    const-string v0, "setprop service.adb.tcp.port 5555"

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    .line 1952
    const-string v0, "stop adbd"

    invoke-static {v1, v0}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    .line 1953
    const-string v0, "start adbd"

    invoke-static {v1, v0}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object v0

    .line 1954
    const/4 v1, 0x0

    const-string v2, "ip route get 1 2>/dev/null | awk \'{print $7; exit}\'"

    invoke-static {v1, v2}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object v1

    .line 1956
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda60;

    invoke-direct {v3, p0, v1, p1, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda60;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Shell$Out;Landroid/widget/TextView;Lcom/kaizo/lol/Shell$Out;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1964
    return-void
.end method

.method synthetic lambda$pcTool$82$lol-stripes-groot-MainActivity(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 1945
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1946
    iget-boolean p2, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-nez p2, :cond_0

    .line 1947
    const-string p1, "Take root first"

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1948
    return-void

    .line 1950
    :cond_0
    iget-object p2, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda94;

    invoke-direct {v0, p0, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda94;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/TextView;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1965
    return-void
.end method

.method synthetic lambda$powerTool$84$lol-stripes-groot-MainActivity([Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2020
    iget-object p2, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {p3, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda9;-><init>([Ljava/lang/String;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$powerTool$85$lol-stripes-groot-MainActivity([Ljava/lang/String;Landroid/view/View;)V
    .locals 7

    .line 2009
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 2010
    iget-boolean p2, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-nez p2, :cond_0

    .line 2011
    const-string p1, "Take root first"

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 2012
    return-void

    .line 2014
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    aget-object v1, p1, v0

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v1, "?"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aget-object v1, p1, v0

    const-string v0, "Recovery"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_r1

    const-string v3, "Puts the device into recovery mode. The device will show \"No command\", this does NOT mean your headset is bricked, it simply means the recovery mode menu is hidden and it is waiting for your input. You can fix this by holding the power button."

    goto :goto_msg

    :cond_r1
    const-string v0, "Bootloader"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_r2

    const-string v3, "Sends your meta quest into the android bootloader, which allows you to factory reset your device. Only use if absolutely necessary."

    goto :goto_msg

    :cond_r2
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The headset will "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v0, " now. Root goes away."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_msg
    move-object v1, p0

    const-string v4, "Yes"

    const-string v5, "No"

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {v0, p0, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda31;-><init>(Lcom/kaizo/lol/MainActivity;[Ljava/lang/String;)V

    new-instance v6, Lcom/kaizo/lol/Kz$RunClick;

    invoke-direct {v6, v0}, Lcom/kaizo/lol/Kz$RunClick;-><init>(Landroid/content/DialogInterface$OnClickListener;)V

    invoke-static/range {v1 .. v6}, Lcom/kaizo/lol/Ui;->confirm(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$prepareAutoRoot$16$lol-stripes-groot-MainActivity(I)V
    .locals 1

    .line 800
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 801
    const-string p1, "Wireless debugging is on. Kaizoku takes root when the headset starts."

    goto :goto_0

    .line 802
    :cond_0
    if-nez p1, :cond_1

    .line 803
    const-string p1, "Android asks to allow Wireless debugging. Tap Allow."

    goto :goto_0

    .line 804
    :cond_1
    const-string p1, "Saved. To let Kaizoku turn Wireless debugging on, pair it in Setup first."

    .line 800
    :goto_0
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$prepareAutoRoot$17$lol-stripes-groot-MainActivity()V
    .locals 3

    .line 793
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->grantStartPermissions()V

    .line 794
    invoke-static {p0}, Lcom/kaizo/lol/Sys;->enableWirelessDebugging(Landroid/content/Context;)I

    move-result v0

    .line 795
    if-gez v0, :cond_0

    invoke-static {}, Lcom/kaizo/lol/Shell;->haveRoot()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 796
    const/4 v0, 0x1

    const-string v1, "settings put global adb_wifi_enabled 1"

    invoke-static {v0, v1}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    .line 797
    invoke-static {p0}, Lcom/kaizo/lol/Sys;->enableWirelessDebugging(Landroid/content/Context;)I

    move-result v0

    .line 799
    :cond_0
    nop

    .line 800
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda62;

    invoke-direct {v2, p0, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda62;-><init>(Lcom/kaizo/lol/MainActivity;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 805
    return-void
.end method

.method synthetic lambda$refreshRootStatus$13$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Shell$Out;Lcom/kaizo/lol/Hider$Status;)V
    .locals 2

    .line 738
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->hideChecking:Z

    .line 739
    iget-object v0, p1, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 740
    invoke-virtual {p1}, Lcom/kaizo/lol/Shell$Out;->ok()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "0"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 741
    const-string p1, "Running"

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->rootState:Ljava/lang/String;

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-static {v1}, Lcom/kaizo/lol/Tweaks;->showIndicator(Lcom/kaizo/lol/Policy;)V

    goto :goto_0

    .line 743
    :cond_0
    const-string p1, "Not running"

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->rootState:Ljava/lang/String;

    .line 745
    :goto_0
    iget-object p1, p2, Lcom/kaizo/lol/Hider$Status;->raw:Ljava/lang/String;

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->hideRaw:Ljava/lang/String;

    .line 746
    invoke-virtual {p2}, Lcom/kaizo/lol/Hider$Status;->engineActive()Z

    move-result p1

    iput-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->hideEngineActive:Z

    .line 747
    invoke-virtual {p2}, Lcom/kaizo/lol/Hider$Status;->engineArmed()Z

    move-result p1

    iput-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->hideEngineArmed:Z

    .line 748
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-static {p2, p1}, Lcom/kaizo/lol/Hider;->summary(Lcom/kaizo/lol/Hider$Status;Lcom/kaizo/lol/Policy;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->hideState:Ljava/lang/String;

    .line 749
    iget-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->inSetup:Z

    if-eqz p1, :cond_1

    .line 750
    return-void

    .line 752
    :cond_1
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->page:Ljava/lang/String;

    const-string p2, "home"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 753
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    goto :goto_1

    .line 754
    :cond_2
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->page:Ljava/lang/String;

    const-string p2, "tool:hide"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 755
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    .line 757
    :cond_3
    :goto_1
    return-void
.end method

.method synthetic lambda$refreshRootStatus$14$lol-stripes-groot-MainActivity()V
    .locals 4

    .line 735
    const/4 v0, 0x1

    const-string v1, "id -u 2>/dev/null"

    invoke-static {v0, v1}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object v0

    .line 736
    invoke-static {}, Lcom/kaizo/lol/Hider;->status()Lcom/kaizo/lol/Hider$Status;

    move-result-object v1

    .line 737
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v3, p0, v0, v1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda29;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Shell$Out;Lcom/kaizo/lol/Hider$Status;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 758
    return-void
.end method

.method synthetic lambda$runLine$43$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Shell$Out;Landroid/widget/TextView;)V
    .locals 1

    .line 1288
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->termOut:Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1289
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->paintTerm(Landroid/widget/TextView;)V

    .line 1290
    return-void
.end method

.method synthetic lambda$runLine$44$lol-stripes-groot-MainActivity(ZLjava/lang/String;Landroid/widget/TextView;)V
    .locals 1

    .line 1286
    invoke-static {p1, p2}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object p1

    .line 1287
    iget-object p2, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1, p3}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Shell$Out;Landroid/widget/TextView;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1291
    return-void
.end method

.method synthetic lambda$setupStep$100$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 2429
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 2430
    iget-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 2431
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    .line 2432
    invoke-static {}, Lcom/kaizo/lol/Adb;->stopPairingWatch()V

    .line 2434
    :cond_0
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/kaizo/lol/Policy;->setupDone(Z)V

    .line 2435
    const-string p1, "home"

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    .line 2436
    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->checkRoot(Z)V

    .line 2437
    return-void
.end method

.method synthetic lambda$setupStep$87$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 2173
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 2174
    invoke-static {p0}, Lcom/kaizo/lol/Sys;->openAbout(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2175
    const-string p1, "Android\'s settings would not open. Open Settings, About by hand."

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 2177
    :cond_0
    return-void
.end method

.method synthetic lambda$setupStep$88$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 2180
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 2181
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->setupStep(I)V

    .line 2182
    return-void
.end method

.method synthetic lambda$setupStep$89$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 2195
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 2196
    invoke-static {p0}, Lcom/kaizo/lol/Sys;->openWirelessDebugging(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2197
    const-string p1, "That page would not open. Settings, Developer options, Wireless debugging."

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 2199
    :cond_0
    return-void
.end method

.method synthetic lambda$setupStep$90$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 2206
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 2207
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->setupStep(I)V

    .line 2208
    return-void
.end method

.method synthetic lambda$setupStep$91$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 2211
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 2212
    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->setupStep(I)V

    .line 2213
    return-void
.end method

.method synthetic lambda$setupStep$92$lol-stripes-groot-MainActivity(Landroid/widget/EditText;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 5

    .line 2282
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->pairPortNow()Ljava/lang/Integer;

    move-result-object v0

    .line 2283
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->pairCode:Ljava/lang/String;

    invoke-static {v1}, Llol/stripes/groot/Native;->pairingCodeOk(Ljava/lang/String;)Z

    move-result v1

    .line 2284
    const/4 v2, 0x0

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    iget-boolean v3, p0, Lcom/kaizo/lol/MainActivity;->pairBusy:Z

    if-nez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v2

    .line 2285
    :goto_0
    iget-boolean v4, p0, Lcom/kaizo/lol/MainActivity;->pairManual:Z

    if-eqz v4, :cond_1

    invoke-static {}, Lcom/kaizo/lol/Adb;->pairingPort()Ljava/lang/Integer;

    move-result-object v4

    if-nez v4, :cond_1

    .line 2286
    goto :goto_1

    :cond_1
    const/16 v2, 0x8

    .line 2285
    :goto_1
    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setVisibility(I)V

    .line 2287
    invoke-virtual {p2, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 2288
    if-eqz v3, :cond_2

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_2
    const p1, 0x3ee66666    # 0.45f

    :goto_2
    invoke-virtual {p2, p1}, Landroid/widget/Button;->setAlpha(F)V

    .line 2289
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->pairCode:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2290
    const-string p1, ""

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 2291
    :cond_3
    if-eqz v1, :cond_5

    .line 2292
    if-nez v0, :cond_4

    .line 2293
    const-string p1, "That looks like a pairing code. Waiting for the pairing port."

    goto :goto_3

    .line 2294
    :cond_4
    const-string p1, "That looks like a pairing code."

    .line 2292
    :goto_3
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2295
    sget p1, Lcom/kaizo/lol/Ui;->LEAF:I

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_4

    .line 2297
    :cond_5
    const-string p1, "A pairing code is six digits."

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2298
    sget p1, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2300
    :goto_4
    return-void
.end method

.method synthetic lambda$setupStep$93$lol-stripes-groot-MainActivity()V
    .locals 2

    .line 2330
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->inSetup:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/kaizo/lol/MainActivity;->setupAt:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairPortLine:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    if-nez v0, :cond_0

    .line 2331
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/kaizo/lol/Adb;->pairingPort()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairManual:Z

    if-nez v0, :cond_0

    .line 2332
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairManual:Z

    .line 2333
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->paintPairLine()V

    .line 2335
    :cond_0
    return-void
.end method

.method synthetic lambda$setupStep$94$lol-stripes-groot-MainActivity(ZLjava/lang/String;)V
    .locals 2

    .line 2347
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairBusy:Z

    .line 2348
    const/4 v1, 0x2

    if-eqz p1, :cond_0

    .line 2349
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    .line 2350
    iget-object p2, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {p2, p1}, Lcom/kaizo/lol/Policy;->paired(Z)V

    .line 2351
    const-string p2, ""

    iput-object p2, p0, Lcom/kaizo/lol/MainActivity;->pairNote:Ljava/lang/String;

    .line 2352
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    .line 2353
    invoke-static {}, Lcom/kaizo/lol/Adb;->stopPairingWatch()V

    .line 2354
    iput-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->connWatchOn:Z

    .line 2355
    iput-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->connBusy:Z

    .line 2356
    invoke-static {}, Lcom/kaizo/lol/Adb;->startConnectionWatch()V

    .line 2357
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    const-string p2, "Paired Kaizoku with the headset\'s wireless debugging"

    invoke-virtual {p1, p2}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 2358
    invoke-direct {p0, v1}, Lcom/kaizo/lol/MainActivity;->setupStep(I)V

    goto :goto_0

    .line 2360
    :cond_0
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    .line 2361
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Pairing failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ". Keep the window open and tap Pair again."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->pairNote:Ljava/lang/String;

    .line 2362
    invoke-direct {p0, v1}, Lcom/kaizo/lol/MainActivity;->setupStep(I)V

    .line 2364
    :goto_0
    return-void
.end method

.method synthetic lambda$setupStep$95$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 2338
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 2339
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->pairPortNow()Ljava/lang/Integer;

    move-result-object p1

    .line 2340
    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairCode:Ljava/lang/String;

    invoke-static {v0}, Llol/stripes/groot/Native;->pairingCodeOk(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairBusy:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2343
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairBusy:Z

    .line 2344
    const-string v0, "Pairing\u2026 Keep the pairing window open."

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairNote:Ljava/lang/String;

    .line 2345
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->setupStep(I)V

    .line 2346
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->pairCode:Ljava/lang/String;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-static {p1, v0, v1}, Lcom/kaizo/lol/Adb;->pair(ILjava/lang/String;Lcom/kaizo/lol/Adb$Done;)V

    .line 2365
    return-void

    .line 2341
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$setupStep$96$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 2370
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 2371
    invoke-static {p0}, Lcom/kaizo/lol/Sys;->openWirelessDebugging(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2372
    const-string p1, "That page would not open. Settings, Developer options, Wireless debugging."

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 2374
    :cond_0
    return-void
.end method

.method synthetic lambda$setupStep$97$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 2382
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 2383
    invoke-static {p0}, Lcom/kaizo/lol/Sys;->openWirelessDebugging(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2384
    const-string p1, "That page would not open. Settings, Developer options, Wireless debugging."

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 2386
    :cond_0
    return-void
.end method

.method synthetic lambda$setupStep$98$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 2389
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 2390
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/kaizo/lol/Policy;->paired(Z)V

    .line 2391
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairDone:Z

    .line 2392
    const-string p1, ""

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->pairNote:Ljava/lang/String;

    .line 2393
    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->pairCode:Ljava/lang/String;

    .line 2394
    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->pairPortText:Ljava/lang/String;

    .line 2395
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairManual:Z

    .line 2396
    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->pairSearchError:Ljava/lang/String;

    .line 2397
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->connBusy:Z

    .line 2398
    iget-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    if-eqz p1, :cond_0

    .line 2399
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->pairWatchOn:Z

    .line 2400
    invoke-static {}, Lcom/kaizo/lol/Adb;->stopPairingWatch()V

    .line 2402
    :cond_0
    iget-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->connWatchOn:Z

    if-eqz p1, :cond_1

    .line 2403
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->connWatchOn:Z

    .line 2404
    invoke-static {}, Lcom/kaizo/lol/Adb;->stopConnectionWatch()V

    .line 2406
    :cond_1
    invoke-static {}, Lcom/kaizo/lol/Adb;->forgetIdentity()V

    .line 2407
    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->setupStep(I)V

    .line 2408
    return-void
.end method

.method synthetic lambda$setupStep$99$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 2424
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 2425
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->setupStep(I)V

    .line 2426
    return-void
.end method

.method synthetic lambda$startMain$1$lol-stripes-groot-MainActivity()V
    .locals 1

    .line 138
    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/kaizo/lol/Rooter;->wipeStage(Landroid/content/Context;)V

    return-void
.end method

.method synthetic lambda$startMain$2$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 3

    .line 174
    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->sounds:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->sounds:Z

    .line 175
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->soundLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->sounds:Z

    if-eqz v1, :cond_0

    const-string v1, "Sounds on"

    goto :goto_0

    :cond_0
    const-string v1, "Sounds off"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 176
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->soundIcon:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->sounds:Z

    if-eqz v1, :cond_1

    const v1, 0x7f020015

    goto :goto_1

    :cond_1
    const v1, 0x7f020014

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 177
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->soundIcon:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->sounds:Z

    if-eqz v1, :cond_2

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    goto :goto_2

    :cond_2
    sget v1, Lcom/kaizo/lol/Ui;->FAINT:I

    :goto_2
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 178
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 179
    return-void
.end method

.method synthetic lambda$startRootFlow$19$lol-stripes-groot-MainActivity(Ljava/lang/String;)V
    .locals 0

    .line 888
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->appendRootLog(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startRootFlow$20$lol-stripes-groot-MainActivity(Ljava/lang/String;)V
    .locals 2

    .line 888
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda85;

    invoke-direct {v1, p0, p1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda85;-><init>(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$startRootFlow$21$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Rooter$Result;)V
    .locals 4

    .line 891
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rootBusy:Z

    .line 892
    const-string v0, ""

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootHeadline:Ljava/lang/String;

    .line 893
    const-string v0, "home"

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    .line 894
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    iget-object v1, p1, Lcom/kaizo/lol/Rooter$Result;->message:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Root failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 895
    iget-object p1, p1, Lcom/kaizo/lol/Rooter$Result;->message:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 896
    return-void
.end method

.method synthetic lambda$startRootFlow$22$lol-stripes-groot-MainActivity()V
    .locals 1

    .line 900
    const-string v0, "Root is on. Turning root hiding on\u2026"

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootHeadline:Ljava/lang/String;

    .line 901
    const-string v0, "== Root hiding =="

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->appendRootLog(Ljava/lang/String;)V

    .line 902
    return-void
.end method

.method synthetic lambda$startRootFlow$23$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Hider$Status;)V
    .locals 2

    .line 904
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-static {p1, v0}, Lcom/kaizo/lol/Hider;->summary(Lcom/kaizo/lol/Hider$Status;Lcom/kaizo/lol/Policy;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->appendRootLog(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startRootFlow$24$lol-stripes-groot-MainActivity(Ljava/lang/String;)V
    .locals 2

    .line 908
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->appendRootLog(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startRootFlow$25$lol-stripes-groot-MainActivity()V
    .locals 1

    .line 918
    const-string v0, "  Meta App Safety hidden; old root traces cleaned; stock props set."

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->appendRootLog(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startRootFlow$26$lol-stripes-groot-MainActivity()V
    .locals 1

    .line 920
    const-string v0, "  WARNING: stock props or Meta App Safety hiding did not fully apply. Press Apply now in Tools, Root hiding."

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->appendRootLog(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startRootFlow$27$lol-stripes-groot-MainActivity()V
    .locals 1

    .line 938
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    .line 939
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->shellRoot:Z

    .line 940
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rootBusy:Z

    .line 941
    const-string v0, "Root is on. Restarting the apps to turn KumperHide on\u2026"

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootHeadline:Ljava/lang/String;

    .line 942
    const-string v0, "  KumperHide idle: restarting the apps to load it (about 30 s)."

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->appendRootLog(Ljava/lang/String;)V

    .line 943
    const-string v0, "Root is on. Restarting the apps to turn KumperHide on."

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 944
    return-void
.end method

.method synthetic lambda$startRootFlow$28$lol-stripes-groot-MainActivity()V
    .locals 1

    .line 951
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rootBusy:Z

    .line 952
    const-string v0, ""

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootHeadline:Ljava/lang/String;

    .line 953
    const-string v0, "  WARNING: the app restart request did not go through."

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->appendRootLog(Ljava/lang/String;)V

    .line 954
    const-string v0, "Root is on, but KumperHide is not active yet. Press Reload apps in Tools, Root hiding."

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 955
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->refreshRootStatus()V

    .line 956
    const-string v0, "home"

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    .line 957
    return-void
.end method

.method synthetic lambda$startRootFlow$29$lol-stripes-groot-MainActivity(ZZ)V
    .locals 1

    .line 964
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    .line 965
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->shellRoot:Z

    .line 966
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->rootBusy:Z

    .line 967
    const-string v0, ""

    iput-object v0, p0, Lcom/kaizo/lol/MainActivity;->rootHeadline:Ljava/lang/String;

    .line 968
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->refreshRootStatus()V

    .line 969
    const-string v0, "home"

    invoke-direct {p0, v0}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    .line 970
    if-eqz p1, :cond_1

    .line 971
    const-string p1, "  Opening Stripes Bypass."

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->appendRootLog(Ljava/lang/String;)V

    .line 972
    const-string p1, "com.stripes.bypass"

    invoke-static {p0, p1}, Lcom/kaizo/lol/Sys;->launch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 973
    const-string p1, "Root is on, but Stripes Bypass would not open."

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_1

    .line 975
    :cond_0
    const-string p1, "Root is on. Opening Stripes Bypass."

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_1

    .line 978
    :cond_1
    if-eqz p2, :cond_2

    const-string p1, "Root is on. Root hiding is active."

    goto :goto_0

    :cond_2
    const-string p1, "Root is on."

    :goto_0
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 980
    :goto_1
    return-void
.end method

.method synthetic lambda$startRootFlow$30$lol-stripes-groot-MainActivity()V
    .locals 7

    .line 888
    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda68;

    invoke-direct {v0, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda68;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-static {p0, v0}, Lcom/kaizo/lol/Rooter;->run(Landroid/content/Context;Lcom/kaizo/lol/Rooter$Listener;)Lcom/kaizo/lol/Rooter$Result;

    move-result-object v0

    .line 889
    iget-boolean v1, v0, Lcom/kaizo/lol/Rooter$Result;->ok:Z

    if-nez v1, :cond_0

    .line 890
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda69;

    invoke-direct {v2, p0, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda69;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Rooter$Result;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 897
    return-void

    .line 899
    :cond_0
    iget-object v3, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-static {v3}, Lcom/kaizo/lol/Tweaks;->showIndicator(Lcom/kaizo/lol/Policy;)V

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda70;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda70;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 903
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-static {p0, v0}, Lcom/kaizo/lol/Hider;->sync(Landroid/content/Context;Lcom/kaizo/lol/Policy;)Lcom/kaizo/lol/Hider$Status;

    move-result-object v0

    .line 904
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda71;

    invoke-direct {v2, p0, v0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda71;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Hider$Status;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 906
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-static {v1}, Lcom/kaizo/lol/Tweaks;->applyEnabled(Lcom/kaizo/lol/Policy;)Ljava/lang/String;

    move-result-object v1

    .line 907
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 908
    iget-object v2, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda72;

    invoke-direct {v3, p0, v1}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda72;-><init>(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 910
    :cond_1
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v1}, Lcom/kaizo/lol/Policy;->hideOn()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 915
    invoke-static {}, Lcom/kaizo/lol/Hider;->stealth()Ljava/lang/String;

    move-result-object v1

    .line 916
    if-eqz v1, :cond_2

    const-string v2, "kumper_stealth=ok"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 917
    const-string v2, "kumper_hide_list=enforced"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 918
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda73;

    invoke-direct {v2, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda73;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 920
    :cond_2
    iget-object v1, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda74;

    invoke-direct {v2, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda74;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 924
    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->grantStartPermissions()V

    .line 925
    invoke-static {p0}, Lcom/kaizo/lol/Sys;->enableWirelessDebugging(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x1

    if-gez v1, :cond_4

    .line 926
    const-string v1, "settings put global adb_wifi_enabled 1"

    invoke-static {v2, v1}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    .line 928
    :cond_4
    const-string v1, "com.stripes.bypass"

    invoke-static {p0, v1}, Lcom/kaizo/lol/Sys;->installed(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    .line 929
    iget-boolean v3, v0, Lcom/kaizo/lol/Hider$Status;->ok:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_5

    invoke-virtual {v0}, Lcom/kaizo/lol/Hider$Status;->engineActive()Z

    move-result v3

    if-eqz v3, :cond_5

    move v3, v2

    goto :goto_1

    :cond_5
    move v3, v4

    .line 930
    :goto_1
    iget-boolean v5, v0, Lcom/kaizo/lol/Hider$Status;->ok:Z

    if-eqz v5, :cond_6

    iget-object v5, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-virtual {v5}, Lcom/kaizo/lol/Policy;->hideOn()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v0}, Lcom/kaizo/lol/Hider$Status;->engineActive()Z

    move-result v0

    if-nez v0, :cond_6

    move v0, v2

    goto :goto_2

    :cond_6
    move v0, v4

    .line 931
    :goto_2
    iget-object v5, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    const-string v6, "Kaizoku rooted the headset"

    invoke-virtual {v5, v6}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 932
    if-eqz v0, :cond_9

    .line 937
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda75;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda75;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 945
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    const-string v1, "Restarted the apps to turn KumperHide on"

    invoke-virtual {v0, v1}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 946
    invoke-static {v2}, Lcom/kaizo/lol/Hider;->reload(Z)Ljava/lang/String;

    move-result-object v0

    .line 947
    if-eqz v0, :cond_7

    const-string v1, "KUMPER_RELOAD_REQUESTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_3

    :cond_7
    move v2, v4

    .line 948
    :goto_3
    if-nez v2, :cond_8

    .line 949
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    const-string v1, "The app restart did not go through"

    invoke-virtual {v0, v1}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 950
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda76;

    invoke-direct {v1, p0}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda76;-><init>(Lcom/kaizo/lol/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 959
    :cond_8
    return-void

    .line 963
    :cond_9
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda77;

    invoke-direct {v2, p0, v1, v3}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda77;-><init>(Lcom/kaizo/lol/MainActivity;ZZ)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 981
    return-void
.end method

.method synthetic lambda$startScreen$5$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 358
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 359
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->openVault()V

    .line 360
    return-void
.end method

.method synthetic lambda$termPage$41$lol-stripes-groot-MainActivity(Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1213
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1214
    const-string p4, ""

    invoke-virtual {p1, p4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1215
    invoke-direct {p0, p3, p2}, Lcom/kaizo/lol/MainActivity;->runLine(Ljava/lang/String;Landroid/widget/TextView;)V

    .line 1216
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$termPage$42$lol-stripes-groot-MainActivity(Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 1234
    invoke-direct {p0, p4}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1235
    const-string p4, "\u2191"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_0

    .line 1236
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->termHistory:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1237
    iget p1, p0, Lcom/kaizo/lol/MainActivity;->termAt:I

    add-int/lit8 p1, p1, -0x1

    const/4 p3, 0x0

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/kaizo/lol/MainActivity;->termAt:I

    .line 1238
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->termHistory:Ljava/util/List;

    iget p3, p0, Lcom/kaizo/lol/MainActivity;->termAt:I

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1239
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setSelection(I)V

    goto :goto_0

    .line 1242
    :cond_0
    invoke-direct {p0, p1, p3}, Lcom/kaizo/lol/MainActivity;->runLine(Ljava/lang/String;Landroid/widget/TextView;)V

    .line 1244
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$toolPage$47$lol-stripes-groot-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1377
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1378
    const-string p1, "tools"

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    .line 1379
    return-void
.end method

.method synthetic lambda$toolsPage$46$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/MainActivity$Tool;Landroid/view/View;)V
    .locals 1

    .line 1345
    invoke-direct {p0, p2}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1346
    iget-object p1, p1, Lcom/kaizo/lol/MainActivity$Tool;->id:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "tool:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->show(Ljava/lang/String;)V

    .line 1347
    return-void
.end method

.method synthetic lambda$tweaksTool$72$lol-stripes-groot-MainActivity(Landroid/widget/Button;Landroid/widget/TextView;Lcom/kaizo/lol/Tweaks$Tweak;Lcom/kaizo/lol/Tweaks$Result;)V
    .locals 3

    .line 1841
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1842
    invoke-static {p3, p4, v0}, Lcom/kaizo/lol/MainActivity;->tweakLine(Lcom/kaizo/lol/Tweaks$Tweak;Lcom/kaizo/lol/Tweaks$Result;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1843
    iget-boolean p1, p4, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    if-eqz p1, :cond_0

    iget-object p1, p3, Lcom/kaizo/lol/Tweaks$Tweak;->label:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " done"

    goto :goto_0

    :cond_0
    iget-object p1, p3, Lcom/kaizo/lol/Tweaks$Tweak;->label:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " failed"

    :goto_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1844
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    iget-object p2, p3, Lcom/kaizo/lol/Tweaks$Tweak;->label:Ljava/lang/String;

    iget-boolean v0, p4, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    if-eqz v0, :cond_1

    const-string v0, ": done"

    goto :goto_1

    :cond_1
    const-string v0, ": failed"

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bypass "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 1845
    iget-boolean p1, p4, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    if-nez p1, :cond_2

    .line 1846
    iget-object p1, p3, Lcom/kaizo/lol/Tweaks$Tweak;->label:Ljava/lang/String;

    iget-object p2, p4, Lcom/kaizo/lol/Tweaks$Result;->text:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/kaizo/lol/MainActivity;->tweakFailed(Ljava/lang/String;Ljava/lang/String;)V

    .line 1848
    :cond_2
    return-void
.end method

.method synthetic lambda$tweaksTool$73$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Tweaks$Tweak;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 8

    .line 1839
    iget-object v0, p1, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-static {v0}, Lcom/kaizo/lol/Tweaks;->action(Ljava/lang/String;)Lcom/kaizo/lol/Tweaks$Result;

    move-result-object v6

    .line 1840
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v7, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;-><init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/Button;Landroid/widget/TextView;Lcom/kaizo/lol/Tweaks$Tweak;Lcom/kaizo/lol/Tweaks$Result;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1849
    return-void
.end method

.method synthetic lambda$tweaksTool$74$lol-stripes-groot-MainActivity(Landroid/widget/Button;Landroid/widget/TextView;Lcom/kaizo/lol/Tweaks$Tweak;Landroid/view/View;)V
    .locals 1

    .line 1831
    invoke-direct {p0, p4}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1832
    iget-boolean p4, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-nez p4, :cond_0

    .line 1833
    const-string p1, "Take root first"

    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1834
    return-void

    .line 1836
    :cond_0
    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1837
    iget-object p4, p3, Lcom/kaizo/lol/Tweaks$Tweak;->label:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, ": running\u2026"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1838
    iget-object p4, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda84;

    invoke-direct {v0, p0, p3, p1, p2}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda84;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Tweaks$Tweak;Landroid/widget/Button;Landroid/widget/TextView;)V

    invoke-interface {p4, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1850
    return-void
.end method

.method synthetic lambda$tweaksTool$76$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Tweaks$Result;Lcom/kaizo/lol/Tweaks$Tweak;ZLandroid/widget/TextView;)V
    .locals 4

    .line 1871
    iget-boolean v0, p1, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    if-eqz v0, :cond_0

    .line 1872
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    iget-object v1, p2, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p3}, Lcom/kaizo/lol/Policy;->setTweakApplied(Ljava/lang/String;Z)V

    .line 1874
    :cond_0
    invoke-static {p2, p1, p3}, Lcom/kaizo/lol/MainActivity;->tweakLine(Lcom/kaizo/lol/Tweaks$Tweak;Lcom/kaizo/lol/Tweaks$Result;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1875
    iget-object p4, p2, Lcom/kaizo/lol/Tweaks$Tweak;->label:Ljava/lang/String;

    iget-boolean v0, p1, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    const-string v1, " on"

    const-string v2, " off"

    if-eqz v0, :cond_2

    if-eqz p3, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    move-object v0, v2

    goto :goto_0

    :cond_2
    const-string v0, " failed"

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p0, p4}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1876
    iget-object p4, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    iget-object v0, p2, Lcom/kaizo/lol/Tweaks$Tweak;->label:Ljava/lang/String;

    if-eqz p3, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, v2

    .line 1877
    :goto_1
    iget-boolean p3, p1, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    if-eqz p3, :cond_4

    const-string p3, ""

    goto :goto_2

    :cond_4
    const-string p3, " (failed)"

    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bypass "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1876
    invoke-virtual {p4, p3}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    .line 1878
    iget-boolean p3, p1, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    if-nez p3, :cond_5

    .line 1879
    iget-object p2, p2, Lcom/kaizo/lol/Tweaks$Tweak;->label:Ljava/lang/String;

    iget-object p1, p1, Lcom/kaizo/lol/Tweaks$Result;->text:Ljava/lang/String;

    invoke-direct {p0, p2, p1}, Lcom/kaizo/lol/MainActivity;->tweakFailed(Ljava/lang/String;Ljava/lang/String;)V

    .line 1881
    :cond_5
    return-void
.end method

.method synthetic lambda$tweaksTool$77$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Tweaks$Tweak;ZLandroid/widget/TextView;)V
    .locals 8

    .line 1869
    iget-object v0, p1, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-static {v0, p2}, Lcom/kaizo/lol/Tweaks;->set(Ljava/lang/String;Z)Lcom/kaizo/lol/Tweaks$Result;

    move-result-object v3

    .line 1870
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    new-instance v7, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;

    move-object v1, v7

    move-object v2, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Tweaks$Result;Lcom/kaizo/lol/Tweaks$Tweak;ZLandroid/widget/TextView;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1882
    return-void
.end method

.method synthetic lambda$tweaksTool$78$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Ui$Switch;Lcom/kaizo/lol/Tweaks$Tweak;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    .line 1859
    invoke-direct {p0, p4}, Lcom/kaizo/lol/MainActivity;->click(Landroid/view/View;)V

    .line 1860
    invoke-virtual {p1}, Lcom/kaizo/lol/Ui$Switch;->isOn()Z

    move-result p4

    .line 1861
    xor-int/lit8 p4, p4, 0x1

    invoke-virtual {p1, p4}, Lcom/kaizo/lol/Ui$Switch;->setOn(Z)V

    .line 1862
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    invoke-static {p1, p2, p4}, Lcom/kaizo/lol/Tweaks;->save(Lcom/kaizo/lol/Policy;Lcom/kaizo/lol/Tweaks$Tweak;Z)V

    .line 1863
    iget-boolean p1, p0, Lcom/kaizo/lol/MainActivity;->rooted:Z

    if-nez p1, :cond_1

    .line 1864
    if-eqz p4, :cond_0

    const-string p1, "Saved. It turns on with root."

    goto :goto_0

    :cond_0
    const-string p1, "Saved"

    :goto_0
    invoke-direct {p0, p1}, Lcom/kaizo/lol/MainActivity;->toast(Ljava/lang/String;)V

    .line 1865
    return-void

    .line 1867
    :cond_1
    iget-object p1, p2, Lcom/kaizo/lol/Tweaks$Tweak;->label:Ljava/lang/String;

    if-eqz p4, :cond_2

    const-string v0, ": turning on\u2026"

    goto :goto_1

    :cond_2
    const-string v0, ": turning off\u2026"

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1868
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda32;

    invoke-direct {v0, p0, p2, p4, p3}, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda32;-><init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Tweaks$Tweak;ZLandroid/widget/TextView;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1883
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 122
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 123
    new-instance p1, Lcom/kaizo/lol/Policy;

    invoke-direct {p1, p0}, Lcom/kaizo/lol/Policy;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    .line 124
    invoke-virtual {p0}, Lcom/kaizo/lol/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 125
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 126
    const-string v2, "com.kaizo.lol.AUTOROOT"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    iput-boolean v2, p0, Lcom/kaizo/lol/MainActivity;->autoRootPending:Z

    .line 127
    if-eqz p1, :cond_1

    .line 128
    const-string v2, "com.kaizo.lol.BOOT"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->bootAsk:Z

    .line 129
    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->openVault()V

    .line 130
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 291
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->watcher:Landroid/content/BroadcastReceiver;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 292
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->watcher:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/kaizo/lol/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 293
    iput-object v1, p0, Lcom/kaizo/lol/MainActivity;->watcher:Landroid/content/BroadcastReceiver;

    .line 297
    :cond_0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->ui:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 298
    invoke-static {}, Lcom/kaizo/lol/Adb;->stopPairingWatch()V

    .line 299
    invoke-static {}, Lcom/kaizo/lol/Vault;->close()V

    .line 300
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 301
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->icons:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 302
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 303
    return-void
.end method

.method protected onResume()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-boolean v0, p0, Lcom/kaizo/lol/MainActivity;->mainStarted:Z

    if-eqz v0, :cond_end

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity;->policy:Lcom/kaizo/lol/Policy;

    if-eqz v0, :cond_end

    invoke-virtual {v0}, Lcom/kaizo/lol/Policy;->rootMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_end

    iput-boolean v1, p0, Lcom/kaizo/lol/MainActivity;->autoRootPending:Z

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity;->maybeAutoRoot()V

    :cond_end
    return-void
.end method
