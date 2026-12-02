#import <objc/runtime.h>
#import <Foundation/Foundation.h>

static void tb_noop(id self_, SEL _cmd, id arg) {
    (void)self_; (void)_cmd; (void)arg;
}

static void tb_block(Class cls, NSString *name) {
    if (!cls) return;
    SEL sel = NSSelectorFromString(name);
    if (!sel) return;
    Method m = class_getInstanceMethod(cls, sel);
    if (m) method_setImplementation(m, (IMP)tb_noop);
}

__attribute__((constructor))
static void tb_init(void) {
    Class fmvc = NSClassFromString(@"FanMenuViewController");
    if (fmvc) {
        tb_block(fmvc, @"handleDoubleTap:");
        tb_block(fmvc, @"handleLongPress:");
        return;
    }

    SEL s1 = NSSelectorFromString(@"handleDoubleTap:");
    SEL s2 = NSSelectorFromString(@"handleLongPress:");
    int n = objc_getClassList(NULL, 0);
    if (n <= 0) return;
    Class *cs = (Class *)malloc(sizeof(Class) * (size_t)n);
    if (!cs) return;
    objc_getClassList(cs, n);
    for (int i = 0; i < n; i++) {
        unsigned int cnt = 0;
        Method *ms = class_copyMethodList(cs[i], &cnt);
        if (!ms) continue;
        for (unsigned int j = 0; j < cnt; j++) {
            SEL nm = method_getName(ms[j]);
            if (nm == s1 || nm == s2) method_setImplementation(ms[j], (IMP)tb_noop);
        }
        free(ms);
    }
    free(cs);
}
