#import <objc/runtime.h>
#import <Foundation/Foundation.h>

static void tb_noop(id self_, SEL _cmd, id arg) { (void)self_; (void)_cmd; (void)arg; }

__attribute__((constructor))
static void tb_init(void) {
    SEL sel = NSSelectorFromString(@"handleDoubleTap:");
    if (!sel) return;
    int count = objc_getClassList(NULL, 0);
    if (count <= 0) return;
    Class *classes = (Class *)malloc(sizeof(Class) * (size_t)count);
    if (!classes) return;
    objc_getClassList(classes, count);
    for (int i = 0; i < count; i++) {
        unsigned int mcount = 0;
        Method *methods = class_copyMethodList(classes[i], &mcount);
        if (!methods) continue;
        for (unsigned int j = 0; j < mcount; j++) {
            if (method_getName(methods[j]) == sel) {
                method_setImplementation(methods[j], (IMP)tb_noop);
            }
        }
        free(methods);
    }
    free(classes);
}
