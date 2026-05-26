#import "MissionControlViewController.h"

static NSString *const MC_URL = @"http://100.126.125.61:3001";

@implementation MissionControlViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    // Dark background
    self.view.backgroundColor = [UIColor colorWithRed:0.059f green:0.09f blue:0.165f alpha:1.0f]; // #0f172a

    // Create splash screen
    [self createSplashView];

    // Create and configure WKWebView
    WKWebViewConfiguration *config = [[WKWebViewConfiguration alloc] init];
    config.preferences.javaScriptEnabled = YES;
    config.preferences.javaScriptCanOpenWindowsAutomatically = NO;

    _webView = [[WKWebView alloc] initWithFrame:self.view.bounds configuration:config];
    _webView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    _webView.navigationDelegate = self;
    _webView.opaque = NO;
    _webView.backgroundColor = [UIColor colorWithRed:0.059f green:0.09f blue:0.165f alpha:1.0f];
    _webView.hidden = YES;

    // Disable bouncing and set other properties
    if (@available(iOS 11.0, *)) {
        _webView.scrollView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }
    _webView.scrollView.bounces = NO;

    [self.view addSubview:_webView];

    // Load the URL
    NSURL *url = [NSURL URLWithString:MC_URL];
    NSURLRequest *request = [NSURLRequest requestWithURL:url];
    [_webView loadRequest:request];
}

- (void)createSplashView {
    _splashView = [[UIView alloc] initWithFrame:self.view.bounds];
    _splashView.backgroundColor = [UIColor colorWithRed:0.059f green:0.09f blue:0.165f alpha:1.0f];
    _splashView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;

    // Title
    _titleLabel = [[UILabel alloc] init];
    _titleLabel.text = @"Mission Control";
    _titleLabel.textColor = [UIColor colorWithRed:0.886f green:0.91f blue:0.937f alpha:1.0f]; // #e2e8f0
    _titleLabel.font = [UIFont systemFontOfSize:24 weight:UIFontWeightSemibold];
    _titleLabel.textAlignment = NSTextAlignmentCenter;
    [_titleLabel sizeToFit];
    _titleLabel.center = CGPointMake(self.view.bounds.size.width / 2, self.view.bounds.size.height / 2 - 30);
    _titleLabel.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin | UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin;
    [_splashView addSubview:_titleLabel];

    // Subtitle
    _subtitleLabel = [[UILabel alloc] init];
    _subtitleLabel.text = @"Connecting...";
    _subtitleLabel.textColor = [UIColor colorWithRed:0.58f green:0.639f blue:0.721f alpha:1.0f]; // #94a3b8
    _subtitleLabel.font = [UIFont systemFontOfSize:14];
    _subtitleLabel.textAlignment = NSTextAlignmentCenter;
    [_subtitleLabel sizeToFit];
    _subtitleLabel.center = CGPointMake(self.view.bounds.size.width / 2, self.view.bounds.size.height / 2 + 5);
    _subtitleLabel.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin | UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin;
    [_splashView addSubview:_subtitleLabel];

    // Activity indicator
    _activityIndicator = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleLarge];
    _activityIndicator.color = [UIColor colorWithRed:0.231f green:0.51f blue:0.965f alpha:1.0f]; // #3b82f6
    _activityIndicator.center = CGPointMake(self.view.bounds.size.width / 2, self.view.bounds.size.height / 2 + 40);
    _activityIndicator.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin | UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin;
    [_activityIndicator startAnimating];
    [_splashView addSubview:_activityIndicator];

    [self.view addSubview:_splashView];
}

- (void)showErrorScreen {
    // Hide splash and webview
    _webView.hidden = YES;
    _splashView.hidden = NO;

    // Clear splash subviews
    for (UIView *subview in _splashView.subviews) {
        [subview removeFromSuperview];
    }

    // Error title
    UILabel *errorTitle = [[UILabel alloc] init];
    errorTitle.text = @"Connection Failed";
    errorTitle.textColor = [UIColor colorWithRed:0.973f green:0.427f blue:0.427f alpha:1.0f]; // #f87171
    errorTitle.font = [UIFont systemFontOfSize:20 weight:UIFontWeightSemibold];
    errorTitle.textAlignment = NSTextAlignmentCenter;
    [errorTitle sizeToFit];
    errorTitle.center = CGPointMake(self.view.bounds.size.width / 2, self.view.bounds.size.height / 2 - 50);
    errorTitle.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin | UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin;
    [_splashView addSubview:errorTitle];

    // Error message
    UILabel *errorMsg = [[UILabel alloc] init];
    errorMsg.text = @"Can't reach the Mission Control server.\nMake sure you're connected to Tailscale\nand your PC is running.";
    errorMsg.textColor = [UIColor colorWithRed:0.58f green:0.639f blue:0.721f alpha:1.0f]; // #94a3b8
    errorMsg.font = [UIFont systemFontOfSize:14];
    errorMsg.textAlignment = NSTextAlignmentCenter;
    errorMsg.numberOfLines = 0;
    errorMsg.frame = CGRectMake(40, self.view.bounds.size.height / 2 - 20, self.view.bounds.size.width - 80, 80);
    errorMsg.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin | UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin;
    [_splashView addSubview:errorMsg];

    // Retry button
    UIButton *retryBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    [retryBtn setTitle:@"Retry" forState:UIControlStateNormal];
    [retryBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    retryBtn.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    retryBtn.backgroundColor = [UIColor colorWithRed:0.231f green:0.51f blue:0.965f alpha:1.0f]; // #3b82f6
    retryBtn.layer.cornerRadius = 8;
    retryBtn.clipsToBounds = YES;
    retryBtn.frame = CGRectMake(0, 0, 150, 44);
    retryBtn.center = CGPointMake(self.view.bounds.size.width / 2, self.view.bounds.size.height / 2 + 70);
    retryBtn.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin | UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin;
    [retryBtn addTarget:self action:@selector(retryConnection) forControlEvents:UIControlEventTouchUpInside];
    [_splashView addSubview:retryBtn];
}

- (void)retryConnection {
    // Reset splash screen
    for (UIView *subview in _splashView.subviews) {
        [subview removeFromSuperview];
    }
    [self createSplashView];

    _webView.hidden = NO;
    NSURL *url = [NSURL URLWithString:MC_URL];
    NSURLRequest *request = [NSURLRequest requestWithURL:url];
    [_webView loadRequest:request];
}

#pragma mark - WKNavigationDelegate

- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation {
    // Hide splash with fade animation
    [UIView animateWithDuration:0.3 animations:^{
        self->_splashView.alpha = 0;
    } completion:^(BOOL finished) {
        self->_splashView.hidden = YES;
        self->_webView.hidden = NO;
    }];
}

- (void)webView:(WKWebView *)webView didFailNavigation:(WKNavigation *)navigation withError:(NSError *)error {
    [self showErrorScreen];
}

- (void)webView:(WKWebView *)webView didFailProvisionalNavigation:(WKNavigation *)navigation withError:(NSError *)error {
    [self showErrorScreen];
}

@end