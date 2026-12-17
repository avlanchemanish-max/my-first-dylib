#import <UIKit/UIKit.h>

__attribute__((constructor))
static void hello(void) {
  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 3 * NSEC_PER_SEC),
                 dispatch_get_main_queue(), ^{
    for (UIScene *s in UIApplication.sharedApplication.connectedScenes) {
      if (![s isKindOfClass:UIWindowScene.class]) continue;
      UIViewController *vc =
        ((UIWindowScene *)s).windows.firstObject.rootViewController;
      UIAlertController *a = [UIAlertController
        alertControllerWithTitle:@"Hello"
        message:@"My dylib works!"
        preferredStyle:UIAlertControllerStyleAlert];
      [a addAction:[UIAlertAction actionWithTitle:@"OK"
        style:UIAlertActionStyleDefault handler:nil]];
      [vc presentViewController:a animated:YES completion:nil];
      break;
    }
  });
}
