#import <Foundation/Foundation.h>

__attribute__((constructor))
static void hello(void) {
    NSLog(@"dylib loaded");
}
