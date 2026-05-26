#import "MissionControlAppDelegate.h"
#import "MissionControlViewController.h"

@implementation MissionControlAppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];
    self.window.backgroundColor = [UIColor colorWithRed:0.059f green:0.09f blue:0.165f alpha:1.0f]; // #0f172a

    MissionControlViewController *rootVC = [[MissionControlViewController alloc] init];
    UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:rootVC];
    navController.navigationBarHidden = YES;

    self.window.rootViewController = navController;
    [self.window makeKeyAndVisible];

    return YES;
}

@end